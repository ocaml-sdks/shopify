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

val app : client_id:string -> client_secret:string -> string -> Openapi_oauth2.client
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

(** The API's settings, for the runners: [Openapi_lwt.Make (Shopify_api.Api)].

    From the environment:
    - [SHOPIFY_SHOP], the shop, such as [my-store], gives the base URL
      ({!val-base_url}); a value that is not a shop gives none.
      [SHOPIFY_BASE_URL] replaces it, for a test server. Both are read
      once, when the program starts.
    - [SHOPIFY_ACCESS_TOKEN], the access token of an app installed in the
      shop, sent in the header [X-Shopify-Access-Token].
    - [SHOPIFY_LOG=debug] logs every request on stderr.

    Its retry rules wait out the query cost's limit ({!classify}). *)
module Api : Openapi_runner.API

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
  now:float -> status:int -> headers:(string * string) list -> string -> Openapi_runner.Retry.verdict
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
    ('acc, [ `Request of Openapi_runner.error | `Graphql of Graphql_select.Response.error list ]) result Runner.Io.t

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
    (string option -> ('items * Graphql_select.Connection.page_info) Graphql_select.Query.t) ->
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
    object_count : string;  (** The number of objects written so far, in decimal. *)
    url : string option;  (** The results, once done: [None] if there are none. *)
    partial_data_url : string option;  (** The results written before a failure. *)
  }
  (** A bulk operation, as {!val-status} reads it. *)

  type failure =
    [ Graphql_select_openapi.failure
    | `User_errors of (string list option * string) list
      (** The query was refused, such as one that is not valid: the
          field of the input that each error concerns, and its message. *)
    | `Not_found  (** The operation is gone. *)
    | `Bulk_failed of operation  (** It failed, was canceled or expired. *) ]

  val start :
    string -> ((operation option * (string list option * string) list) option, Graphql_select.Error.t) result Openapi_runtime.op
  (** [start query] is the mutation that starts a bulk query, whose
      document is [query], such as
      ["{ products { edges { node { id title } } } }"]. *)

  val started :
    ((operation option * (string list option * string) list) option, Graphql_select_openapi.failure) result ->
    (operation, failure) result
  (** [started r] is the operation that {!start} started, from the
      runner's result. *)

  val status : Shopify_graphql.Bulk_operation.t Graphql_select.Id.t -> (operation option, Graphql_select.Error.t) result Openapi_runtime.op
  (** [status id] is the query that reads the operation [id]. *)

  val finished : (operation option, Graphql_select.Error.t) result -> (operation, failure) result option
  (** [finished r] is [None] while the operation that {!val-status} read is
      running, and its outcome once it is over: [Ok] once completed,
      [Error] otherwise. It suits the runners' [poll]. *)

  val download : string -> string Openapi_runtime.op
  (** [download url] is the request for the results at [url], a signed
      URL on another host: send it without credentials, with a client
      without a base URL of its own. *)

  val lines : 'a Jsont.t -> ('a, unit) Openapi_runner.Stream.t
  (** [lines codec] decodes the results' lines with [codec], such as
      [Jsont.json]. *)

  val pp_failure : Format.formatter -> failure -> unit
  (** [pp_failure] prints a failure. *)
end
