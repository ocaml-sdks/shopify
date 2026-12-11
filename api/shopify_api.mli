(** Shopify's Admin API: its settings for openapi-gen's runners, and what
    the runners of [shopify-api-lwt], [shopify-api-eio] and
    [shopify-api-async] share.

    The Admin API is a GraphQL API. Queries are built with graphql-select
    and the modules of [shopify-api.graphql] ([Shopify_graphql]), and sent
    to a shop's endpoint by a runner, such as
    [Shopify_lwt.Graphql.query]. *)

val version : string
(** The version of the API that these bindings were generated from, such
    as ["2026-10"]. Requests name it in their URL. Shopify publishes a
    version each quarter and supports each for a year at least; a request
    that names a version that is no longer supported gets the oldest one
    that is. *)

val base_url : ?version:string -> string -> string
(** [base_url shop] is the base URL of the Admin API of [shop], such as
    [https://my-store.myshopify.com/admin/api/2026-10] for ["my-store"] or
    ["my-store.myshopify.com"]. [version] is {!val-version} by default.

    Raises [Invalid_argument] if [shop] is neither a shop's name nor a
    host, made of lowercase letters, digits, hyphens and, for a host,
    dots: not a URL. *)

(** {1 Apps' tokens}

    An app made in Shopify's Dev Dashboard and installed on a shop gets its
    access tokens from its client ID and secret, with OAuth's client
    credentials grant. Each token lasts a day. The runners'
    [app_credentials] asks for one when a request first needs it, and for
    a new one before it expires. *)

val token_endpoint : string -> string
(** [token_endpoint shop] is the URL where the apps of [shop] get their
    tokens, such as
    [https://my-store.myshopify.com/admin/oauth/access_token]. Raises
    [Invalid_argument] as {!base_url} does. *)

val app :
  client_id:string -> client_secret:string -> string -> Openapi_oauth2.client
(** [app ~client_id ~client_secret shop] is the app [client_id], with its
    secret, for [shop]'s token endpoint: what the runners'
    [app_credentials] take. Raises [Invalid_argument] as {!base_url} does. *)

val token_headers : Openapi_oauth2.token -> (string * string) list
(** [token_headers t] sends the token [t] as Shopify wants it:
    [[("X-Shopify-Access-Token", t.access_token)]]. *)

(** {1 Requests} *)

val path : string
(** The path of the GraphQL endpoint, relative to the base URL:
    ["/graphql.json"]. *)

module Api : Openapi_runner.API
(** The API's settings, for the runners: [Openapi_lwt.Make (Shopify_api.Api)].

    From the environment:
    - [SHOPIFY_SHOP], the shop, such as [my-store], gives the base URL
      ({!val-base_url}); a value that is not a shop gives none.
      [SHOPIFY_BASE_URL] replaces it, for a test server. Both are read
      once, when the program starts.
    - [SHOPIFY_ACCESS_TOKEN], the access token of an app installed in the
      shop, sent in the header [X-Shopify-Access-Token].
    - [SHOPIFY_LOG=debug] logs every request on stderr.

    Its retry rules wait out the query cost's limit ({!classify}). The
    runners' [Client.from_env] takes the shop's base URL as
    {!base_url_from_env} does, from its [getenv] too, and fails at once
    without one, with a message that names [SHOPIFY_SHOP]. *)

val base_url_from_env : ?getenv:(string -> string option) -> unit -> string
(** [base_url_from_env ()] is the base URL that the runners' [from_env]
    takes: [SHOPIFY_BASE_URL], for a test server, or else that of the shop
    in [SHOPIFY_SHOP] ({!val-base_url}). [getenv] reads them, by default
    with [Sys.getenv_opt]. Raises [Failure], with a message that names
    [SHOPIFY_SHOP], when neither is set or when it is not a shop. *)

val app_from_env :
  ?getenv:(string -> string option) ->
  ?timeout:float ->
  ?retry:Openapi_runner.Retry.t ->
  ?log:(Openapi_runner.Log.event -> unit) ->
  ?user_agent:string ->
  unit ->
  (Openapi_oauth2.client * Openapi_runner.Config.t) option
(** [app_from_env ()] is the app whose client ID and secret are in
    [SHOPIFY_CLIENT_ID] and [SHOPIFY_CLIENT_SECRET], for the shop in
    [SHOPIFY_SHOP], with a client's settings for that shop, without
    credentials: what the runners' [from_env] puts together. It is [None]
    when neither variable is set. [SHOPIFY_BASE_URL] replaces the shop's
    base URL, for a test server, whose [/admin/oauth/access_token] then
    gives the tokens. The other settings come from the variables that
    {!Api} reads. [getenv] reads them, by default with [Sys.getenv_opt].

    Raises [Failure] if only one of the client ID and secret is set, or as
    {!base_url_from_env} does. *)

(** {1 The Storefront API}

    The Storefront API is the GraphQL API of a shop's storefront, for
    buyers: its products and collections, a cart and its checkout, and
    the customers' accounts. Its types are those of
    [shopify-api.storefront] ([Shopify_storefront]), and its endpoint is
    [/api/2026-10/graphql.json] in the shop, rather than the Admin API's
    [/admin/api/...]. The runners' [Storefront] modules send its queries.

    Its products, collections, search, pages and blogs, and the cart, need
    no token. Others, such as the product tags, metafields, menus and
    customers, need one of two kinds:
    - a public token, sent in [X-Shopify-Storefront-Access-Token], meant
      for a browser or a mobile app, where buyers can see it;
    - a private token, sent in [Shopify-Storefront-Private-Token], meant
      for a server. A server that queries on behalf of a buyer should give
      the buyer's IP address with each query ({!Storefront.query_op}),
      without which Shopify may throttle its queries and protect fewer of
      them from bots.

    The Headless channel of a shop's admin makes both kinds of tokens; the
    Admin API's [storefrontAccessTokenCreate] makes public ones. *)
module Storefront : sig
  val base_url : ?version:string -> string -> string
  (** [base_url shop] is the base URL of the Storefront API of [shop],
      such as [https://my-store.myshopify.com/api/2026-10] for
      ["my-store"]. Raises [Invalid_argument] as {!val-base_url} does. *)

  type token =
    | Public of string  (** A public access token. *)
    | Private of string  (** A private access token, for a server. *)

  val token_headers : token -> (string * string) list
  (** [token_headers t] is the header that sends [t]. *)

  val buyer_ip_header : string -> string * string
  (** [buyer_ip_header ip] is the header [Shopify-Storefront-Buyer-IP],
      which says that a query is made on behalf of the buyer whose IP
      address is [ip]. A client made with it, as
      [Storefront.Client.make ~headers:[ buyer_ip_header ip ] auth], sends
      it with every request, the next pages' too. *)

  val query_op :
    ?buyer_ip:string ->
    ?compact:bool ->
    ?operation_name:string ->
    'a Graphql_select.Query.t ->
    ('a, Graphql_select.Error.t) result Openapi_runtime.op
  (** [query_op ~buyer_ip q] is the operation of the query [q], sent to
      {!path} on behalf of the buyer whose IP address is [buyer_ip], in
      the header [Shopify-Storefront-Buyer-IP]: to run with the runners'
      [Storefront.Graphql.run]. The queries of the next pages, which
      [drain] makes, do not have it: a client made with
      {!buyer_ip_header} sends it with all of them. *)

  val mutation_op :
    ?buyer_ip:string ->
    ?compact:bool ->
    ?operation_name:string ->
    'a Graphql_select.Mutation.t ->
    ('a, Graphql_select.Error.t) result Openapi_runtime.op
  (** [mutation_op ~buyer_ip m] is as {!query_op}, for the mutation [m],
      such as [cartLinesAdd]. *)

  module Api : Openapi_runner.API
  (** The API's settings, for the runners: [Openapi_lwt.Make
      (Shopify_api.Storefront.Api)], which the runners' [Storefront]
      modules are.

      From the environment:
      - [SHOPIFY_SHOP], the shop, as for the Admin API, gives the base URL
        ({!base_url}). [SHOPIFY_STOREFRONT_BASE_URL] replaces it, for a test
        server.
      - [SHOPIFY_STOREFRONT_PRIVATE_TOKEN], a private token, or else
        [SHOPIFY_STOREFRONT_TOKEN], a public one. Without either, queries
        are sent without a token. The Admin API's token is never sent.
      - [SHOPIFY_STOREFRONT_LOG=debug] logs every request on stderr.

      Its retry rules are the Admin API's ({!classify}): a throttled query
      is sent again after a second, twice as long at each attempt, since
      the Storefront API reports no cost. The runners'
      [Storefront.Client.from_env] fails at once without a shop, with a
      message that names [SHOPIFY_SHOP]. *)

  val base_url_from_env : ?getenv:(string -> string option) -> unit -> string
  (** [base_url_from_env ()] is [SHOPIFY_STOREFRONT_BASE_URL], or else the
      base URL of the shop in [SHOPIFY_SHOP]. Raises [Failure] as
      {!Shopify_api.base_url_from_env} does. *)
end

(** {1 Webhooks}

    Shopify sends each event that an app subscribes to as a [POST] request
    with a JSON body. Its headers say which event it is
    ([X-Shopify-Topic]), for which shop ([X-Shopify-Shop-Domain]), with
    an ID for each delivery ([X-Shopify-Webhook-Id]) that a delivery sent
    again keeps, and sign the body ([X-Shopify-Hmac-Sha256]) with the
    app's client secret. A server checks the signature before it reads
    the body:

    {[
      let handle ~secret ~headers body =
        let header h = List.assoc_opt h headers in
        match (header "x-shopify-hmac-sha256", header "x-shopify-topic") with
        | Some hmac, Some topic when Shopify_api.Webhook.verify ~secret ~hmac body ->
            Printf.printf "%s: %d bytes\n" topic (String.length body)
        | _ -> prerr_endline "Not from Shopify"
    ]}

    After the app's secret is rotated, Shopify may sign with the old one
    for up to an hour: a server can accept either meanwhile. *)
module Webhook : sig
  val verify : secret:string -> hmac:string -> string -> bool
  (** [verify ~secret ~hmac body] is whether [hmac], the value of the
      [X-Shopify-Hmac-Sha256] header, is Shopify's signature of [body],
      the request's body as received, with the app's client [secret]: its
      HMAC-SHA256 in base64. The comparison takes the same time whatever
      the signature, so that it reveals nothing of the right one. *)

  val signature : secret:string -> string -> string
  (** [signature ~secret body] is the signature that Shopify sends with
      [body]: to test a server. *)

  type delivery = {
    topic : string;  (** [X-Shopify-Topic], such as ["products/update"]. *)
    shop_domain : string;
        (** [X-Shopify-Shop-Domain], the shop's [myshopify.com] domain. *)
    webhook_id : string;
        (** [X-Shopify-Webhook-Id], the same for each attempt to deliver it:
            the key to skip a delivery already handled. *)
    event_id : string option;
        (** [X-Shopify-Event-Id], the same for the deliveries of one change,
            to several subscriptions. *)
    api_version : string option;
        (** [X-Shopify-API-Version], the version of the payload. *)
    triggered_at : Ptime.t option;  (** [X-Shopify-Triggered-At]. *)
    name : string option;
        (** [X-Shopify-Name], the subscription's name, if it has one. *)
    body : string;  (** The payload, as received: JSON. *)
  }
  (** A webhook's delivery, signed. *)

  type error = [ `Missing_header of string | `Bad_signature ]

  val receive :
    ?previous_secret:string ->
    secret:string ->
    headers:(string * string) list ->
    string ->
    (delivery, error) result
  (** [receive ~secret ~headers body] is the delivery of a webhook, from
      the request's headers, in any case, and its body as received: an
      error if the signature is not that of the app's client [secret], or
      of [previous_secret], which Shopify may still use for an hour after
      the secret is rotated, or if a header that every delivery has is
      missing. Shopify expects a 2xx response within five seconds, or
      tries again, up to eight times over four hours, and a 401 for a
      signature that is not right. *)

  val pp_error : Format.formatter -> error -> unit

  val payload : 'a Jsont.t -> delivery -> ('a, string) result
  (** [payload codec d] decodes [d]'s body with [codec]. A payload
      follows the REST API's resource for its topic, not the GraphQL
      types: a product's has [title] and [body_html], and its variants
      their [inventory_quantity]. {!Order}, {!Product}, {!Customer} and
      {!Shop} decode the members of the most common ones.

      An integer of the body from 2{^53} on, which a float may not hold
      exactly, reaches [codec] as a string, which [Jsont.int64] decodes
      exactly: the IDs of Shopify's sample payloads are that large. A
      codec that reads such a member with [Jsont.number] fails. *)

  val graphql_id : delivery -> 'a Graphql_select.Id.t option
  (** [graphql_id d] is the GraphQL id of the payload's resource, its
      [admin_graphql_api_id], such as [gid://shopify/Product/42], if it
      has one: to read it with a typed query, as
      [Shopify_graphql.Query.product ~id]. Its type is the caller's to
      choose, from the topic. *)

  (** The payloads of the three webhooks that every public app must
      handle, for the privacy laws: a customer's data to send to the
      shop, or to delete, and a shop's data to delete, 48 hours after it
      uninstalled the app. Each must be acknowledged with a 2xx, and done
      within 30 days. *)
  module Compliance : sig
    type customer = {
      id : int64 option;
      email : string option;
      phone : string option;  (** Sometimes the email only is given. *)
    }

    type t =
      | Customers_data_request of {
          shop_id : int64;
          shop_domain : string;
          customer : customer;
          orders_requested : int64 list;
          data_request_id : int64 option;
        }
          (** [customers/data_request]: the customer's data, to send to the shop. *)
      | Customers_redact of {
          shop_id : int64;
          shop_domain : string;
          customer : customer;
          orders_to_redact : int64 list;
        }  (** [customers/redact]: the customer's data, to delete. *)
      | Shop_redact of { shop_id : int64; shop_domain : string }
          (** [shop/redact]: the shop's data, to delete. *)

    val of_delivery : delivery -> (t, string) result option
    (** [of_delivery d] is [d]'s payload, decoded, if its topic is one of
        the three: [None] otherwise. *)
  end

  (** {2 Orders, products and customers}

      The payloads of the most common topics, with the members that most
      servers need; [payload] with a codec of your own reads the others.
      Every member but the ID is an option: a payload may give [null],
      and leaves out the fields that a subscription does not name in its
      [includeFields]. Amounts of money are decimal strings, as Shopify
      writes them, such as ["404.95"], in the order's [currency]. Tags
      are a list, from the comma-separated string of the payload. *)

  module Customer : sig
    type t = {
      id : int64;
      graphql_id : Shopify_graphql.Customer.t Graphql_select.Id.t option;
          (** The [admin_graphql_api_id], to read the customer with a typed query. *)
      email : string option;
      first_name : string option;
      last_name : string option;
      phone : string option;
      state : string option;
          (** The state of the customer's account, such as ["enabled"]. *)
      verified_email : bool option;
      tags : string list;
      created_at : Ptime.t option;
      updated_at : Ptime.t option;
    }

    val jsont : t Jsont.t
    (** The payload of [customers/create] and [customers/update], and an
        order's customer. *)
  end

  module Product : sig
    type variant = {
      id : int64;
      graphql_id : Shopify_graphql.Product_variant.t Graphql_select.Id.t option;
      product_id : int64 option;
      title : string option;
      price : string option;
      sku : string option;
      inventory_quantity : int option;
    }

    type t = {
      id : int64;
      graphql_id : Shopify_graphql.Product.t Graphql_select.Id.t option;
      title : string option;
      handle : string option;
      status : string option;  (** Such as ["active"] or ["draft"]. *)
      vendor : string option;
      product_type : string option;
      tags : string list;
      created_at : Ptime.t option;
      updated_at : Ptime.t option;
      published_at : Ptime.t option;
      variants : variant list;
    }

    val jsont : t Jsont.t
    (** The payload of [products/create] and [products/update]. *)
  end

  module Order : sig
    type line_item = {
      id : int64;
      graphql_id : Shopify_graphql.Line_item.t Graphql_select.Id.t option;
      product_id : int64 option;
      variant_id : int64 option;
      title : string option;
      variant_title : string option;
      sku : string option;
      quantity : int option;
      price : string option;  (** The price of one. *)
    }

    type t = {
      id : int64;
      graphql_id : Shopify_graphql.Order.t Graphql_select.Id.t option;
      name : string option;  (** Such as ["#1001"]. *)
      order_number : int option;
      email : string option;
      created_at : Ptime.t option;
      updated_at : Ptime.t option;
      processed_at : Ptime.t option;
      cancelled_at : Ptime.t option;
      currency : string option;
      total_price : string option;
      subtotal_price : string option;
      total_tax : string option;
      financial_status : string option;
          (** Such as ["paid"] or ["refunded"]. *)
      fulfillment_status : string option;
          (** Such as ["fulfilled"], or [None]. *)
      test : bool option;
      tags : string list;
      customer : Customer.t option;
      line_items : line_item list;
    }

    val jsont : t Jsont.t
    (** The payload of [orders/create], [orders/updated], [orders/paid],
        [orders/cancelled] and [orders/fulfilled]. *)
  end

  module Shop : sig
    type t = {
      id : int64;
      name : string option;
      email : string option;
      domain : string option;
      myshopify_domain : string option;
      plan_name : string option;
      currency : string option;
    }

    val jsont : t Jsont.t
    (** The payload of [app/uninstalled]: the shop that uninstalled the
        app. *)
  end

  module Event : sig
    type t =
      | Order of Order.t
      | Product of Product.t
      | Customer of Customer.t
      | Deleted of int64
          (** [orders/delete], [products/delete] or [customers/delete]: the ID only. *)
      | App_uninstalled of Shop.t

    val of_delivery : delivery -> (t, string) result option
    (** [of_delivery d] is [d]'s payload, decoded, if its topic is one of
        those above: [None] otherwise. The topic, [d.topic], says what
        happened, such as [orders/paid]. *)
  end
end

(** The cost of a query, from a response's [extensions.cost].

    Shopify limits queries by cost rather than by number: each app has a
    bucket of points in each shop, which refills at a fixed rate, such as
    2,000 points refilled at 100 points a second. A query whose cost is
    more than the points left is throttled. *)
module Cost : sig
  type t = {
    requested : float;  (** The cost that the query asked for, before it ran. *)
    actual : float option;  (** What it cost, once run. *)
    maximum : float;  (** The size of the bucket. *)
    available : float;  (** The points left in the bucket. *)
    restore_rate : float;  (** The points restored each second. *)
  }

  val of_body : string -> t option
  (** [of_body body] is the cost that the response body [body] reports,
      if any. *)

  val wait : t -> float option
  (** [wait c] is how long to wait, in seconds, for the bucket to hold
      the requested cost: [None] if it does already, or never will. *)
end

val classify :
  now:float ->
  status:int ->
  headers:(string * string) list ->
  string ->
  Openapi_runner.Retry.verdict
(** The classification of the API's retry rules. A throttled query gets
    an error whose code is [THROTTLED]: it is a rate limit
    ([Graphql_select_openapi.classify]), retried once the bucket holds its
    cost again, as {!Cost.wait} computes from the cost that the response
    reports, or else after a second, twice as long at each attempt. A
    query that costs more than any bucket allows fails at once, with the
    code [MAX_COST_EXCEEDED]. *)

(** Typed queries and mutations sent to the GraphQL endpoint ({!path}),
    with any runner.

    These are the functions of [Graphql_select_openapi.Make (Runner)],
    whose [path] is {!path} by default. *)
module Graphql (Runner : Openapi_runner.RUNNER) : sig
  val fold_connection :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?operation_name:string ->
    ?variables:(string * Jsont.json) list ->
    ?cursor:string ->
    query:string ->
    'a Jsont.t ->
    connection:('a -> 'item list * Graphql_select.Connection.page_info) ->
    ('acc -> 'item list -> 'acc Runner.Io.t) ->
    'acc ->
    ( 'acc,
      [ `Request of Openapi_runner.error
      | `Graphql of Graphql_select.Response.error list ] )
    result
    Runner.Io.t

  val run :
    Runner.client ->
    ('a, Graphql_select.Error.t) result Openapi_runtime.op ->
    ('a, Graphql_select_openapi.failure) result Runner.Io.t

  val query :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?compact:bool ->
    ?operation_name:string ->
    'a Graphql_select.Query.t ->
    ('a, Graphql_select_openapi.failure) result Runner.Io.t

  val mutation :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?compact:bool ->
    ?operation_name:string ->
    'a Graphql_select.Mutation.t ->
    ('a, Graphql_select_openapi.failure) result Runner.Io.t

  val fold_pages :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?compact:bool ->
    ?operation_name:string ->
    ?after:string ->
    (string option ->
    ('items * Graphql_select.Connection.page_info) Graphql_select.Query.t) ->
    ('acc -> 'items -> 'acc Runner.Io.t) ->
    'acc ->
    ('acc, Graphql_select_openapi.failure) result Runner.Io.t

  val fold_next :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?compact:bool ->
    ?operation_name:string ->
    'a Graphql_select.Page.t ->
    ('acc -> 'a list -> 'acc Runner.Io.t) ->
    'acc ->
    ('acc, Graphql_select_openapi.failure) result Runner.Io.t

  val drain :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?compact:bool ->
    ?operation_name:string ->
    'a Graphql_select.Page.t ->
    ('a list, Graphql_select_openapi.failure) result Runner.Io.t

  val drain_all :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?compact:bool ->
    ?operation_name:string ->
    ?batch:int ->
    ?cost:Graphql_select.Cost.t ->
    'a Graphql_select.Page.t list ->
    ('a list, Graphql_select_openapi.failure) result list Runner.Io.t
  (** [drain_all client pages] drains each page of [pages], as {!drain}
      does, with the next pages of a round sent together, [batch] queries
      to a request, 10 by default. Shopify limits a request to a cost of
      1,000 points: a request holds no more queries than [cost] allows,
      by their estimates, Shopify's rule by default
      ([Graphql_select.Cost.shopify]), and one that Shopify still refuses
      is split in two and sent again. *)

  val lookup :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?compact:bool ->
    ?operation_name:string ->
    ?batch:int ->
    ?cost:Graphql_select.Cost.t ->
    ('k Graphql_select.Id.t list ->
    ('a option, Graphql_select.Error.t) result list Graphql_select.Query.t) ->
    'k Graphql_select.Id.t list ->
    ('a option, Graphql_select_openapi.failure) result list Runner.Io.t
  (** [lookup client nodes ids] is the result of each ID of [ids], from
      the queries [nodes chunk], with [nodes] the [lookup] of a type
      module, such as [Product.lookup Product.title], and [chunk] up to
      [batch] of the IDs, 100 by default. A chunk that would cost more
      than [cost] allows, Shopify's rule by default, is halved before it
      is sent, and a request that Shopify still refuses is split in two
      and sent again. *)

  val fetch :
    Runner.client ->
    ?base_url:string ->
    ?path:string ->
    ?compact:bool ->
    ?operation_name:string ->
    ?batch:int ->
    ?ids:int ->
    ?cost:Graphql_select.Cost.t ->
    'a Graphql_select_openapi.Fetch.t ->
    ('a, Graphql_select_openapi.failure) result Runner.Io.t
  (** [fetch client t] runs [t], queries that depend on each other's
      results, a round at a time: the queries of a round, [batch] to a
      request, 10 by default, and its lookups by ID, [ids] to a [nodes]
      field, 100 by default. A request holds no more than [cost] allows,
      Shopify's rule by default, and one that Shopify still refuses is
      split in two and sent again. *)
end

(** The parts of a bulk query, which each runner's [bulk_query] puts
    together.

    A bulk query runs a query over all the objects of a shop, such as all
    its products with their variants, without paging and without a cost
    limit. Shopify runs it in the background, and writes its results to a
    file of JSON Lines, one object per line: a node of a nested
    connection comes after its parent, which its [__parentId] names.
    The file is kept a week. *)
module Bulk : sig
  type operation = {
    id : Shopify_graphql.Bulk_operation.t Graphql_select.Id.t;
    status : Shopify_graphql.Types.bulk_operation_status;
    error_code : Shopify_graphql.Types.bulk_operation_error_code option;
    object_count : string;
        (** The number of objects written so far, in decimal. *)
    url : string option;
        (** The results, once done: [None] if there are none. *)
    partial_data_url : string option;
        (** The results written before a failure. *)
  }
  (** A bulk operation, as {!val-status} reads it. *)

  type failure =
    [ Graphql_select_openapi.failure
    | `User_errors of (string list option * string) list
      (** The operation was refused, such as a query that is not valid:
          the field of the input that each error concerns, and its
          message. *)
    | `Not_found  (** The operation is gone. *)
    | `No_upload_target
      (** Shopify gave no place for a bulk mutation's variables. *)
    | `Bulk_failed of operation  (** It failed, was canceled or expired. *) ]

  val start :
    string ->
    ( (operation option * (string list option * string) list) option,
      Graphql_select.Error.t )
    result
    Openapi_runtime.op
  (** [start query] is the mutation that starts a bulk query, whose
      document is [query], such as
      ["{ products { edges { node { id title } } } }"]. *)

  val started :
    ( (operation option * (string list option * string) list) option,
      Graphql_select_openapi.failure )
    result ->
    (operation, failure) result
  (** [started r] is the operation that {!start} started, from the
      runner's result. *)

  val status :
    Shopify_graphql.Bulk_operation.t Graphql_select.Id.t ->
    (operation option, Graphql_select.Error.t) result Openapi_runtime.op
  (** [status id] is the query that reads the operation [id]. *)

  val finished :
    (operation option, Graphql_select.Error.t) result ->
    (operation, failure) result option
  (** [finished r] is [None] while the operation that {!val-status} read is
      running, and its outcome once it is over: [Ok] once completed,
      [Error] otherwise. It suits the runners' [poll]. *)

  val download : string -> string Openapi_runtime.op
  (** [download url] is the request for the results at [url], a signed
      URL on another host: send it without credentials, with a client
      without a base URL of its own. *)

  (** {2 Bulk mutations}

      A bulk mutation runs a mutation once for each line of a file of
      JSON Lines, each the mutation's variables, such as
      [{"product": {"title": "A"}}] for
      [mutation($product: ProductCreateInput!) { productCreate(product: $product) { product { id } userErrors { message } } }].
      The file is uploaded first, to a place that {!stage} asks for. Its
      results are a file of JSON Lines too, each the response for one
      line of variables, whose index, from 0, is its [__lineNumber], in
      any order. *)

  type target = {
    url : string;  (** Where to send the file, on another host than the shop. *)
    parameters : (string * string) list;
        (** The form's fields, signed, to send before it. *)
  }
  (** Where to upload the variables. *)

  val stage :
    ?filename:string ->
    unit ->
    ( ((string option * (string * string) list) list option
      * (string list option * string) list)
      option,
      Graphql_select.Error.t )
    result
    Openapi_runtime.op
  (** [stage ()] is the mutation that asks for a {!target}. *)

  val staged :
    ( ((string option * (string * string) list) list option
      * (string list option * string) list)
      option,
      Graphql_select_openapi.failure )
    result ->
    (target, failure) result
  (** [staged r] is the target that {!stage} gave, from the runner's
      result. *)

  val jsonl : 'a Jsont.t -> 'a list -> string
  (** [jsonl codec l] is the file of [l]'s values, encoded with [codec],
      one per line. Raises [Invalid_argument] if one cannot be encoded. *)

  val upload : target -> string -> string Openapi_runtime.op
  (** [upload t data] is the request that uploads the file [data] to [t]:
      send it without credentials, with a client without a base URL of its
      own, as {!download}. *)

  val staged_upload_path : target -> string
  (** [staged_upload_path t] is the path of the file uploaded to [t], for
      {!run_mutation}. *)

  val run_mutation :
    ?client_identifier:string ->
    mutation:string ->
    string ->
    ( (operation option * (string list option * string) list) option,
      Graphql_select.Error.t )
    result
    Openapi_runtime.op
  (** [run_mutation ~mutation path] is the mutation that starts the bulk
      mutation [mutation] on the variables uploaded at [path]. {!started}
      reads its result. *)

  (** {2 Results} *)

  val lines : 'a Jsont.t -> ('a, unit) Openapi_runner.Stream.t
  (** [lines codec] decodes the results' lines with [codec], such as
      [Jsont.json]. *)

  val pp_failure : Format.formatter -> failure -> unit
  (** [pp_failure] prints a failure. *)
end
