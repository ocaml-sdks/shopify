open Async_kernel
include Openapi_async.Make (Shopify_api.Api)
module Graphql = Shopify_api.Graphql (Runner)
module B = Shopify_api.Bulk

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
