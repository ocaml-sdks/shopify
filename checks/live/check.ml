(* checks/live/check.exe: reads a shop's data and changes none of it,
   but starts one bulk operation in the shop. It prints the
   shop's currency (not its name), how many products it has, and what the
   pages of products and a bulk query of them give.

   The tokens come from the app's client ID and secret when
   SHOPIFY_CLIENT_ID and SHOPIFY_CLIENT_SECRET are set, or else from
   SHOPIFY_ACCESS_TOKEN. *)

module S = Shopify_graphql
open Lwt.Syntax

let fail what e =
  flush stdout;
  Format.eprintf "%s: %a@." what Shopify_api.Bulk.pp_failure e;
  exit 1

let get what = function Ok v -> v | Error e -> fail what (e :> Shopify_api.Bulk.failure)

let client () =
  match (Sys.getenv_opt "SHOPIFY_CLIENT_ID", Sys.getenv_opt "SHOPIFY_CLIENT_SECRET") with
  | Some client_id, Some client_secret ->
      let shop = Option.value (Sys.getenv_opt "SHOPIFY_SHOP") ~default:"" in
      let app = Shopify_api.app ~client_id ~client_secret shop in
      let credentials = Shopify_lwt.app_credentials (Shopify_lwt.Client.make (Openapi_runner.Headers [])) app in
      print_endline "tokens: the app's, from its client ID and secret";
      Shopify_lwt.Client.make ~base_url:(Shopify_api.base_url shop) ~credentials (Openapi_runner.Headers [])
  | _ ->
      print_endline "tokens: SHOPIFY_ACCESS_TOKEN";
      Shopify_lwt.Client.from_env ()

let main () =
  let client = client () in
  let* currency = Lwt.map (get "shop") (Shopify_lwt.Graphql.query client (S.Query.shop S.Shop.currency_code)) in
  Printf.printf "shop: currency %s, API version %s\n" (S.Currency_code.to_string currency) Shopify_api.version;
  let* count = Lwt.map (get "productsCount") (Shopify_lwt.Graphql.query client (S.Query.products_count S.Count.count)) in
  let count = Option.value count ~default:(-1) in
  Printf.printf "products: %d\n" count;
  let* first = Lwt.map (get "products") (Shopify_lwt.Graphql.query client (S.Query.products_paged ~first:3 S.Product.id)) in
  let* ids = Lwt.map (get "products, the next pages") (Shopify_lwt.Graphql.drain client first) in
  Printf.printf "products, 3 a page: %d, %s\n" (List.length ids)
    (if List.length ids = count then "as many as the count" else "not the count?!");
  let distinct = List.sort_uniq compare (List.map Graphql_select.Id.to_string ids) in
  if List.length distinct <> List.length ids then print_endline "  some repeated?!";
  let* r =
    Shopify_lwt.bulk_query client "{ products { edges { node { id variants { edges { node { id } } } } } } }" Jsont.json
      (fun n _ -> Lwt.return (n + 1))
      0
  in
  (match r with
  | Ok n -> Printf.printf "bulk query of the products and their variants: %d lines\n" n
  | Error e -> fail "bulk query" e);
  Lwt.return_unit

let () = Lwt_main.run (main ())
