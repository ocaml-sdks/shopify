include Openapi_lwt.Make (Shopify_api.Api)
module Graphql = Shopify_api.Graphql (Runner)
module B = Shopify_api.Bulk

module Lock = struct
  type t = Lwt_mutex.t

  let create = Lwt_mutex.create
  let with_lock = Lwt_mutex.with_lock
  let protect f = Lwt.no_cancel (f ())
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
  let open Lwt.Syntax in
  let* r = Graphql.run client (B.start query) in
  match B.started r with
  | Error e -> Lwt.return (Result.Error e)
  | Ok op ->
      Lwt.catch
        (fun () ->
          let* outcome = poll ?deadline ?backoff ~first:(Ok (Some op)) client B.finished (B.status op.id) in
          match outcome with
          | Error e -> Lwt.return (Result.Error e)
          | Ok { url = None; _ } -> Lwt.return (Result.Ok acc)
          | Ok { url = Some url; _ } ->
              let+ acc =
                with_stream ?timeout ?deadline ~credentials:false (Client.with_base_url client None)
                  (fun () -> B.lines codec)
                  (B.download url)
                  (fun r ->
                    let rec go acc =
                      let* line = r.next () in
                      match line with
                      | None -> Lwt.return acc
                      | Some l ->
                          let* acc = f acc l in
                          go acc
                    in
                    go acc)
              in
              Result.Ok acc)
        (function Error e -> Lwt.return (Result.Error (Graphql_select_openapi.failure e :> B.failure)) | e -> Lwt.fail e)
