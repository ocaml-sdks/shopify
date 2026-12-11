module R = Openapi_runner

let () =
  print_endline "base_url";
  List.iter
    (fun shop ->
      Printf.printf "  %-28s %s\n" (Printf.sprintf "%S" shop)
        (match Shopify_api.base_url shop with
        | u -> u
        | exception Invalid_argument m -> "Invalid_argument: " ^ m))
    [
      "my-store";
      "my-store.myshopify.com";
      " my-store ";
      "My Store";
      "";
      "https://my-store.myshopify.com";
      "my-store.myshopify.com/";
      ".myshopify.com";
    ];
  Printf.printf "  with a version            %s\n"
    (Shopify_api.base_url ~version:"2027-01" "my-store");
  print_endline "token_endpoint";
  List.iter
    (fun shop ->
      Printf.printf "  %-25s %s\n" (Printf.sprintf "%S" shop)
        (match Shopify_api.token_endpoint shop with
        | u -> u
        | exception Invalid_argument m -> "Invalid_argument: " ^ m))
    [ "my-store"; "shop.example.com"; "my store" ];
  let t =
    {
      Openapi_oauth2.access_token = "TOKEN";
      token_type = "bearer";
      expires_at = None;
      refresh_token = None;
      refresh_token_expires_at = None;
      scope = None;
      id_token = None;
    }
  in
  List.iter
    (fun (k, v) -> Printf.printf "  headers: %s: %s\n" k v)
    (Shopify_api.token_headers t)

let cost requested available =
  Printf.sprintf
    {|"extensions":{"cost":{"requestedQueryCost":%g,"actualQueryCost":null,"throttleStatus":{"maximumAvailable":2000.0,"currentlyAvailable":%g,"restoreRate":100.0}}}|}
    requested available

let throttled requested available =
  Printf.sprintf
    {|{"errors":[{"message":"Throttled","extensions":{"code":"THROTTLED"}}],%s}|}
    (cost requested available)

let too_costly =
  Printf.sprintf
    {|{"errors":[{"message":"Query cost is 2003, which exceeds the single query max cost limit (1000).","extensions":{"code":"MAX_COST_EXCEEDED","cost":2003,"maxCost":1000}}],%s}|}
    (cost 2003. 2000.)

let verdict = function
  | R.Retry.Fail -> "Fail"
  | Retry { delay; safe } ->
      Printf.sprintf "Retry (delay %s, safe %b)"
        (match delay with
        | Some d -> Printf.sprintf "%.2f s" d
        | None -> "none")
        safe
  | Rate_limit { delay; minimum; _ } ->
      let opt = function
        | Some d -> Printf.sprintf "%.2f s" d
        | None -> "none"
      in
      Printf.sprintf "Rate_limit (delay %s, minimum %s)" (opt delay)
        (opt minimum)

