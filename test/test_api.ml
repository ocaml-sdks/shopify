module R = Openapi_runner

let () =
  print_endline "base_url";
  List.iter
    (fun shop ->
      Printf.printf "  %-28s %s\n" (Printf.sprintf "%S" shop)
        (match Shopify_api.base_url shop with u -> u | exception Invalid_argument m -> "Invalid_argument: " ^ m))
    [ "my-store"; "my-store.myshopify.com"; " my-store "; "My Store"; ""; "https://my-store.myshopify.com"; "my-store.myshopify.com/"; ".myshopify.com" ];
  Printf.printf "  with a version            %s\n" (Shopify_api.base_url ~version:"2027-01" "my-store");
  print_endline "token_endpoint";
  List.iter
    (fun shop ->
      Printf.printf "  %-25s %s\n" (Printf.sprintf "%S" shop)
        (match Shopify_api.token_endpoint shop with u -> u | exception Invalid_argument m -> "Invalid_argument: " ^ m))
    [ "my-store"; "shop.example.com"; "my store" ];
  let t =
    { Openapi_oauth2.access_token = "TOKEN"; token_type = "bearer"; expires_at = None; refresh_token = None;
      refresh_token_expires_at = None; scope = None; id_token = None }
  in
  List.iter (fun (k, v) -> Printf.printf "  headers: %s: %s\n" k v) (Shopify_api.token_headers t)

let cost requested available =
  Printf.sprintf
    {|"extensions":{"cost":{"requestedQueryCost":%g,"actualQueryCost":null,"throttleStatus":{"maximumAvailable":2000.0,"currentlyAvailable":%g,"restoreRate":100.0}}}|}
    requested available

let throttled requested available =
  Printf.sprintf {|{"errors":[{"message":"Throttled","extensions":{"code":"THROTTLED"}}],%s}|} (cost requested available)

let too_costly =
  Printf.sprintf
    {|{"errors":[{"message":"Query cost is 2003, which exceeds the single query max cost limit (1000).","extensions":{"code":"MAX_COST_EXCEEDED","cost":2003,"maxCost":1000}}],%s}|}
    (cost 2003. 2000.)

let verdict = function
  | R.Retry.Fail -> "Fail"
  | Retry { delay; safe } ->
      Printf.sprintf "Retry (delay %s, safe %b)" (match delay with Some d -> Printf.sprintf "%.2f s" d | None -> "none") safe
  | Rate_limit { delay; minimum; _ } ->
      let opt = function Some d -> Printf.sprintf "%.2f s" d | None -> "none" in
      Printf.sprintf "Rate_limit (delay %s, minimum %s)" (opt delay) (opt minimum)

