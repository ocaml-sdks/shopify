include Openapi_lwt.Make (Shopify_api.Api)
module Graphql = Shopify_api.Graphql (Runner)

module Storefront = struct
  include Openapi_lwt.Make (Shopify_api.Storefront.Api)
  module Graphql = Shopify_api.Graphql (Runner)
end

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
  Oauth.grant_credentials ?margin ~headers:Shopify_api.token_headers app
    (fun () -> Oauth.client_credentials http app)

let from_env ?getenv ?margin ?timeout ?retry ?log ?user_agent ?cache ?headers ()
    =
  match
    Shopify_api.app_from_env ?getenv ?timeout ?retry ?log ?user_agent ()
  with
  | None ->
      (* The shop's base URL, read with [getenv] (not only when the program
         started, as the API's is), or a failure that names the variable. *)
      let base_url = Shopify_api.base_url_from_env ?getenv () in
      Client.with_base_url
        (Client.from_env ?getenv ?timeout ?retry ?log ?user_agent ?cache
           ?headers ())
        (Some base_url)
  | Some (app, config) ->
      let http = Client.of_config { config with base_url = None } in
      Client.of_config ?cache ?headers
        ~credentials:(app_credentials ?margin http app)
        config

(* Polls the operation until it is over, then folds [f] over its results,
   read without credentials. *)
let bulk_results ?deadline ?backoff client (op : B.operation) codec f acc =
  let open Lwt.Syntax in
  let* outcome =
    poll ?deadline ?backoff ~first:(Ok (Some op)) client B.finished
      (B.status op.id)
  in
  match outcome with
  | Error e -> Lwt.return (Result.Error e)
  | Ok { url = None; _ } -> Lwt.return (Result.Ok acc)
  | Ok { url = Some url; _ } ->
      let+ acc =
        with_stream ?deadline
          (Client.with_ ~credentials:false (Client.with_base_url client None))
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
      Result.Ok acc

let failing f =
  Lwt.catch f (function
    | Error e ->
        Lwt.return
          (Result.Error (Graphql_select_openapi.Failure.of_error e :> B.failure))
    | e -> Lwt.fail e)

let bulk_query ?deadline ?backoff client query codec f acc =
  let open Lwt.Syntax in
  let* r = Graphql.run (Graphql.Client.make client) (B.start query) in
  match B.started r with
  | Error e -> Lwt.return (Result.Error e)
  | Ok op ->
      failing (fun () -> bulk_results ?deadline ?backoff client op codec f acc)

let bulk_mutation ?deadline ?backoff ?client_identifier client mutation
    variables codec f acc =
  let open Lwt.Syntax in
  let* r = Graphql.run (Graphql.Client.make client) (B.stage ()) in
  match B.staged r with
  | Error e -> Lwt.return (Result.Error e)
  | Ok target ->
      failing (fun () ->
          (* To Google's storage, without the shop's credentials; sending
             the same file again is harmless. *)
          let* (_ : string) =
            run
              (Client.with_ ~credentials:false ~follow_redirects:false
                 (Client.with_base_url client None))
              (Openapi_runtime.with_idempotent true
                 (B.upload target (B.jsonl Jsont.json variables)))
          in
          let* r =
            Graphql.run
              (Graphql.Client.make client)
              (B.run_mutation ?client_identifier ~mutation
                 (B.staged_upload_path target))
          in
          match B.started r with
          | Error e -> Lwt.return (Result.Error e)
          | Ok op -> bulk_results ?deadline ?backoff client op codec f acc)