let () =
  print_endline "cost";
  List.iter
    (fun (name, body) ->
      Printf.printf "  %-26s %s\n" name
        (match Shopify_api.Cost.of_body body with
        | None -> "none"
        | Some c ->
            Printf.sprintf
              "requested %g, available %g of %g, %g a second; wait %s"
              c.requested c.available c.maximum c.restore_rate
              (match Shopify_api.Cost.wait c with
              | Some w -> Printf.sprintf "%.2f s" w
              | None -> "none")))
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
    (fun (name, status, body) ->
      Printf.printf "  %-26s %s\n" name
        (verdict (rules.classify ~now:0. ~status ~headers:[] body)))
    [
      ("throttled", 200, throttled 50. 10.);
      ( "throttled, no cost",
        200,
        {|{"errors":[{"message":"Throttled","extensions":{"code":"THROTTLED"}}]}|}
      );
      ("max cost exceeded", 200, too_costly);
      ( "an error",
        200,
        {|{"errors":[{"message":"Field 'nope' doesn't exist on type 'Shop'"}]}|}
      );
      ("429", 429, {|{"errors":"Exceeded 2 calls per second for api client."}|});
      ("503", 503, "");
    ];
  (* The Storefront API's: THROTTLED, MAX_COMPLEXITY_EXCEEDED and the 423
     with the bodies of Shopify's documentation; those of the 430 and the
     402 are made up. *)
  print_endline "classify, the Storefront API";
  let rules = Shopify_api.Storefront.Api.retry_rules in
  List.iter
    (fun (name, status, body) ->
      Printf.printf "  %-26s %s\n" name
        (verdict (rules.classify ~now:0. ~status ~headers:[] body)))
    [
      ( "throttled",
        200,
        {|{"errors":[{"message":"Throttled","extensions":{"code":"THROTTLED"}}]}|}
      );
      ( "complexity exceeded",
        200,
        {|{"errors":[{"message":"Complexity exceeded","extensions":{"code":"MAX_COMPLEXITY_EXCEEDED","cost":1250,"maxCost":1000}}]}|}
      );
      ("430", 430, {|{"errors":"Security Rejection"}|});
      ("423", 423, {|{"errors":"This shop is unavailable"}|});
      ("402", 402, {|{"errors":"Unavailable Shop"}|});
    ];
  print_endline "webhooks";
  (* The signature that Python's hmac module computes for this body, with
     the key "hush". *)
  let body = {|{"id":820982911946154508,"email":"jon@example.com"}|} in
  let expected = "D0UMXmhjwBRi4y66TmhJrDlhQABD7zI2fm3p6/QLMo8=" in
  let verify name ~secret ~hmac body =
    Printf.printf "  %-26s %b\n" name
      (Shopify_api.Webhook.verify ~secret ~hmac body)
  in
  Printf.printf "  %-26s %b\n" "signature"
    (String.equal (Shopify_api.Webhook.signature ~secret:"hush" body) expected);
  verify "the right signature" ~secret:"hush" ~hmac:expected body;
  verify "with spaces around it" ~secret:"hush"
    ~hmac:(" " ^ expected ^ " ")
    body;
  verify "another secret" ~secret:"hushh" ~hmac:expected body;
  verify "another body" ~secret:"hush" ~hmac:expected (body ^ " ");
  verify "in hexadecimal" ~secret:"hush"
    ~hmac:
      (Openapi_runtime.Sha256.to_hex
         (Openapi_runtime.Sha256.hmac ~key:"hush" body))
    body;
  verify "empty" ~secret:"hush" ~hmac:"" body;
  print_endline "app_from_env";
  let env l v = List.assoc_opt v l in
  let show l =
    match Shopify_api.app_from_env ~getenv:(env l) () with
    | None -> "none"
    | Some (app, config) ->
        Printf.sprintf "%s, secret %s, base URL %s, credentials %s"
          (Openapi_oauth2.client_id app)
          (Option.value (Openapi_oauth2.client_secret app) ~default:"-")
          (Option.value config.base_url ~default:"-")
          (match config.auth with
          | Openapi_runner.Headers [] -> "none"
          | _ -> "some?!")
    | exception Failure m -> "Failure: " ^ m
  in
  List.iter
    (fun (name, l) -> Printf.printf "  %-26s %s\n" name (show l))
    [
      ("nothing", []);
      ("a token only", [ ("SHOPIFY_ACCESS_TOKEN", "t") ]);
      ( "an app",
        [
          ("SHOPIFY_CLIENT_ID", "id");
          ("SHOPIFY_CLIENT_SECRET", "s");
          ("SHOPIFY_SHOP", "my-store");
        ] );
      ( "an app, a test server",
        [
          ("SHOPIFY_CLIENT_ID", "id");
          ("SHOPIFY_CLIENT_SECRET", "s");
          ("SHOPIFY_BASE_URL", "http://127.0.0.1:8791/admin/api/2026-10");
        ] );
      ( "no secret",
        [ ("SHOPIFY_CLIENT_ID", "id"); ("SHOPIFY_SHOP", "my-store") ] );
      ( "no client ID",
        [ ("SHOPIFY_CLIENT_SECRET", "s"); ("SHOPIFY_SHOP", "my-store") ] );
      ( "no shop",
        [ ("SHOPIFY_CLIENT_ID", "id"); ("SHOPIFY_CLIENT_SECRET", "s") ] );
      ( "not a shop",
        [
          ("SHOPIFY_CLIENT_ID", "id");
          ("SHOPIFY_CLIENT_SECRET", "s");
          ("SHOPIFY_SHOP", "https://x/");
        ] );
      ( "a blank secret",
        [
          ("SHOPIFY_CLIENT_ID", "id");
          ("SHOPIFY_CLIENT_SECRET", " ");
          ("SHOPIFY_SHOP", "my-store");
        ] );
    ];
  print_endline "base_url_from_env";
  List.iter
    (fun (name, l) ->
      Printf.printf "  %-26s %s\n" name
        (match Shopify_api.base_url_from_env ~getenv:(env l) () with
        | u -> u
        | exception Failure m -> "Failure: " ^ m))
    [
      ("a shop", [ ("SHOPIFY_SHOP", "my-store") ]);
      ( "a test server",
        [
          ("SHOPIFY_SHOP", "my-store");
          ("SHOPIFY_BASE_URL", "http://127.0.0.1:8791/admin/api/2026-10");
        ] );
      ("nothing", []);
      ("a blank shop", [ ("SHOPIFY_SHOP", "  ") ]);
      ("not a shop", [ ("SHOPIFY_SHOP", "https://my-store.myshopify.com/") ]);
    ]