let () =
  print_endline "cost";
  List.iter
    (fun (name, body) ->
      Printf.printf "  %-26s %s\n" name
        (match Shopify_api.Cost.of_body body with
        | None -> "none"
        | Some c ->
            Printf.sprintf "requested %g, available %g of %g, %g a second; wait %s" c.requested c.available c.maximum
              c.restore_rate
              (match Shopify_api.Cost.wait c with Some w -> Printf.sprintf "%.2f s" w | None -> "none")))
    [
      ("throttled", throttled 50. 10.);
      ("enough left", Printf.sprintf {|{"data":{},%s}|} (cost 50. 1000.));
      ("more than a bucket", Printf.sprintf {|{"data":{},%s}|} (cost 3000. 0.));
      ("none", {|{"data":{}}|});
      ("not JSON", "<html>");
    ];
  print_endline "classify";
  let rules = Shopify_api.Api.retry_rules in
  List.iter
    (fun (name, status, body) -> Printf.printf "  %-26s %s\n" name (verdict (rules.classify ~now:0. ~status ~headers:[] body)))
    [
      ("throttled", 200, throttled 50. 10.);
      ("throttled, no cost", 200, {|{"errors":[{"message":"Throttled","extensions":{"code":"THROTTLED"}}]}|});
      ("max cost exceeded", 200, too_costly);
      ("an error", 200, {|{"errors":[{"message":"Field 'nope' doesn't exist on type 'Shop'"}]}|});
      ("429", 429, {|{"errors":"Exceeded 2 calls per second for api client."}|});
      ("503", 503, "");
    ];
  print_endline "webhooks";
  (* The signature that Python's hmac module computes for this body, with
     the key "hush". *)
  let body = {|{"id":820982911946154508,"email":"jon@example.com"}|} in
  let expected = "D0UMXmhjwBRi4y66TmhJrDlhQABD7zI2fm3p6/QLMo8=" in
  let verify name ~secret ~hmac body =
    Printf.printf "  %-26s %b\n" name (Shopify_api.Webhook.verify ~secret ~hmac body)
  in
  Printf.printf "  %-26s %b\n" "signature" (String.equal (Shopify_api.Webhook.signature ~secret:"hush" body) expected);
  verify "the right signature" ~secret:"hush" ~hmac:expected body;
  verify "with spaces around it" ~secret:"hush" ~hmac:(" " ^ expected ^ " ") body;
  verify "another secret" ~secret:"hushh" ~hmac:expected body;
  verify "another body" ~secret:"hush" ~hmac:expected (body ^ " ");
  verify "in hexadecimal" ~secret:"hush"
    ~hmac:(Openapi_runtime.Sha256.to_hex (Openapi_runtime.Sha256.hmac ~key:"hush" body))
    body;
  verify "empty" ~secret:"hush" ~hmac:"" body;
  print_endline "app_from_env";
  let env l v = List.assoc_opt v l in
  let show l =
    match Shopify_api.app_from_env ~getenv:(env l) () with
    | None -> "none"
    | Some (app, config) ->
        Printf.sprintf "%s, secret %s, base URL %s, credentials %s" (Openapi_oauth2.client_id app)
          (Option.value (Openapi_oauth2.client_secret app) ~default:"-")
          (Option.value config.base_url ~default:"-")
          (match config.auth with Openapi_runner.Headers [] -> "none" | _ -> "some?!")
    | exception Failure m -> "Failure: " ^ m
  in
  List.iter
    (fun (name, l) -> Printf.printf "  %-26s %s\n" name (show l))
    [
      ("nothing", []);
      ("a token only", [ ("SHOPIFY_ACCESS_TOKEN", "t") ]);
      ("an app", [ ("SHOPIFY_CLIENT_ID", "id"); ("SHOPIFY_CLIENT_SECRET", "s"); ("SHOPIFY_SHOP", "my-store") ]);
      ( "an app, a test server",
        [ ("SHOPIFY_CLIENT_ID", "id"); ("SHOPIFY_CLIENT_SECRET", "s"); ("SHOPIFY_BASE_URL", "http://127.0.0.1:8791/admin/api/2026-10") ] );
      ("no secret", [ ("SHOPIFY_CLIENT_ID", "id"); ("SHOPIFY_SHOP", "my-store") ]);
      ("no client ID", [ ("SHOPIFY_CLIENT_SECRET", "s"); ("SHOPIFY_SHOP", "my-store") ]);
      ("no shop", [ ("SHOPIFY_CLIENT_ID", "id"); ("SHOPIFY_CLIENT_SECRET", "s") ]);
      ("not a shop", [ ("SHOPIFY_CLIENT_ID", "id"); ("SHOPIFY_CLIENT_SECRET", "s"); ("SHOPIFY_SHOP", "https://x/") ]);
      ("a blank secret", [ ("SHOPIFY_CLIENT_ID", "id"); ("SHOPIFY_CLIENT_SECRET", " "); ("SHOPIFY_SHOP", "my-store") ]);
    ];
  print_endline "base_url_from_env";
  List.iter
    (fun (name, l) ->
      Printf.printf "  %-26s %s\n" name
        (match Shopify_api.base_url_from_env ~getenv:(env l) () with u -> u | exception Failure m -> "Failure: " ^ m))
    [
      ("a shop", [ ("SHOPIFY_SHOP", "my-store") ]);
      ("a test server", [ ("SHOPIFY_SHOP", "my-store"); ("SHOPIFY_BASE_URL", "http://127.0.0.1:8791/admin/api/2026-10") ]);
      ("nothing", []);
      ("a blank shop", [ ("SHOPIFY_SHOP", "  ") ]);
      ("not a shop", [ ("SHOPIFY_SHOP", "https://my-store.myshopify.com/") ]);
    ]
