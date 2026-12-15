(* checks/live/storefront.exe: reads a shop's storefront with the
   Storefront API, and changes nothing. It prints which token it sends,
   the shop's currency (not its name), how many products every page of
   them gives and how many are for sale, and the currency of the first
   one's price; then the first page again in the context of the United
   States and of Japan (@inContext), with its currency. A query that fails prints why, and the others still run:
   whether a shop answers without a token, such as a development store
   behind a password, is what it is for.

   It needs SHOPIFY_SHOP. SHOPIFY_STOREFRONT_PRIVATE_TOKEN or
   SHOPIFY_STOREFRONT_TOKEN, if set, is sent; without either, the
   queries go without a token. The Admin API's token is never sent. *)

module F = Shopify_storefront
module SF = Shopify_lwt.Storefront
open Lwt.Syntax
open Graphql_select.Selection

let failed what e =
  Format.printf "%s: %a@." what Shopify_api.Bulk.pp_failure
    (e :> Shopify_api.Bulk.failure)

let product =
  let+ title = F.Product.title
  and+ for_sale = F.Product.available_for_sale
  and+ currency =
    F.Product.price_range
      (F.Product_price_range.min_variant_price F.Money_v2.currency_code)
  in
  (title, for_sale, currency)

let main () =
  print_endline
    (match
       ( Sys.getenv_opt "SHOPIFY_STOREFRONT_PRIVATE_TOKEN",
         Sys.getenv_opt "SHOPIFY_STOREFRONT_TOKEN" )
     with
    | Some t, _ when String.trim t <> "" ->
        "token: SHOPIFY_STOREFRONT_PRIVATE_TOKEN"
    | _, Some t when String.trim t <> "" -> "token: SHOPIFY_STOREFRONT_TOKEN"
    | _ -> "token: none");
  let client = SF.Client.from_env () in
  let graphql = SF.Graphql.Client.make client in
  let* r =
    SF.Graphql.query graphql
      (F.Query.shop (F.Shop.payment_settings F.Payment_settings.currency_code))
  in
  (match r with
  | Ok c ->
      Printf.printf "shop: currency %s, API version %s\n"
        (F.Currency_code.to_string c)
        Shopify_api.version
  | Error e -> failed "shop" e);
  let* r =
    SF.Graphql.query graphql (F.Query.products_paged ~first:10 product)
  in
  let* r =
    match r with
    | Ok page -> SF.Graphql.drain graphql page
    | Error e -> Lwt.return (Error e)
  in
  (match r with
  | Ok products -> (
      let for_sale = List.length (List.filter (fun (_, s, _) -> s) products) in
      Printf.printf "products: %d, for sale %d, all titled %b\n"
        (List.length products) for_sale
        (List.for_all (fun (t, _, _) -> t <> "") products);
      match products with
      | (_, _, c) :: _ ->
          Printf.printf "first product's price: in %s\n"
            (F.Currency_code.to_string c)
      | [] -> ())
  | Error e -> failed "products" e);
  (* The same, in the context of other countries: accepted, with the
     currency that the shop's markets give them. *)
  let in_country country =
    let name = F.Country_code.to_string country in
    Lwt.map
      (function
        | Ok (page : _ Graphql_select.Page.t) ->
            Printf.printf "in %s: first page %d products%s\n" name
              (List.length page.items)
              (match page.items with
              | (_, _, c) :: _ ->
                  ", first price in " ^ F.Currency_code.to_string c
              | [] -> "")
        | Error e -> failed ("in " ^ name) e)
      (SF.Graphql.query graphql
         (F.Query.in_context ~country
            (F.Query.products_paged ~first:10 product)))
  in
  let* () = Lwt_list.iter_s in_country [ `US; `JP ] in
  Lwt.return_unit

let () = Lwt_main.run (main ())
