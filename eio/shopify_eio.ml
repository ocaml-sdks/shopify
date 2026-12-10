include Openapi_eio.Make (Shopify_api.Api)
module Graphql = Shopify_api.Graphql (Runner)
module B = Shopify_api.Bulk

module Lock = struct
  type t = Eio.Mutex.t

  let create = Eio.Mutex.create
  let with_lock = Eio.Mutex.use_ro
  let protect = Eio.Cancel.protect
end

module Oauth = Openapi_oauth2.Make (Runner) (Lock)

let app_credentials ?margin http app =
  (* The token endpoint is the app's, not the client's base URL. *)
  let http = Client.with_base_url http None in
  Oauth.grant_credentials ?margin ~headers:Shopify_api.token_headers app (fun () -> Oauth.client_credentials http app)

let bulk_query ?timeout ?deadline ?backoff client query codec f acc =
  match B.started (Graphql.run client (B.start query)) with
  | Error e -> Result.Error e
  | Ok op -> (
      try
        match poll ?deadline ?backoff ~first:(Ok (Some op)) client B.finished (B.status op.id) with
        | Error e -> Result.Error e
        | Ok { url = None; _ } -> Result.Ok acc
        | Ok { url = Some url; _ } ->
            Result.Ok
              (with_stream ?timeout ?deadline ~credentials:false (Client.with_base_url client None)
                 (fun () -> B.lines codec)
                 (B.download url)
                 (fun r ->
                   let rec go acc = match r.next () with None -> acc | Some l -> go (f acc l) in
                   go acc))
      with Error e -> Result.Error (Graphql_select_openapi.failure e :> B.failure))
