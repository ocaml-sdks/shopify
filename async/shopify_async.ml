open Async_kernel
include Openapi_async.Make (Shopify_api.Api)
module Graphql = Shopify_api.Graphql (Runner)
module B = Shopify_api.Bulk

module Lock = struct
  type t = unit Async_kernel.Throttle.Sequencer.t

  let create () = Async_kernel.Throttle.Sequencer.create ~continue_on_error:true ()
  let with_lock = Async_kernel.Throttle.enqueue
  let protect f = f ()
end

module Oauth = Openapi_oauth2.Make (Runner) (Lock)

let app_credentials ?margin http app =
  (* The token endpoint is the app's, not the client's base URL. *)
  let http = Client.with_base_url http None in
  Oauth.grant_credentials ?margin ~headers:Shopify_api.token_headers app (fun () -> Oauth.client_credentials http app)

let from_env ?getenv ?margin ?timeout ?retry ?log ?user_agent ?cache ?headers () =
  match Shopify_api.app_from_env ?getenv ?timeout ?retry ?log ?user_agent () with
  | None ->
      (* The shop's base URL, read with [getenv] (not only when the program
         started, as the API's is), or a failure that names the variable. *)
      let base_url = Shopify_api.base_url_from_env ?getenv () in
      Client.with_base_url (Client.from_env ?getenv ?timeout ?retry ?log ?user_agent ?cache ?headers ()) (Some base_url)
  | Some (app, config) ->
      let http = Client.of_config { config with base_url = None } in
      Client.of_config ?cache ?headers ~credentials:(app_credentials ?margin http app) config

let bulk_query ?timeout ?deadline ?backoff client query codec f acc =
  Graphql.run client (B.start query) >>= fun r ->
  match B.started r with
  | Error e -> return (Result.Error e)
  | Ok op -> (
      Monitor.try_with ~extract_exn:true (fun () ->
          poll ?deadline ?backoff ~first:(Ok (Some op)) client B.finished (B.status op.id) >>= function
          | Error e -> return (Result.Error e)
          | Ok { url = None; _ } -> return (Result.Ok acc)
          | Ok { url = Some url; _ } ->
              with_stream ?timeout ?deadline ~credentials:false (Client.with_base_url client None)
                (fun () -> B.lines codec)
                (B.download url)
                (fun r ->
                  let rec go acc = r.next () >>= function None -> return acc | Some l -> f acc l >>= go in
                  go acc)
              >>| fun acc -> Result.Ok acc)
      >>| function
      | Ok r -> r
      | Error (Error e) -> Result.Error (Graphql_select_openapi.failure e :> B.failure)
      | Error e -> raise e)
