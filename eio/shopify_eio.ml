include Openapi_eio.Make (Shopify_api.Api)
module Graphql = Shopify_api.Graphql (Runner)
module B = Shopify_api.Bulk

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
