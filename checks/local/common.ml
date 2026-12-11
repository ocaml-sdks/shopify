(* The cases of checks/local, the same for each runner: the queries, and
   how to print what comes back. *)

module S = Shopify_graphql
open Graphql_select.Selection

let shop =
  S.Query.shop
    (let+ name = S.Shop.name and+ currency = S.Shop.currency_code in
     (name, currency))

let product_count = S.Query.products_count S.Count.count
let products = S.Query.products_paged ~first:2 S.Product.title

module F = Shopify_storefront

let storefront_shop = F.Query.shop F.Shop.name
let storefront_products = F.Query.products_paged ~first:2 F.Product.title
let storefront_products_fr = F.Query.in_context ~country:`FR storefront_products

let public_token =
  Openapi_runner.Headers
    (Shopify_api.Storefront.token_headers (Public "public-test"))

let private_token =
  Openapi_runner.Headers
    (Shopify_api.Storefront.token_headers (Private "private-test"))

let buyer = Shopify_api.Storefront.buyer_ip_header

let backoff =
  { Openapi_runner.Poll.initial = 0.05; multiplier = 1.; max_delay = 0.05 }

let wrong_token = Openapi_runner.Headers [ ("X-Shopify-Access-Token", "wrong") ]

(* The stand-in's URL, whose port changes, written SERVER. *)
let mask s =
  match Sys.getenv_opt "SHOPIFY_CHECK_SERVER" with
  | None | Some "" -> s
  | Some server ->
      let n = String.length server in
      let b = Buffer.create (String.length s) in
      let rec go i =
        if i >= String.length s then ()
        else if i + n <= String.length s && String.sub s i n = server then (
          Buffer.add_string b "SERVER";
          go (i + n))
        else (
          Buffer.add_char b s.[i];
          go (i + 1))
      in
      go 0;
      Buffer.contents b

let line name s = Printf.printf "%-38s %s\n%!" name (mask s)

let failure f =
  let s = Format.asprintf "%a" Shopify_api.Bulk.pp_failure f in
  String.concat " "
    (List.filter (( <> ) "")
       (List.map String.trim (String.split_on_char '\n' s)))

let show f = function
  | Ok v -> f v
  | Error e -> failure (e :> Shopify_api.Bulk.failure)

let shop_line (name, currency) =
  Printf.sprintf "%s, %s" name (S.Currency_code.to_string currency)

let count_line = function Some c -> string_of_int c | None -> "none"

let waited ~start ~stop =
  let d = stop -. start in
  if d >= 0.35 && d < 3. then "waited for the bucket"
  else Printf.sprintf "waited %.2f s?!" d

let bulk_lines lines =
  let kind l =
    match
      Jsont.Json.decode
        (Jsont.Object.map Fun.id
        |> Jsont.Object.opt_mem "__parentId" Jsont.string ~enc:Fun.id
        |> Jsont.Object.skip_unknown |> Jsont.Object.finish)
        l
    with
    | Ok (Some _) -> `Child
    | Ok None -> `Root
    | Error _ -> `Bad
  in
  let roots = List.length (List.filter (fun l -> kind l = `Root) lines) in
  Printf.sprintf "%d lines: %d products, %d variants" (List.length lines) roots
    (List.length lines - roots)

(* The environment, with the client ID and secret of the stand-in's app
   [id] in place of the access token. *)
let app_env id = function
  | "SHOPIFY_CLIENT_ID" -> Some id
  | "SHOPIFY_CLIENT_SECRET" -> Some ("SECRET-" ^ id)
  | "SHOPIFY_ACCESS_TOKEN" -> None
  | v -> Sys.getenv_opt v

(* An app of the stand-in, whose secret is SECRET-<id>, and its token
   endpoint. *)
let app ?(secret = true) id =
  let server = Option.get (Sys.getenv_opt "SHOPIFY_CHECK_SERVER") in
  Openapi_oauth2.client
    ~client_secret:(if secret then "SECRET-" ^ id else "wrong")
    ~token_endpoint:(server ^ "/admin/oauth/access_token")
    id

(* A bulk mutation that creates three products, the second without a
   title, which the stand-in refuses; and how many lines came back. *)
let create_products =
  "mutation($product: ProductCreateInput!) { productCreate(product: $product) \
   { product { id title } userErrors { field message } } }"

let product_variables =
  List.map
    (fun title ->
      Jsont.Json.(
        object'
          [
            mem (name "product") (object' [ mem (name "title") (string title) ]);
          ]))
    [ "Hat"; ""; "Scarf" ]

let mutation_lines lines =
  let open Jsont.Object in
  let product =
    map Fun.id
    |> mem "product" (Jsont.option Jsont.json) ~enc:Fun.id
    |> skip_unknown |> finish
  in
  let data =
    map Fun.id
    |> mem "productCreate" product ~enc:Fun.id
    |> skip_unknown |> finish
  in
  let line =
    map (fun n p -> (n, p))
    |> mem "__lineNumber" Jsont.int ~enc:fst
    |> mem "data" data ~enc:snd |> skip_unknown |> finish
  in
  let decoded =
    List.map (fun l -> Result.to_option (Jsont.Json.decode line l)) lines
  in
  let ok = List.filter_map Fun.id decoded in
  let numbers = List.sort compare (List.map fst ok) in
  let created = List.length (List.filter (fun (_, p) -> p <> None) ok) in
  Printf.sprintf "%d lines, numbered %s: %d products, %d refused%s"
    (List.length lines)
    (String.concat " " (List.map string_of_int numbers))
    created
    (List.length ok - created)
    (if List.length ok = List.length lines then "" else ", some not decoded")
