(* checks/local with Shopify_eio. *)

open Common
module G = Shopify_eio.Graphql

let () =
  Eio_main.run @@ fun env ->
  let conn = Openapi_eio.make ~net:(Eio.Stdenv.net env) ~clock:(Eio.Stdenv.clock env) () in
  let client = Shopify_eio.Client.from_env conn in
  let hits name =
    let base = Option.get (Sys.getenv_opt "SHOPIFY_CHECK_SERVER") in
    let client = Shopify_eio.Client.make ~base_url:base (Openapi_runner.Headers []) conn in
    Shopify_eio.run client (Openapi_runtime.make ~meth:`GET ~path:("/hits/" ^ name) ~response:Openapi_runtime.Text ())
  in
  let bulk ?(client = client) query =
    match Shopify_eio.bulk_query ~backoff client query Jsont.json (fun acc l -> l :: acc) [] with
    | Ok l -> bulk_lines (List.rev l)
    | Error e -> failure e
  in
  let bulk_mutation mutation =
    match Shopify_eio.bulk_mutation ~backoff client mutation product_variables Jsont.json (fun acc l -> l :: acc) [] with
    | Ok l -> mutation_lines l
    | Error e -> failure e
  in
  line "shop" (show shop_line (G.query client shop));
  line "products count" (show count_line (G.query client product_count));
  let r = match G.query client products with Ok page -> G.drain client page | Error e -> Error e in
  line "products, every page" (show (String.concat ", ") r);
  let start = Unix.gettimeofday () in
  let r = G.query ~operation_name:"throttled_eio" client shop in
  line "throttled once" (show (fun s -> shop_line s ^ ", " ^ waited ~start ~stop:(Unix.gettimeofday ())) r);
  let r = G.query ~operation_name:"too_costly_eio" client shop in
  line "too costly" (show shop_line r ^ ", requests: " ^ hits "too_costly_eio");
  line "a wrong token" (show shop_line (G.query (Shopify_eio.Client.make wrong_token conn) shop));
  line "bulk query" (bulk "{ products { edges { node { id title variants { edges { node { id title } } } } } } }");
  line "bulk query without results" (bulk "{ nothing }");
  line "bulk query that fails" (bulk "{ orders { edges { node { id } } } }");
  line "bulk query refused" (bulk "{ invalid }");
  line "bulk mutation" (bulk_mutation create_products);
  line "bulk mutation refused" (bulk_mutation (create_products ^ " # nofile"));
  let app_client app =
    let http = Shopify_eio.Client.make (Openapi_runner.Headers []) conn in
    Shopify_eio.Client.make ~credentials:(Shopify_eio.app_credentials http app) (Openapi_runner.Headers []) conn
  in
  let client = app_client (app "app_eio") in
  let r = G.query client shop in
  line "an app's token" (show shop_line r ^ ", tokens: " ^ hits "grant_app_eio");
  let r = G.query ~operation_name:"revoke_eio" client shop in
  line "an app's token, revoked" (show shop_line r ^ ", tokens: " ^ hits "grant_app_eio");
  line "bulk query, an app's token" (bulk ~client "{ products { edges { node { id title variants { edges { node { id title } } } } } } }");
  line "an app with a wrong secret" (show shop_line (G.query (app_client (app ~secret:false "app_eio_wrong")) shop));
  let r = G.query (Shopify_eio.from_env ~getenv:(app_env "env_eio") conn) shop in
  line "an app, from the environment" (show shop_line r ^ ", tokens: " ^ hits "grant_env_eio")
