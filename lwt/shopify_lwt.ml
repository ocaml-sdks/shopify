include Openapi_lwt.Make (Shopify_api.Api)
module Graphql = Shopify_api.Graphql (Runner)
module B = Shopify_api.Bulk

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
