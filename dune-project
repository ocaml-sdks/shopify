(lang dune 3.18)
(name shopify-api)
(generate_opam_files true)
(license ISC)
(authors "Jérôme Vouillon")
(maintainers "Jérôme Vouillon <jerome.vouillon@gmail.com>")
(source (github ocaml-sdks/shopify))
(documentation https://ocaml-sdks.github.io/shopify/)
(maintenance_intent "(latest)")

(package
 (name shopify-api)
 (synopsis "Typed queries to Shopify's Admin API, generated from its GraphQL schema")
 (description "Shopify's Admin API is a GraphQL API. shopify-api.graphql has a module per type of the part of its schema that most apps use (the shop, products and collections, orders and fulfillments, customers, inventory, metafields, webhook subscriptions, bulk operations), to build typed queries with graphql-select. shopify-api.storefront has the whole schema of the Storefront API, for a shop's buyers. shopify-api has the APIs' settings: the URL of a shop, its access tokens, and retry rules that wait as long as the query cost needs. Run the queries with shopify-api-lwt, shopify-api-eio or shopify-api-async.")
 (tags (shopify graphql))
 (depends (ocaml (>= 4.14)) dune (openapi-runtime (>= 0.1.0)) (graphql-select (>= 0.1.0)) (graphql-select-openapi (>= 0.1.0)) (openapi-oauth2 (>= 0.1.0)) (jsont (>= 0.4.0)) (bytesrw (>= 0.1.0)) (ptime (>= 1.2.0))))

(package
 (name shopify-api-lwt)
 (synopsis "Run queries to Shopify's Admin API with Lwt, natively and in JavaScript")
 (description "openapi-lwt with the Admin API's shop URL, access token and retry rules, typed queries and mutations, and bulk queries, and the Storefront API's. openapi-lwt is a dune virtual library: link one of openapi-lwt-curl, openapi-lwt-cohttp (native) or openapi-lwt-js (js_of_ocaml / wasm_of_ocaml).")
 (tags (shopify lwt))
 (depends (ocaml (>= 4.14)) dune (shopify-api (= :version)) (openapi-runtime (>= 0.1.0)) (openapi-lwt (>= 0.1.0)) (openapi-oauth2 (>= 0.1.0)) (graphql-select (>= 0.1.0)) (graphql-select-openapi (>= 0.1.0)) (lwt (>= 5.7.0))))

(package
 (name shopify-api-eio)
 (synopsis "Run queries to Shopify's Admin API with Eio")
 (description "openapi-eio (cohttp-eio, with TLS from tls-eio) with the Admin API's shop URL, access token and retry rules, typed queries and mutations, and bulk queries, and the Storefront API's.")
 (tags (shopify eio))
 (depends (ocaml (>= 5.1)) dune (shopify-api (= :version)) (openapi-runtime (>= 0.1.0)) (openapi-eio (>= 0.1.0)) (openapi-oauth2 (>= 0.1.0)) (graphql-select (>= 0.1.0)) (graphql-select-openapi (>= 0.1.0)) (eio (>= 1.0))))

(package
 (name shopify-api-async)
 (synopsis "Run queries to Shopify's Admin API with Async")
 (description "openapi-async with the Admin API's shop URL, access token and retry rules, typed queries and mutations, and bulk queries, and the Storefront API's. A program links openapi-async's backend too: openapi-async-curl, with libcurl.")
 (tags (shopify async))
 (depends (ocaml (>= 5.1)) dune (shopify-api (= :version)) (openapi-runtime (>= 0.1.0)) (openapi-async (>= 0.1.0)) (openapi-oauth2 (>= 0.1.0)) (graphql-select (>= 0.1.0)) (graphql-select-openapi (>= 0.1.0)) (async_kernel (>= v0.16))))
