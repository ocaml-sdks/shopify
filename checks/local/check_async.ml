(* checks/local with Shopify_async. *)

open Async
open Common
module G = Shopify_async.Graphql

let hits name =
  let base = Stdlib.Option.get (Stdlib.Sys.getenv_opt "SHOPIFY_CHECK_SERVER") in
  let client =
    Shopify_async.Client.make ~base_url:base (Openapi_runner.Headers [])
  in
  Shopify_async.run client
    (Openapi_runtime.make ~meth:`GET ~path:("/hits/" ^ name)
       ~response:Openapi_runtime.Text ())

let main () =
  let client = Shopify_async.Client.from_env () in
  let graphql = G.Client.make client in
  let bulk ?(client = client) query =
    Shopify_async.bulk_query ~backoff client query Jsont.json
      (fun acc l -> return (l :: acc))
      []
    >>| function
    | Ok l -> bulk_lines (List.rev l)
    | Error e -> failure e
  in
  let bulk_mutation mutation =
    Shopify_async.bulk_mutation ~backoff client mutation product_variables
      Jsont.json
      (fun acc l -> return (l :: acc))
      []
    >>| function
    | Ok l -> mutation_lines l
    | Error e -> failure e
  in
  G.query graphql shop >>= fun r ->
  line "shop" (show shop_line r);
  G.query graphql product_count >>= fun r ->
  line "products count" (show count_line r);
  ( G.query graphql products >>= function
    | Ok page -> G.drain graphql page
    | Error e -> return (Error e) )
  >>= fun r ->
  line "products, every page" (show (String.concat ", ") r);
  let start = Core_unix.gettimeofday () in
  G.query ~operation_name:"throttled_async" graphql shop >>= fun r ->
  line "throttled once"
    (show
       (fun s ->
         shop_line s ^ ", " ^ waited ~start ~stop:(Core_unix.gettimeofday ()))
       r);
  G.query ~operation_name:"too_costly_async" graphql shop >>= fun r ->
  hits "too_costly_async" >>= fun n ->
  line "too costly" (show shop_line r ^ ", requests: " ^ n);
  G.query (G.Client.make (Shopify_async.Client.make wrong_token)) shop
  >>= fun r ->
  line "a wrong token" (show shop_line r);
  bulk
    "{ products { edges { node { id title variants { edges { node { id title } \
     } } } } } }"
  >>= fun s ->
  line "bulk query" s;
  bulk "{ nothing }" >>= fun s ->
  line "bulk query without results" s;
  bulk "{ orders { edges { node { id } } } }" >>= fun s ->
  line "bulk query that fails" s;
  bulk "{ invalid }" >>= fun s ->
  line "bulk query refused" s;
  bulk_mutation create_products >>= fun s ->
  line "bulk mutation" s;
  bulk_mutation (create_products ^ " # nofile") >>= fun s ->
  line "bulk mutation refused" s;
  let app_client app =
    let http = Shopify_async.Client.make (Openapi_runner.Headers []) in
    Shopify_async.Client.make
      ~credentials:(Shopify_async.app_credentials http app)
      (Openapi_runner.Headers [])
  in
  let client = app_client (app "app_async") in
  let graphql = G.Client.make client in
  G.query graphql shop >>= fun r ->
  hits "grant_app_async" >>= fun n ->
  line "an app's token" (show shop_line r ^ ", tokens: " ^ n);
  G.query ~operation_name:"revoke_async" graphql shop >>= fun r ->
  hits "grant_app_async" >>= fun n ->
  line "an app's token, revoked" (show shop_line r ^ ", tokens: " ^ n);
  bulk ~client
    "{ products { edges { node { id title variants { edges { node { id title } \
     } } } } } }"
  >>= fun s ->
  line "bulk query, an app's token" s;
  G.query
    (G.Client.make (app_client (app ~secret:false "app_async_wrong")))
    shop
  >>= fun r ->
  line "an app with a wrong secret" (show shop_line r);
  G.query
    (G.Client.make (Shopify_async.from_env ~getenv:(app_env "env_async") ()))
    shop
  >>= fun r ->
  hits "grant_env_async" >>= fun n ->
  line "an app, from the environment" (show shop_line r ^ ", tokens: " ^ n);
  let module SF = Shopify_async.Storefront in
  let client = SF.Graphql.Client.make (SF.Client.from_env ()) in
  SF.Graphql.query client storefront_shop >>= fun r ->
  line "storefront" (show Fun.id r);
  SF.Graphql.query client storefront_products >>= fun r ->
  (match r with
    | Ok page -> SF.Graphql.drain client page
    | Error e -> return (Error e))
  >>= fun r ->
  line "storefront products, every page" (show (String.concat ", ") r);
  SF.Graphql.query client storefront_products_fr >>= fun r ->
  (match r with
    | Ok page -> SF.Graphql.drain client page
    | Error e -> return (Error e))
  >>= fun r ->
  line "storefront products, in France" (show (String.concat ", ") r);
  SF.Graphql.query
    (SF.Graphql.Client.make (SF.Client.make public_token))
    storefront_shop
  >>= fun r ->
  line "storefront, a public token" (show Fun.id r);
  SF.Graphql.run
    (SF.Graphql.Client.make (SF.Client.make private_token))
    (Shopify_api.Storefront.query_op ~buyer_ip:"203.0.113.7" storefront_shop)
  >>= fun r ->
  line "storefront, a private token" (show Fun.id r);
  SF.Graphql.query
    (SF.Graphql.Client.make
       (SF.Client.make ~headers:[ buyer "198.51.100.4" ] private_token))
    storefront_shop
  >>= fun r ->
  line "storefront, a buyer's client" (show Fun.id r);
  SF.Graphql.query ~operation_name:"sf_throttled_async" client storefront_shop
  >>= fun r ->
  hits "sf_throttled_async" >>= fun n ->
  line "storefront, throttled once" (show Fun.id r ^ ", requests: " ^ n);
  SF.Graphql.query ~operation_name:"sf_locked_async" client storefront_shop
  >>= fun r ->
  hits "sf_locked_async" >>| fun n ->
  line "storefront, a locked shop" (show Fun.id r ^ ", requests: " ^ n)

let () = Thread_safe.block_on_async_exn main
