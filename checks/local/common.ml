(* The cases of checks/local, the same for each runner: the queries, and
   how to print what comes back. *)

module S = Shopify_graphql
open Graphql_select.Selection

let shop = S.Query.shop (let+ name = S.Shop.name and+ currency = S.Shop.currency_code in (name, currency))
let product_count = S.Query.products_count S.Count.count
let products = S.Query.products_paged ~first:2 S.Product.title
let backoff = { Openapi_runner.Poll.initial = 0.05; multiplier = 1.; max_delay = 0.05 }
let wrong_token = Openapi_runner.Headers [ ("X-Shopify-Access-Token", "wrong") ]
let line name s = Printf.printf "%-38s %s\n%!" name s

let failure f =
  let s = Format.asprintf "%a" Shopify_api.Bulk.pp_failure f in
  String.concat " " (List.filter (( <> ) "") (List.map String.trim (String.split_on_char '\n' s)))

let show f = function Ok v -> f v | Error e -> failure (e :> Shopify_api.Bulk.failure)
let shop_line (name, currency) = Printf.sprintf "%s, %s" name (S.Currency_code.to_string currency)

let count_line = function
  | Some c -> string_of_int c
  | None -> "none"

let waited ~start ~stop =
  let d = stop -. start in
  if d >= 0.35 && d < 3. then "waited for the bucket" else Printf.sprintf "waited %.2f s?!" d

let bulk_lines lines =
  let kind l =
    match Jsont.Json.decode (Jsont.Object.map Fun.id |> Jsont.Object.opt_mem "__parentId" Jsont.string ~enc:Fun.id |> Jsont.Object.skip_unknown |> Jsont.Object.finish) l with
    | Ok (Some _) -> `Child
    | Ok None -> `Root
    | Error _ -> `Bad
  in
  let roots = List.length (List.filter (fun l -> kind l = `Root) lines) in
  Printf.sprintf "%d lines: %d products, %d variants" (List.length lines) roots (List.length lines - roots)
