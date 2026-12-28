# OCaml bindings for Shopify's Admin API

This repository lets you use Shopify's Admin API from OCaml. The Admin
API is a GraphQL API: a query names the fields it wants, and the answer
has those fields and no others. Here, queries are OCaml values:

- **Typed queries and mutations**, built from the modules of
  `Shopify_graphql`, one per type of the API, such as `Product`, `Order`
  or `Customer`, generated from Shopify's schema with its documentation.
  A query's result has the type of the fields it asks for, and a field
  that the schema lets be `null` is an option.
- **Pages** of a connection followed for you, and **bulk queries and
  mutations**, which Shopify runs in the background over all the objects
  of a shop, or over a file of inputs.
- **Webhooks** checked and read: their signature, their headers, the
  payloads of orders, products and customers, and those of the privacy
  webhooks that every public app must handle.
- **Rate limits** handled as Shopify asks: a throttled query waits until
  the shop's bucket of points holds its cost again, then is sent again.
- **The Storefront API**, the GraphQL API of a shop's storefront, for
  buyers: its products, carts and customers, in `Shopify_storefront`,
  with or without a token.

One client sends them, with Lwt, Eio or Async, natively or, with Lwt, in
JavaScript and WebAssembly.

The bindings cover the part of the API that most apps use: the shop,
products and collections, orders and fulfillments, customers, inventory
and locations, metafields, webhook subscriptions and bulk operations. The
whole schema would take half an hour to compile. [Binding more of the
API](#binding-more-of-the-api) shows how to generate another part.

The generators, the runtime and the runners are separate projects,
[openapi-gen](https://github.com/ocaml-sdks/openapi-gen) and
[graphql-gen](https://github.com/ocaml-sdks/graphql-gen).

## Getting started

The packages are not released yet. Pin them from this repository, from
the generators', and from navette, whose httpc sends the requests:

<!-- $MDX skip -->
```sh
for p in navette-kit navette-wire navette-httpc navette-httpd navette-lwt navette-eio navette-async; do
  opam pin add -n $p.0.1 git+https://github.com/ocaml-sdks/navette.git
done
opam pin add -n git+https://github.com/ocaml-sdks/openapi-gen.git
opam pin add -n git+https://github.com/ocaml-sdks/graphql-gen.git
opam pin add -n git+https://github.com/ocaml-sdks/shopify.git
opam install shopify-api-lwt
```

You need a shop, such as a development store, and an app installed in
it, with the access scopes that your queries need, such as
`read_products`. For a script, make the store and the app in Shopify's
[Dev Dashboard](https://dev.shopify.com), give the app its scopes in a
version that you release, and install it on the store. The app's
settings show its client ID and secret, from which a program gets its
own access tokens ([An app's tokens](#an-apps-tokens)). A token can also
be had by hand, with the
[client credentials grant](https://shopify.dev/docs/apps/build/authentication-authorization/client-credentials-grant):

<!-- $MDX skip -->
```sh
curl -X POST "https://$SHOP.myshopify.com/admin/oauth/access_token" \
  -d grant_type=client_credentials \
  --data-urlencode "client_id=$CLIENT_ID" --data-urlencode "client_secret=$CLIENT_SECRET"
```

The answer's `access_token` lasts 24 hours; the same request gives a new
one.

### A first query

This program prints the name of the shop and the titles of its first
products. Its `dune` file:

<!-- $MDX skip -->
```dune
(executable
 (name main)
 (libraries shopify-api shopify-api-lwt graphql-select graphql-select-openapi lwt.unix))
```

and `main.ml`:

```ocaml
module S = Shopify_graphql

let query =
  let open Graphql_select.Selection in
  let+ shop = S.Query.shop S.Shop.name
  and+ titles = S.Query.products ~first:10 (S.Connection.nodes S.Product.title) in
  (shop, titles)

let () =
  let graphql = Shopify_lwt.Graphql.Client.make (Shopify_lwt.from_env ()) in
  match Lwt_main.run (Shopify_lwt.Graphql.query graphql query) with
  | Ok (shop, titles) ->
      print_endline shop;
      List.iter (Printf.printf "- %s\n") titles
  | Error e -> Format.eprintf "%a@." Graphql_select_openapi.Failure.pp e
```

`let+` and `and+` put fields together into one query, sent as one
request, and their results into one value.
`Shopify_lwt.Graphql.Client.make` makes a GraphQL client from a client,
whose shop, token, retries and pacing it uses.
`Shopify_lwt.Graphql.query` sends the query to the shop's endpoint and
gives `Ok` with the data, or `Error` when the request fails or the API
rejects the query.

`from_env` reads the shop in `SHOPIFY_SHOP`, such as `my-store` for
`my-store.myshopify.com`, and the token in `SHOPIFY_ACCESS_TOKEN`, or
else an app's client ID and secret (see below). Set
`SHOPIFY_LOG=debug` to see each request on stderr, without the token.
`SHOPIFY_LOG=trace` also prints the bodies of requests and responses, the
first 4 KB of each. They hold whatever the API exchanges, secrets
included, so use `trace` to debug, not in logs that others read.

### An app's tokens

A token had by hand lasts a day. A program that runs longer gets its
own, from the app's client ID and secret, which it asks for when a
request first needs one, and again before it expires. With the client
ID in `SHOPIFY_CLIENT_ID` and the secret in `SHOPIFY_CLIENT_SECRET`,
`from_env` does that, for the shop in `SHOPIFY_SHOP`. Without these
variables, a program puts the client together itself, with
`app_credentials`:

```ocaml
let app_client ~shop ~client_id ~client_secret =
  let app = Shopify_api.app ~client_id ~client_secret shop in
  let credentials = Shopify_lwt.app_credentials (Shopify_lwt.Client.make (Openapi_runner.Headers [])) app in
  Shopify_lwt.Client.make ~base_url:(Shopify_api.base_url shop) ~credentials (Openapi_runner.Headers [])
```

The first client, made without credentials, sends the requests for the
tokens: the client that the tokens are for cannot, since it would need a
token to ask for one. Shopify gives tokens this way only to an app and a
store of the same organization in the Dev Dashboard.

### What a query gives

A query's result follows the schema. `Product.title` is a `string`, but
a product's `featuredMedia` may be `null`, so it gives an option. Amounts
are strings of digits, with a type of their own, since a float would
round them: `Money`, `Decimal`. Here, the lowest price of each product,
with its currency:

```ocaml
let prices =
  let open Graphql_select.Selection in
  let price =
    let+ (S.Types.Decimal amount) = S.Money_v2.amount
    and+ currency = S.Money_v2.currency_code in
    amount ^ " " ^ S.Currency_code.to_string currency
  in
  S.Query.products ~first:20
    (S.Connection.nodes
       (let+ title = S.Product.title
        and+ price = S.Product.price_range_v2 (S.Product_price_range_v2.min_variant_price price) in
        (title, price)))
```

Enums, such as a currency or an order's status, are polymorphic
variants, with a case `` `Unknown `` for the values that Shopify adds
after the bindings were generated.

### Every page

A connection gives a page of nodes at a time, at most 250. The variant
of a connection field ending in `_paged` gives a page that knows how to
ask for the next one, and `Graphql.drain` asks for them all:

```ocaml
let all_titles graphql =
  let open Lwt.Syntax in
  let* first = Shopify_lwt.Graphql.query graphql (S.Query.products_paged ~first:100 S.Product.title) in
  match first with
  | Ok page -> Shopify_lwt.Graphql.drain graphql page
  | Error e -> Lwt.return (Error e)
```

For many objects, a bulk query is better: see below.

### Queries that depend on others

`Graphql.fetch` runs queries in rounds. Those of a round go out
together, ten to a request, each with its own result, and a query that
needs the result of another waits for the next round (`let*`). Here, the
products named by a list of handles, in one round: a request for every
ten handles.

```ocaml
let by_handles graphql handles =
  Shopify_lwt.Graphql.fetch graphql
    Graphql_select_openapi.Fetch.(
      map_p
        (fun handle ->
          fetch
            (S.Query.product_by_identifier
               ~identifier:(S.Product_identifier_input.handle handle)
               S.Product.title))
        handles)
```

`Fetch.fetch_node`, with a type's `lookup` such as
`S.Product.lookup S.Product.title`, gets an object by its ID: the
lookups of a round ask for their IDs together, in one `nodes` field.

### Mutations

A mutation changes something, such as creating a product. Its input is
built with the `make` function of an input type. A mutation answers
with what it changed and with `userErrors`, the reasons it refused the
change, such as a title missing. These are data, not failures: read
them.

```ocaml
let create_product graphql title =
  let open Graphql_select.Selection in
  let mutation =
    S.Mutation.product_create
      ~product:(S.Product_create_input.make ~title ~status:`DRAFT ())
      (let+ id = S.Product_create_payload.product S.Product.id
       and+ errors = S.Product_create_payload.user_errors S.User_error.message in
       (id, errors))
  in
  Lwt.map
    (function
      | Ok (Some (Some id, [])) -> Ok (Graphql_select.Id.to_string id)
      | Ok (Some (_, errors)) -> Error (String.concat "; " errors)
      | Ok None -> Error "no answer"
      | Error e -> Error (Format.asprintf "%a" Graphql_select_openapi.Failure.pp e))
    (Shopify_lwt.Graphql.mutation graphql mutation)
```

Some input types take exactly one of their fields, such as the ways to
name a product: by its ID, its handle or a custom ID. They are `@oneOf`
input objects, and they have a function for each field rather than a
`make`, so that a mutation cannot be given none or two:

```ocaml
let archive_product graphql handle =
  Shopify_lwt.Graphql.mutation graphql
    (S.Mutation.product_update
       ~identifier:(S.Product_update_identifiers.handle handle)
       ~product:(S.Product_update_input.make ~status:`ARCHIVED ())
       (S.Product_update_payload.user_errors S.User_error.message))
```

A query is sent again after a network error or a 5xx. A mutation is not,
since it may have been done already.

### Rate limits

Shopify limits queries by cost rather than by number. Each app has a
bucket of points in each shop, such as 2,000 points refilled at 100
points a second; a query costs points by the objects it may return. When
the bucket does not hold a query's cost, Shopify answers that the query
is throttled. The client then waits until the bucket holds the cost
again, as the cost that the answer reports says, or else a second, and
sends the query again.

So as not to be throttled in the first place, the GraphQL client keeps
what each answer says is left in the bucket, and before a query waits
until the bucket holds what the previous query cost, for 30 seconds at
most. `Graphql.Client.make ~wait_for_budget:0.` sends each query at
once, and `Graphql.Client.budget` gives the points left.

A query that costs more than 1,000 points, whatever the bucket, fails
with the code `MAX_COST_EXCEEDED`: ask for fewer nodes at a time, or use
a bulk query. `Shopify_api.Cost.of_body` reads a response's cost.

`Graphql.drain_all`, `Graphql.fetch` and `Graphql.lookup` send many
queries in one request, so they estimate each query's cost before they
send it, with `Graphql_select.Cost.shopify`, and put no more queries in
a request than 1,000 points allow. Shopify does not publish how it
counts a connection; the rule gives the costs that its public proxy
reported for the queries of `checks/proxy/run.sh`. A request that
Shopify refuses anyway is split in two and sent again.

### Bulk queries

A bulk query runs over all the objects of a shop, without pages and
without a cost limit: all its products with their variants, all its
orders. Shopify runs it in the background and writes the results to a
file of [JSON Lines](https://jsonlines.org/), one object per line.
`bulk_query` starts it, waits for it, and reads the file as it comes:

```ocaml
let count_variants client =
  let query = {|{ products { edges { node { id title variants { edges { node { id sku } } } } } } }|} in
  let is_variant line =
    match Jsont.Json.decode Jsont.(Object.map Fun.id |> Object.opt_mem "__parentId" string ~enc:Fun.id |> Object.skip_unknown |> Object.finish) line with
    | Ok (Some _) -> true
    | _ -> false
  in
  Shopify_lwt.bulk_query client query Jsont.json (fun n line -> Lwt.return (if is_variant line then n + 1 else n)) 0
```

An app made in the Dev Dashboard must enable bulk queries first, in its
settings, under *Access requests*, or Shopify denies them; that lapses
after 31 days without one. The query is a document written by hand, since it runs over whole
connections without `first`. Each line is an object: a node of a nested
connection, such as a variant, comes after its parent, which its
`__parentId` names. `bulk_query` gives `Error` if Shopify refuses the
query or the operation fails; `Shopify_api.Bulk.pp_failure` prints why.

### Bulk mutations

A bulk mutation runs one mutation many times, once for each set of
variables, such as a thousand new products. `bulk_mutation` uploads the
variables, one JSON object per line, starts the operation, waits for it,
and reads its results, a line for each set of variables:

```ocaml
let create_products client titles =
  let mutation =
    {|mutation($product: ProductCreateInput!) {
        productCreate(product: $product) { product { id } userErrors { field message } } }|}
  in
  let variables =
    List.map (fun t -> Jsont.Json.(object' [ mem (name "product") (object' [ mem (name "title") (string t) ]) ])) titles
  in
  Shopify_lwt.bulk_mutation client mutation variables Jsont.json (fun acc line -> Lwt.return (line :: acc)) []
```

The file goes to Google's storage, at an address that Shopify signs, and
the shop's token is not sent there. Each line of the results has the
mutation's response, with its `userErrors`, and the index of its
variables, from 0, in `__lineNumber`: the lines come in any order. A
file may hold up to 100 MB, and an app may run five bulk mutations at
once in a shop.

### Webhooks

Shopify sends the events that an app subscribes to, such as a new order,
to the app's server, as `POST` requests. Each is signed with the app's
client secret: `Shopify_api.Webhook.receive` checks the signature
against the body as received, and reads the headers, in any case:

```ocaml
let handle ~secret ~headers body =
  match Shopify_api.Webhook.receive ~secret ~headers body with
  | Error e ->
      Format.eprintf "%a@." Shopify_api.Webhook.pp_error e;
      401
  | Ok d ->
      (match Shopify_api.Webhook.graphql_id d with
      | Some id -> Printf.printf "%s: %s\n" d.topic (Graphql_select.Id.to_string id)
      | None -> Printf.printf "%s from %s\n" d.topic d.shop_domain);
      200
```

Shopify expects a 2xx within five seconds, or tries again, up to eight
times over four hours: a server should queue the work and answer at
once. A delivery sent again keeps its `webhook_id`, by which a server
can tell that it has seen it. After the app's secret is rotated, Shopify
may sign with the old one for up to an hour: `?previous_secret` accepts
it too.

The body is JSON, in the shape of the REST API's resource, not of the
GraphQL types. `Webhook.Event.of_delivery` decodes the payloads of the
most common topics: orders, products and customers created, updated or
deleted, an order paid, cancelled or fulfilled, and the app
uninstalled. It gives the members that most servers need, each an
option but the ID, since a subscription may ask for only some of them:

```ocaml
let on_event d =
  match Shopify_api.Webhook.Event.of_delivery d with
  | Some (Ok (Order o)) ->
      Printf.printf "%s: order %s, %s %s, %d lines\n" d.topic (Option.value o.name ~default:"?")
        (Option.value o.total_price ~default:"?") (Option.value o.currency ~default:"")
        (List.length o.line_items)
  | Some (Ok (Product p)) -> Printf.printf "%s: %s\n" d.topic (Option.value p.title ~default:"a product")
  | Some (Ok (Deleted id)) -> Printf.printf "%s: %Ld\n" d.topic id
  | Some (Ok _) -> ()
  | Some (Error e) -> prerr_endline e
  | None -> Printf.printf "%s: not decoded\n" d.topic
```

Amounts of money are decimal strings, as Shopify writes them, such as
`"404.95"`. `Webhook.payload` decodes the body with a codec of your own,
for other topics or members, and `Webhook.graphql_id` gives the
resource's GraphQL id, to read it with a typed query. IDs from 2^53 on,
which a float may not hold exactly, decode exactly: Shopify's sample
payloads have such IDs.
Every public app must handle three webhooks for the privacy laws, whose
payloads `Webhook.Compliance` decodes:

```ocaml
let comply d =
  match Shopify_api.Webhook.Compliance.of_delivery d with
  | Some (Ok (Customers_data_request { customer; orders_requested; _ })) ->
      Printf.printf "send %s their data, with %d orders\n" (Option.value customer.email ~default:"the customer")
        (List.length orders_requested)
  | Some (Ok (Customers_redact { customer; _ })) ->
      Printf.printf "delete %s's data\n" (Option.value customer.email ~default:"the customer")
  | Some (Ok (Shop_redact { shop_domain; _ })) -> Printf.printf "delete %s's data\n" shop_domain
  | Some (Error e) -> prerr_endline e
  | None -> ()
```

### With Eio or Async

`shopify-api-eio` and `shopify-api-async` have the same functions, in
`Shopify_eio` and `Shopify_async`. With Eio, a client needs a switch,
which holds its connections, the network and a clock:

```ocaml
let eio_shop () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let conn = Openapi_eio.make ~sw ~net:(Eio.Stdenv.net env) ~clock:(Eio.Stdenv.clock env) () in
  let graphql = Shopify_eio.Graphql.Client.make (Shopify_eio.from_env conn) in
  match Shopify_eio.Graphql.query graphql (S.Query.shop S.Shop.name) with
  | Ok name -> print_endline name
  | Error e -> Format.eprintf "%a@." Graphql_select_openapi.Failure.pp e
```

### The Storefront API

The Storefront API is the API of a shop's storefront, for buyers rather
than for the shop's staff: products and collections, search, a cart and
its checkout, and the customers' accounts. `Shopify_storefront` has the
whole of its schema, which is small, and each runner a `Storefront`
module, with its own client:

```ocaml
module F = Shopify_storefront

let for_sale () =
  let graphql = Shopify_lwt.Storefront.(Graphql.Client.make (Client.from_env ())) in
  let open Graphql_select.Selection in
  let product =
    let+ title = F.Product.title
    and+ price = F.Product.price_range (F.Product_price_range.min_variant_price F.Money_v2.amount) in
    (title, price)
  in
  let open Lwt.Syntax in
  let* r = Shopify_lwt.Storefront.Graphql.query graphql (F.Query.products_paged ~first:10 product) in
  let+ r = match r with Ok page -> Shopify_lwt.Storefront.Graphql.drain graphql page | Error e -> Lwt.return (Error e) in
  match r with
  | Ok products ->
      List.iter (fun (title, F.Types.Decimal price) -> Printf.printf "%s, from %s\n" title price) products
  | Error e -> Format.eprintf "%a@." Graphql_select_openapi.Failure.pp e
```

Products, collections, search, pages and blogs, and the cart need no
token: the client reads the shop in `SHOPIFY_SHOP`, and sends no token
unless `SHOPIFY_STOREFRONT_PRIVATE_TOKEN` or `SHOPIFY_STOREFRONT_TOKEN`
is set. It never sends the Admin API's token. The other parts, such as
metafields, menus and customers, need one of two kinds of token, which
the Headless channel of a shop's admin makes:

- a public token, meant for a browser or a mobile app, where buyers can
  see it;
- a private token, meant for a server. A server that queries on behalf
  of a buyer should give the buyer's IP address, without which Shopify
  may throttle the queries: with a client of its own, made with the
  header `Shopify_api.Storefront.buyer_ip_header ip`, or for one query
  with `Shopify_api.Storefront.query_op ~buyer_ip q` and the runner's
  `Storefront.Graphql.run`.

The Storefront API has no bucket of points, but a query without a token
may cost 1,000 points at most, counted as the Admin API counts them, or
fails with `MAX_COMPLEXITY_EXCEEDED`. `Storefront.Graphql`'s
`drain_all`, `fetch` and `lookup` keep their requests under that limit
by the Admin API's rule, which estimates a little more than the
Storefront API counts. Shopify throttles automated
traffic only, and a throttled query is sent again after a second, twice
as long at each attempt.

`F.Query.in_context` asks for the prices of a country, or the text of a
language, for the whole query, and for the queries of its next pages
too:

```ocaml
let in_japan graphql =
  Shopify_lwt.Storefront.Graphql.query graphql
    (F.Query.in_context ~country:`JP ~language:`JA (F.Query.products_paged ~first:10 F.Product.title))
```

### API versions

Shopify publishes a version of the API each quarter, named after it,
such as `2026-10`, and supports each for a year at least. The bindings
are generated from one version, `Shopify_api.version`, which each
request names in its URL. A request that names a version no longer
supported is answered by the oldest one that is, which may differ from
the bindings: update the bindings at least once a year.

## The packages

| Package | What it has |
|---|---|
| `shopify-api` | `Shopify_graphql`, in `shopify-api.graphql`: the types of the API, for typed queries. `Shopify_storefront`, in `shopify-api.storefront`: those of the Storefront API. `Shopify_api`: the APIs' settings, their rate limits, and the parts of a bulk query |
| `shopify-api-lwt` | The runner for Lwt. Natively, it sends the requests with httpc; link `openapi-lwt-js` in JavaScript |
| `shopify-api-eio` | The runner for Eio (OCaml 5.1 or later) |
| `shopify-api-async` | The runner for Async (OCaml 5.1 or later) |

## Binding more of the API

`graphql/` is generated from Shopify's schema, `gen/spec/admin.json`,
keeping the types that the list `gen/shopify.keep` reaches: a type per
line, followed by the fields it keeps. To bind a field that is missing,
add it there and run `gen/gen-api.sh`.

A program can also have bindings of its own, for another part of the
API, made with graphql-gen and a keep list of its own:

<!-- $MDX skip -->
```sh
graphql-gen --profile shopify --keep my.keep gen/spec/admin.json my_shopify/
```

The `shopify` profile maps Shopify's custom scalars: dates and times are
Ptime values, and `Money`, `Decimal` and `UnsignedInt64` keep their
digits as strings.

## Working on the bindings

- `gen/gen-api.sh` regenerates `graphql/` and `api/version.ml`.
- `gen/update-spec.sh [VERSION]` fetches the schema of a version from
  shopify.dev, which needs no shop, and regenerates the bindings. A
  workflow runs it each quarter, and opens a pull request when the
  schema changed. Moving to a newer version is a decision to take by
  hand.

Development uses checkouts of openapi-gen and graphql-gen, linked as
`openapi-gen` and `graphql-gen`:

<!-- $MDX skip -->
```sh
git clone https://github.com/ocaml-sdks/openapi-gen.git ../openapi-gen
git clone https://github.com/ocaml-sdks/graphql-gen.git ../graphql-gen
ln -s ../openapi-gen openapi-gen
ln -s ../graphql-gen graphql-gen
dune build
```

The checks:

- `checks/local/run.sh` sends queries, a throttled query, bulk queries,
  a bulk mutation, requests with an app's tokens and the Storefront API's
  queries, with each kind of token, through the three
  runners to a local stand-in for a shop, with no shop and no network.
- `checks/live/check.exe` reads a shop: its currency, its products page
  by page and by their IDs, and a bulk query of its products. It changes no data, but
  starts one bulk operation in the shop. It needs `SHOPIFY_SHOP`, and
  `SHOPIFY_CLIENT_ID` and `SHOPIFY_CLIENT_SECRET`, or
  `SHOPIFY_ACCESS_TOKEN`, with the scope `read_products`, and an app
  that has enabled bulk queries.
- `checks/live/throttle.exe` sends queries at once that together cost
  about twice what the shop's bucket of points holds: Shopify throttles
  some, and the client sends them again once the bucket has refilled. It
  changes no data, and needs the same variables as `check.exe`.
- `checks/live/storefront.exe` reads a shop's storefront with the
  Storefront API: its currency and its products, page by page. It
  changes nothing, and needs `SHOPIFY_SHOP` only; it sends
  `SHOPIFY_STOREFRONT_PRIVATE_TOKEN` or `SHOPIFY_STOREFRONT_TOKEN` if
  set. A query that fails prints why, and the others still run. A shop
  whose online store has a password, as a development store's has,
  refuses queries without a token: `Online Store channel is locked.
  (BAD_REQUEST)`. A private token of the Headless channel is accepted
  there, and gives the products published to that channel.
- `checks/live/bulk_mutation.exe` creates two products in a shop with a
  bulk mutation, whose second line Shopify refuses, then deletes the
  products it created. It needs the same variables, with the scope
  `write_products`.
- `checks/proxy/run.sh` sends typed queries to the public proxy of
  Shopify's documentation, a demo shop that needs no credentials, and
  prints the cost that `Graphql_select.Cost.shopify` estimates for each
  beside the one that Shopify reports.

## License

ISC, for the code of this repository. Shopify's schema, in `gen/spec/`,
and the documentation that the bindings copy from it are Shopify's; see
[gen/spec/README.md](gen/spec/README.md).
