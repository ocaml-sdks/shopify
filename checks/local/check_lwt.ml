(* checks/local with Shopify_lwt and libcurl. *)

open Common
open Lwt.Syntax
module G = Shopify_lwt.Graphql

let hits name =
  let base = Option.get (Sys.getenv_opt "SHOPIFY_CHECK_SERVER") in
  let client =
    Shopify_lwt.Client.make ~base_url:base (Openapi_runner.Headers [])
  in
  Shopify_lwt.run client
    (Openapi_runtime.make ~meth:`GET ~path:("/hits/" ^ name)
       ~response:Openapi_runtime.Text ())

let bulk client query =
  Lwt.map
    (function Ok l -> bulk_lines (List.rev l) | Error e -> failure e)
    (Shopify_lwt.bulk_query ~backoff client query Jsont.json
       (fun acc l -> Lwt.return (l :: acc))
       [])

let bulk_mutation client mutation =
  Lwt.map
    (function Ok l -> mutation_lines l | Error e -> failure e)
    (Shopify_lwt.bulk_mutation ~backoff client mutation product_variables
       Jsont.json
       (fun acc l -> Lwt.return (l :: acc))
       [])

let () =
  let client = Shopify_lwt.Client.from_env () in
  let graphql = G.Client.make client in
  Lwt_main.run
    (let* r = G.query graphql shop in
     line "shop" (show shop_line r);
     let* r = G.query graphql product_count in
     line "products count" (show count_line r);
     let* r = G.query graphql products in
     let* r =
       match r with
       | Ok page -> G.drain graphql page
       | Error e -> Lwt.return (Error e)
     in
     line "products, every page" (show (String.concat ", ") r);
     let start = Unix.gettimeofday () in
     let* r = G.query ~operation_name:"throttled_lwt" graphql shop in
     line "throttled once"
       (show
          (fun s ->
            shop_line s ^ ", " ^ waited ~start ~stop:(Unix.gettimeofday ()))
          r);
     let* r = G.query ~operation_name:"too_costly_lwt" graphql shop in
     let* n = hits "too_costly_lwt" in
     line "too costly" (show shop_line r ^ ", requests: " ^ n);
     let* r =
       G.query (G.Client.make (Shopify_lwt.Client.make wrong_token)) shop
     in
     line "a wrong token" (show shop_line r);
     let* s =
       bulk client
         "{ products { edges { node { id title variants { edges { node { id \
          title } } } } } } }"
     in
     line "bulk query" s;
     let* s = bulk client "{ nothing }" in
     line "bulk query without results" s;
     let* s = bulk client "{ orders { edges { node { id } } } }" in
     line "bulk query that fails" s;
     let* s = bulk client "{ invalid }" in
     line "bulk query refused" s;
     let* s = bulk_mutation client create_products in
     line "bulk mutation" s;
     let* s = bulk_mutation client (create_products ^ " # nofile") in
     line "bulk mutation refused" s;
     let app_client app =
       let http = Shopify_lwt.Client.make (Openapi_runner.Headers []) in
       Shopify_lwt.Client.make
         ~credentials:(Shopify_lwt.app_credentials http app)
         (Openapi_runner.Headers [])
     in
     let client = app_client (app "app_lwt") in
     let graphql = G.Client.make client in
     let* r = G.query graphql shop in
     let* n = hits "grant_app_lwt" in
     line "an app's token" (show shop_line r ^ ", tokens: " ^ n);
     let* r = G.query ~operation_name:"revoke_lwt" graphql shop in
     let* n = hits "grant_app_lwt" in
     line "an app's token, revoked" (show shop_line r ^ ", tokens: " ^ n);
     let* s =
       bulk client
         "{ products { edges { node { id title variants { edges { node { id \
          title } } } } } } }"
     in
     line "bulk query, an app's token" s;
     let* r =
       G.query
         (G.Client.make (app_client (app ~secret:false "app_lwt_wrong")))
         shop
     in
     line "an app with a wrong secret" (show shop_line r);
     let* r =
       G.query
         (G.Client.make (Shopify_lwt.from_env ~getenv:(app_env "env_lwt") ()))
         shop
     in
     let* n = hits "grant_env_lwt" in
     line "an app, from the environment" (show shop_line r ^ ", tokens: " ^ n);
     let module SF = Shopify_lwt.Storefront in
     let client = SF.Graphql.Client.make (SF.Client.from_env ()) in
     let* r = SF.Graphql.query client storefront_shop in
     line "storefront" (show Fun.id r);
     let* r = SF.Graphql.query client storefront_products in
     let* r =
       match r with
       | Ok page -> SF.Graphql.drain client page
       | Error e -> Lwt.return (Error e)
     in
     line "storefront products, every page" (show (String.concat ", ") r);
     let* r = SF.Graphql.query client storefront_products_fr in
     let* r =
       match r with
       | Ok page -> SF.Graphql.drain client page
       | Error e -> Lwt.return (Error e)
     in
     line "storefront products, in France" (show (String.concat ", ") r);
     let* r =
       SF.Graphql.query
         (SF.Graphql.Client.make (SF.Client.make public_token))
         storefront_shop
     in
     line "storefront, a public token" (show Fun.id r);
     let* r =
       SF.Graphql.run
         (SF.Graphql.Client.make (SF.Client.make private_token))
         (Shopify_api.Storefront.query_op ~buyer_ip:"203.0.113.7"
            storefront_shop)
     in
     line "storefront, a private token" (show Fun.id r);
     let* r =
       SF.Graphql.query
         (SF.Graphql.Client.make
            (SF.Client.make ~headers:[ buyer "198.51.100.4" ] private_token))
         storefront_shop
     in
     line "storefront, a buyer's client" (show Fun.id r);
     let* r =
       SF.Graphql.query ~operation_name:"sf_throttled_lwt" client
         storefront_shop
     in
     let* n = hits "sf_throttled_lwt" in
     line "storefront, throttled once" (show Fun.id r ^ ", requests: " ^ n);
     let* r =
       SF.Graphql.query ~operation_name:"sf_locked_lwt" client storefront_shop
     in
     let* n = hits "sf_locked_lwt" in
     line "storefront, a locked shop" (show Fun.id r ^ ", requests: " ^ n);
     Lwt.return_unit)