(* The settings of the runners' Client.from_env: the shop's base URL, or
   the same failures, at once. *)
let () =
  print_endline "Api.config_from_env";
  let env l v = List.assoc_opt v l in
  List.iter
    (fun (name, l) ->
      Printf.printf "  %-26s %s\n" name
        (match Shopify_api.Api.config_from_env ~getenv:(env l) () with
        | c -> Option.value c.base_url ~default:"no base URL"
        | exception Failure m -> "Failure: " ^ m))
    [
      ("a shop", [ ("SHOPIFY_SHOP", "my-store"); ("SHOPIFY_ACCESS_TOKEN", "t") ]);
      ( "a test server",
        [
          ("SHOPIFY_BASE_URL", "http://127.0.0.1:8791/admin/api/2026-10");
          ("SHOPIFY_ACCESS_TOKEN", "t");
        ] );
      ("no shop", [ ("SHOPIFY_ACCESS_TOKEN", "t") ]);
    ]

(* The Storefront API's settings: the shop's base URL, and the token,
   private first, or none; never the Admin API's. *)
let () =
  print_endline "Storefront";
  Printf.printf "  %-26s %s\n" "base_url"
    (Shopify_api.Storefront.base_url "my-store");
  Printf.printf "  %-26s %s\n" "base_url, a host"
    (Shopify_api.Storefront.base_url ~version:"2027-01" "shop.example.com");
  Printf.printf "  %-26s %s\n" "base_url, a URL"
    (match Shopify_api.Storefront.base_url "https://my-store.myshopify.com" with
    | s -> s
    | exception Invalid_argument m -> "Invalid_argument: " ^ m);
  let env l v = List.assoc_opt v l in
  let auth = function
    | Openapi_runner.Headers [] -> "no token"
    | Openapi_runner.Headers l ->
        String.concat ", " (List.map (fun (n, v) -> n ^ ": " ^ v) l)
    | Openapi_runner.Token _ -> "a bearer token?!"
  in
  List.iter
    (fun (name, l) ->
      Printf.printf "  %-26s %s\n" name
        (match
           Shopify_api.Storefront.Api.config_from_env ~getenv:(env l) ()
         with
        | c ->
            Printf.sprintf "%s, %s"
              (Option.value c.base_url ~default:"no base URL")
              (auth c.auth)
        | exception Failure m -> "Failure: " ^ m))
    [
      ( "tokenless",
        [ ("SHOPIFY_SHOP", "my-store"); ("SHOPIFY_ACCESS_TOKEN", "admin") ] );
      ( "a public token",
        [ ("SHOPIFY_SHOP", "my-store"); ("SHOPIFY_STOREFRONT_TOKEN", "pub") ] );
      ( "both tokens",
        [
          ("SHOPIFY_SHOP", "my-store");
          ("SHOPIFY_STOREFRONT_TOKEN", "pub");
          ("SHOPIFY_STOREFRONT_PRIVATE_TOKEN", "priv");
        ] );
      ( "a test server",
        [ ("SHOPIFY_STOREFRONT_BASE_URL", "http://127.0.0.1:8791/api/2026-10") ]
      );
      ( "the Admin API's test server",
        [ ("SHOPIFY_BASE_URL", "http://127.0.0.1:8791/admin/api/2026-10") ] );
      ("no shop", [ ("SHOPIFY_STOREFRONT_TOKEN", "pub") ]);
    ]

(* Deliveries: the headers, in any case, the signature with the secret or
   the one before it, the payload's GraphQL id, and the compliance
   webhooks' payloads. *)
let () =
  print_endline "receive";
  let module W = Shopify_api.Webhook in
  let body =
    {|{"id":788032119674292922,"title":"Hat","admin_graphql_api_id":"gid://shopify/Product/788032119674292922"}|}
  in
  let headers ?(drop = "") ?(secret = "hush") body =
    List.filter
      (fun (n, _) -> not (String.equal (String.lowercase_ascii n) drop))
      [
        ("x-shopify-topic", "products/create");
        ("X-Shopify-Hmac-SHA256", W.signature ~secret body);
        ("X-Shopify-Shop-Domain", "my-store.myshopify.com");
        ("X-Shopify-Webhook-Id", "b54557e4-bdd9-4b37-8a5f-bf7d70bcd043");
        ("X-Shopify-Event-Id", "98880550-7158-44d4-b7cd-2c97c8a091b5");
        ("X-Shopify-API-Version", "2026-10");
        ("X-Shopify-Triggered-At", "2025-07-10T16:15:47.000000Z");
      ]
  in
  let show = function
    | Ok (d : W.delivery) ->
        Printf.sprintf
          "%s from %s, id %s, event %s, version %s, at %s, %d bytes" d.topic
          d.shop_domain d.webhook_id
          (Option.value d.event_id ~default:"-")
          (Option.value d.api_version ~default:"-")
          (match d.triggered_at with
          | Some t -> Ptime.to_rfc3339 t
          | None -> "-")
          (String.length d.body)
    | Error e -> Format.asprintf "%a" W.pp_error e
  in
  List.iter
    (fun (name, r) -> Printf.printf "  %-26s %s\n" name (show r))
    [
      ("a delivery", W.receive ~secret:"hush" ~headers:(headers body) body);
      ("another secret", W.receive ~secret:"other" ~headers:(headers body) body);
      ( "the previous secret",
        W.receive ~previous_secret:"hush" ~secret:"new" ~headers:(headers body)
          body );
      ( "another body",
        W.receive ~secret:"hush" ~headers:(headers body) (body ^ " ") );
      ( "no signature",
        W.receive ~secret:"hush"
          ~headers:(headers ~drop:"x-shopify-hmac-sha256" body)
          body );
      ( "no topic",
        W.receive ~secret:"hush"
          ~headers:(headers ~drop:"x-shopify-topic" body)
          body );
      ( "no webhook id",
        W.receive ~secret:"hush"
          ~headers:(headers ~drop:"x-shopify-webhook-id" body)
          body );
    ];
  let delivery topic body =
    match
      W.receive ~secret:"hush"
        ~headers:(("X-Shopify-Topic", topic) :: List.tl (headers body))
        body
    with
    | Ok d -> d
    | Error _ -> assert false
  in
  let gid body =
    Option.map Graphql_select.Id.to_string
      (W.graphql_id (delivery "products/create" body))
  in
  Printf.printf "  %-26s %s\n" "graphql_id"
    (Option.value (gid body) ~default:"none");
  Printf.printf "  %-26s %s\n" "graphql_id, none"
    (Option.value (gid {|{"id":1}|}) ~default:"none");
  Printf.printf "  %-26s %s\n" "graphql_id, not JSON"
    (Option.value (gid "<html>") ~default:"none");
  let module C = W.Compliance in
  let customer (c : C.customer) =
    Printf.sprintf "customer %s %s %s"
      (match c.id with Some i -> Int64.to_string i | None -> "-")
      (Option.value c.email ~default:"-")
      (Option.value c.phone ~default:"-")
  in
  let ids l = "[" ^ String.concat "; " (List.map Int64.to_string l) ^ "]" in
  let compliance = function
    | None -> "not a compliance webhook"
    | Some (Error _) -> "not decoded"
    | Some
        (Ok
           (C.Customers_data_request
              {
                shop_id;
                shop_domain;
                customer = c;
                orders_requested;
                data_request_id;
              })) ->
        Printf.sprintf "data request %s of %Ld %s: %s, orders %s"
          (match data_request_id with
          | Some i -> Int64.to_string i
          | None -> "-")
          shop_id shop_domain (customer c) (ids orders_requested)
    | Some
        (Ok
           (C.Customers_redact
              { shop_id; shop_domain; customer = c; orders_to_redact })) ->
        Printf.sprintf "redact for %Ld %s: %s, orders %s" shop_id shop_domain
          (customer c) (ids orders_to_redact)
    | Some (Ok (C.Shop_redact { shop_id; shop_domain })) ->
        Printf.sprintf "redact shop %Ld %s" shop_id shop_domain
  in
  (* The payloads of Shopify's documentation. *)
  List.iter
    (fun (name, topic, body) ->
      Printf.printf "  %-26s %s\n" name
        (compliance (C.of_delivery (delivery topic body))))
    [
      ( "customers/data_request",
        "customers/data_request",
        {|{"shop_id":954889,"shop_domain":"{shop}.myshopify.com","orders_requested":[299938,280263,220458],"customer":{"id":191167,"email":"john@example.com","phone":"555-625-1199","admin_graphql_api_id":"gid://shopify/Customer/191167"},"data_request":{"id":9999}}|}
      );
      ( "customers/redact",
        "customers/redact",
        {|{"shop_id":954889,"shop_domain":"{shop}.myshopify.com","customer":{"id":191167,"email":"john@example.com","phone":"555-625-1199"},"orders_to_redact":[299938,280263,220458]}|}
      );
      ( "an email only",
        "customers/redact",
        {|{"shop_id":954889,"shop_domain":"s.myshopify.com","customer":{"email":"john@example.com","phone":null}}|}
      );
      ( "shop/redact",
        "shop/redact",
        {|{"shop_id":954889,"shop_domain":"{shop}.myshopify.com"}|} );
      ("no shop_id", "shop/redact", {|{"shop_domain":"{shop}.myshopify.com"}|});
      ("products/create", "products/create", body);
    ];
  (* The payloads of other topics: the members that the codecs read, with
     the values of Shopify's samples for 2026-10, and a few others. Their
     IDs are beyond 2^53. *)
  let module E = W.Event in
  let o f x = match x with Some x -> f x | None -> "-" in
  let s = o Fun.id
  and i64 = o Int64.to_string
  and int = o string_of_int
  and b = o string_of_bool in
  let time = o (fun t -> Ptime.to_rfc3339 ~tz_offset_s:0 t) in
  let id g = o Graphql_select.Id.to_string g in
  let tags l = "[" ^ String.concat "; " l ^ "]" in
  let customer (c : W.Customer.t) =
    Printf.sprintf "customer %Ld %s %s %s %s phone %s %s verified %s tags %s %s"
      c.id (id c.graphql_id) (s c.email) (s c.first_name) (s c.last_name)
      (s c.phone) (s c.state) (b c.verified_email) (tags c.tags)
      (time c.created_at)
  in
  let o_customer c =
    match c with Some c -> customer c | None -> "no customer"
  in
  let event = function
    | None -> "not one of these topics"
    | Some (Error _) -> "not decoded"
    | Some (Ok (E.Order o)) ->
        Printf.sprintf
          "order %Ld %s %s number %s %s %s %s total %s subtotal %s tax %s \
           %s/%s test %s tags %s; %s; %s"
          o.id (id o.graphql_id) (s o.name) (int o.order_number) (s o.email)
          (time o.created_at) (s o.currency) (s o.total_price)
          (s o.subtotal_price) (s o.total_tax) (s o.financial_status)
          (s o.fulfillment_status) (b o.test) (tags o.tags)
          (o_customer o.customer)
          (String.concat "; "
             (List.map
                (fun (l : W.Order.line_item) ->
                  Printf.sprintf
                    "item %Ld %s product %s variant %s %s %s sku %s %s x %s"
                    l.id (id l.graphql_id) (i64 l.product_id) (i64 l.variant_id)
                    (s l.title) (s l.variant_title) (s l.sku) (int l.quantity)
                    (s l.price))
                o.line_items))
    | Some (Ok (E.Product p)) ->
        Printf.sprintf
          "product %Ld %s %s %s %s %s %s tags %s created %s published %s; %s"
          p.id (id p.graphql_id) (s p.title) (s p.handle) (s p.status)
          (s p.vendor) (s p.product_type) (tags p.tags) (time p.created_at)
          (time p.published_at)
          (String.concat "; "
             (List.map
                (fun (v : W.Product.variant) ->
                  Printf.sprintf "variant %Ld %s of %s %s %s sku %s stock %s"
                    v.id (id v.graphql_id) (i64 v.product_id) (s v.title)
                    (s v.price) (s v.sku) (int v.inventory_quantity))
                p.variants))
    | Some (Ok (E.Customer c)) -> customer c
    | Some (Ok (E.Deleted n)) -> Printf.sprintf "deleted %Ld" n
    | Some (Ok (E.App_uninstalled sh)) ->
        Printf.sprintf "uninstalled by %Ld %s %s domain %s %s plan %s %s" sh.id
          (s sh.name) (s sh.email) (s sh.domain) (s sh.myshopify_domain)
          (s sh.plan_name) (s sh.currency)
  in
  let order =
    {|{"id":820982911946154508,"admin_graphql_api_id":"gid://shopify/Order/820982911946154508","name":"#9999","order_number":1234,"email":"jon@example.com","created_at":"2021-12-31T19:00:00-05:00","updated_at":"2021-12-31T19:00:00-05:00","processed_at":"2021-12-31T19:00:00-05:00","cancelled_at":"2021-12-31T19:00:00-05:00","currency":"USD","total_price":"404.95","subtotal_price":"404.95","total_tax":"0.00","financial_status":"voided","fulfillment_status":null,"test":true,"tags":"tag1, tag2","note":null,"discount_codes":[],"customer":{"id":115310627314723954,"admin_graphql_api_id":"gid://shopify/Customer/115310627314723954","email":"john@example.com","first_name":"John","last_name":"Smith","default_address":{"city":"Ottawa"}},"line_items":[{"id":487817672276298554,"admin_graphql_api_id":"gid://shopify/LineItem/487817672276298554","product_id":788032119674292922,"variant_id":null,"title":"Aviator sunglasses","variant_title":null,"sku":"SKU2006-001","quantity":1,"price":"89.99","price_set":{"shop_money":{"amount":"89.99"}}}],"fulfillments":[],"payment_terms":null}|}
  in
  let product =
    {|{"id":788032119674292922,"admin_graphql_api_id":"gid://shopify/Product/788032119674292922","title":"Example T-Shirt","body_html":null,"handle":"example-t-shirt","status":"active","vendor":"Acme","product_type":"Shirts","created_at":null,"updated_at":"2021-12-31T19:00:00-05:00","published_at":"2021-12-31T19:00:00-05:00","tags":"example, mens, t-shirt","variants":[{"id":642667041472713922,"admin_graphql_api_id":"gid://shopify/ProductVariant/642667041472713922","product_id":788032119674292922,"title":"Small","price":"19.99","sku":null,"inventory_quantity":75},{"id":757650484644203962,"product_id":788032119674292922,"title":"Medium","price":"19.99","inventory_quantity":50}],"options":[],"images":[],"image":null,"media":[]}|}
  in
  let customer_body =
    {|{"id":706405506930370084,"admin_graphql_api_id":"gid://shopify/Customer/706405506930370084","email":"bob@biller.com","first_name":"Bob","last_name":"Biller","phone":null,"created_at":"2021-12-31T19:00:00-05:00","updated_at":"2021-12-31T19:00:00-05:00","state":"disabled","verified_email":true,"note":"This customer loves ice cream","addresses":[],"tax_exemptions":[]}|}
  in
  List.iter
    (fun (name, topic, body) ->
      Printf.printf "  %-26s %s\n" name
        (event (E.of_delivery (delivery topic body))))
    [
      ("orders/create", "orders/create", order);
      ("orders/paid", "orders/paid", order);
      ( "an order, few fields",
        "orders/updated",
        {|{"id":450789469,"total_price":"10.00","line_items":null}|} );
      ("an order, no id", "orders/create", {|{"name":"#1001"}|});
      ( "a time that is not one",
        "orders/create",
        {|{"id":1,"created_at":"yesterday"}|} );
      ("products/update", "products/update", product);
      ("customers/create", "customers/create", customer_body);
      ("orders/delete", "orders/delete", {|{"id":820982911946154508}|});
      ( "customers/delete",
        "customers/delete",
        {|{"id":706405506930370084,"tax_exemptions":[],"admin_graphql_api_id":"gid://shopify/Customer/706405506930370084"}|}
      );
      ( "app/uninstalled",
        "app/uninstalled",
        {|{"id":548380009,"name":"Super Toys","email":"super@supertoys.com","domain":null,"myshopify_domain":null,"plan_name":"enterprise","currency":"USD","enabled_presentment_currencies":["USD"]}|}
      );
      ("customers/data_request", "customers/data_request", {|{"shop_id":1}|});
    ];
  (* Integers from 2^53 on, anywhere but in strings, reach the codec as
     strings; the others are left alone. *)
  let ints =
    Jsont.Object.map Fun.id
    |> Jsont.Object.mem "a" Jsont.json
    |> Jsont.Object.skip_unknown |> Jsont.Object.finish
  in
  List.iter
    (fun body ->
      Printf.printf "  %-26s %s\n" body
        (match W.payload ints (delivery "x/y" body) with
        | Ok j -> Format.asprintf "%a" Jsont.pp_json j
        | Error _ -> "not decoded"))
    [
      {|{"a":[9007199254740991,9007199254740992,-9007199254740991,-9007199254740992,12345678901234567890]}|};
      {|{"a":[1.5e300,-0.25,10000000000000000.5,0]}|};
      {|{"a":"9007199254740993 \" 9007199254740993"}|};
    ];
  let int64s =
    Jsont.Object.map Fun.id
    |> Jsont.Object.mem "a" (Jsont.list Jsont.int64)
    |> Jsont.Object.finish
  in
  let body =
    {|{"a":[9007199254740991,9007199254740992,-9007199254740991,-9007199254740992]}|}
  in
  Printf.printf "  %-26s %s\n" "int64, around 2^53"
    (match W.payload int64s (delivery "x/y" body) with
    | Ok l -> String.concat " " (List.map Int64.to_string l)
    | Error _ -> "not decoded");
  let big =
    {|{"shop_id":820982911946154508,"shop_domain":"s.myshopify.com"}|}
  in
  Printf.printf "  %-26s %s\n" "shop/redact, a big id"
    (compliance (C.of_delivery (delivery "shop/redact" big)))

(* Bulk mutations: the file of variables, and the target that
   stagedUploadsCreate gives. *)
let () =
  print_endline "bulk mutations";
  let module B = Shopify_api.Bulk in
  let v title =
    Jsont.Json.object'
      [
        Jsont.Json.mem
          (Jsont.Json.name "product")
          (Jsont.Json.object'
             [
               Jsont.Json.mem (Jsont.Json.name "title")
                 (Jsont.Json.string title);
             ]);
      ]
  in
  Printf.printf "  %-26s %S\n" "jsonl"
    (B.jsonl Jsont.json [ v "Hat"; v "Line\nbreak" ]);
  let target params =
    Ok (Some (Some [ (Some "https://storage.example/", params) ], []))
  in
  let show = function
    | Ok (t : B.target) ->
        Printf.sprintf "%s, %d parameters, path %s" t.url
          (List.length t.parameters) (B.staged_upload_path t)
    | Error f -> Format.asprintf "%a" B.pp_failure f
  in
  List.iter
    (fun (name, r) -> Printf.printf "  %-26s %s\n" name (show (B.staged r)))
    [
      ( "a target",
        target [ ("key", "tmp/1/bulk/x/bulk_op_vars"); ("policy", "p") ] );
      ("no key", target [ ("policy", "p") ]);
      ("no target", Ok (Some (Some [], [])));
      ("refused", Ok (Some (None, [ (Some [ "input" ], "Invalid resource") ])));
    ]
