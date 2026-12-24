(* checks/local with Shopify_eio. *)

open Common
module G = Shopify_eio.Graphql

let () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let conn =
    Openapi_eio.make ~sw ~net:(Eio.Stdenv.net env) ~clock:(Eio.Stdenv.clock env)
      ()
  in
  let client = Shopify_eio.Client.from_env conn in
  let graphql = G.Client.make client in
  let hits name =
    let base = Option.get (Sys.getenv_opt "SHOPIFY_CHECK_SERVER") in
    let client =
      Shopify_eio.Client.make ~base_url:base (Openapi_runner.Headers []) conn
    in
    Shopify_eio.run client
      (Openapi_runtime.make ~meth:`GET ~path:("/hits/" ^ name)
         ~response:Openapi_runtime.Text ())
  in
  let bulk ?(client = client) query =
    match
      Shopify_eio.bulk_query ~backoff client query Jsont.json
        (fun acc l -> l :: acc)
        []
    with
    | Ok l -> bulk_lines (List.rev l)
    | Error e -> failure e
  in
  let bulk_mutation mutation =
    match
      Shopify_eio.bulk_mutation ~backoff client mutation product_variables
        Jsont.json
        (fun acc l -> l :: acc)
        []
    with
    | Ok l -> mutation_lines l
    | Error e -> failure e
  in
  line "shop" (show shop_line (G.query graphql shop));
  line "products count" (show count_line (G.query graphql product_count));
  let r =
    match G.query graphql products with
    | Ok page -> G.drain graphql page
    | Error e -> Error e
  in
  line "products, every page" (show (String.concat ", ") r);
  let start = Unix.gettimeofday () in
  let r = G.query ~operation_name:"throttled_eio" graphql shop in
  line "throttled once"
    (show
       (fun s ->
         shop_line s ^ ", " ^ waited ~start ~stop:(Unix.gettimeofday ()))
       r);
  let r = G.query ~operation_name:"too_costly_eio" graphql shop in
  line "too costly" (show shop_line r ^ ", requests: " ^ hits "too_costly_eio");
  line "a wrong token"
    (show shop_line
       (G.query (G.Client.make (Shopify_eio.Client.make wrong_token conn)) shop));
  line "bulk query"
    (bulk
       "{ products { edges { node { id title variants { edges { node { id \
        title } } } } } } }");
  line "bulk query without results" (bulk "{ nothing }");
  line "bulk query that fails" (bulk "{ orders { edges { node { id } } } }");
  line "bulk query refused" (bulk "{ invalid }");
  line "bulk mutation" (bulk_mutation create_products);
  line "bulk mutation refused" (bulk_mutation (create_products ^ " # nofile"));
  let app_client app =
    let http = Shopify_eio.Client.make (Openapi_runner.Headers []) conn in
    Shopify_eio.Client.make
      ~credentials:(Shopify_eio.app_credentials http app)
      (Openapi_runner.Headers []) conn
  in
  let client = app_client (app "app_eio") in
  let graphql = G.Client.make client in
  let r = G.query graphql shop in
  line "an app's token" (show shop_line r ^ ", tokens: " ^ hits "grant_app_eio");
  let r = G.query ~operation_name:"revoke_eio" graphql shop in
  line "an app's token, revoked"
    (show shop_line r ^ ", tokens: " ^ hits "grant_app_eio");
  line "bulk query, an app's token"
    (bulk ~client
       "{ products { edges { node { id title variants { edges { node { id \
        title } } } } } } }");
  line "an app with a wrong secret"
    (show shop_line
       (G.query
          (G.Client.make (app_client (app ~secret:false "app_eio_wrong")))
          shop));
  let r =
    G.query
      (G.Client.make (Shopify_eio.from_env ~getenv:(app_env "env_eio") conn))
      shop
  in
  line "an app, from the environment"
    (show shop_line r ^ ", tokens: " ^ hits "grant_env_eio");
  let module SF = Shopify_eio.Storefront in
  let client = SF.Graphql.Client.make (SF.Client.from_env conn) in
  line "storefront" (show Fun.id (SF.Graphql.query client storefront_shop));
  let r =
    match SF.Graphql.query client storefront_products with
    | Ok page -> SF.Graphql.drain client page
    | Error e -> Error e
  in
  line "storefront products, every page" (show (String.concat ", ") r);
  let r =
    match SF.Graphql.query client storefront_products_fr with
    | Ok page -> SF.Graphql.drain client page
    | Error e -> Error e
  in
  line "storefront products, in France" (show (String.concat ", ") r);
  line "storefront, a public token"
    (show Fun.id
       (SF.Graphql.query
          (SF.Graphql.Client.make (SF.Client.make public_token conn))
          storefront_shop));
  let r =
    SF.Graphql.run
      (SF.Graphql.Client.make (SF.Client.make private_token conn))
      (Shopify_api.Storefront.query_op ~buyer_ip:"203.0.113.7" storefront_shop)
  in
  line "storefront, a private token" (show Fun.id r);
  let r =
    SF.Graphql.query
      (SF.Graphql.Client.make
         (SF.Client.make ~headers:[ buyer "198.51.100.4" ] private_token conn))
      storefront_shop
  in
  line "storefront, a buyer's client" (show Fun.id r);
  let r =
    SF.Graphql.query ~operation_name:"sf_throttled_eio" client storefront_shop
  in
  line "storefront, throttled once"
    (show Fun.id r ^ ", requests: " ^ hits "sf_throttled_eio");
  let r =
    SF.Graphql.query ~operation_name:"sf_locked_eio" client storefront_shop
  in
  line "storefront, a locked shop"
    (show Fun.id r ^ ", requests: " ^ hits "sf_locked_eio")
