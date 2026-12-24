(** Send queries to Shopify's Admin API with Lwt.

    This is the runner of [Openapi_lwt], made for Shopify's Admin API
    ({!Shopify_api.Api}): its functions return Lwt promises, and [Openapi_lwt.S] documents its
    functions. {!from_env} reads the shop in [SHOPIFY_SHOP] and an access
    token in [SHOPIFY_ACCESS_TOKEN], or an app's client ID and secret,
    and [SHOPIFY_LOG=debug] logs
    every request on stderr. A throttled query is sent again once the
    shop's bucket holds its cost ({!Shopify_api.classify}).

    Natively, the requests go through httpc, openapi-lwt's default
    backend; a program may link another one instead, such as
    [openapi-lwt-curl]. Compiled with js_of_ocaml or wasm_of_ocaml, it
    links [openapi-lwt-js], which uses [fetch]. *)

include Openapi_lwt.S

module Graphql : module type of Shopify_api.Graphql (Runner)
(** Typed queries and mutations, built with graphql-select and the modules
    of [shopify-api.graphql] ([Shopify_graphql]), sent to the shop's
    GraphQL endpoint with a GraphQL client made from a client:
    [Graphql.query (Graphql.Client.make client) q]. *)

(** The Storefront API ({{!Shopify_api.Storefront}[Shopify_api.Storefront]}):
    the same runner, made for its settings
    ({{!Shopify_api.Storefront.Api}[Shopify_api.Storefront.Api]}), and its
    typed queries, built with the modules of [shopify-api.storefront]
    ([Shopify_storefront]). [Storefront.Client.from_env] reads the shop in
    [SHOPIFY_SHOP] and a token in [SHOPIFY_STOREFRONT_PRIVATE_TOKEN] or
    [SHOPIFY_STOREFRONT_TOKEN], if any, and never sends the Admin API's
    token. *)
module Storefront : sig
  include Openapi_lwt.S
  module Graphql : module type of Shopify_api.Graphql (Runner)
end

val app_credentials :
  ?margin:float -> Client.t -> Openapi_oauth2.client -> Client.credentials
(** [app_credentials http app] is a credentials provider ([Client.make
    ~credentials]) that sends the tokens of [app], made with
    {{!Shopify_api.app}[Shopify_api.app]}. It asks for the first token when a request
    first needs one, and for a new one [margin] seconds (5 minutes by
    default) before it expires, or when the shop rejects it. When Shopify
    refuses the grant, the request that wanted the token fails with
    [Openapi_runner.Error], and the next request tries again.

    [http] sends the grant's requests. It must be a client made apart,
    without credentials: [Client.make (Openapi_runner.Headers [])]. *)

val from_env :
  ?getenv:(string -> string option) ->
  ?margin:float ->
  ?timeout:float ->
  ?retry:Openapi_runner.Retry.t ->
  ?log:(Openapi_runner.Log.event -> unit) ->
  ?user_agent:string ->
  ?cache:Openapi_runner.Cache.t ->
  ?headers:(string * string) list ->
  unit ->
  Client.t
(** [from_env ()] is a client whose settings come from environment variables.
    When [SHOPIFY_CLIENT_ID] and [SHOPIFY_CLIENT_SECRET] are set, it sends
    the tokens of that app ({!app_credentials}, with [margin]) to the shop
    in [SHOPIFY_SHOP] ({{!Shopify_api.app_from_env}[Shopify_api.app_from_env]}).
    Otherwise, it is [Client.from_env], which sends the token in
    [SHOPIFY_ACCESS_TOKEN]. Raises [Failure] when neither is set, when
    only one of the client ID and secret is, or when [SHOPIFY_SHOP] is
    missing or not a shop, unless [SHOPIFY_BASE_URL] is set
    ({{!Shopify_api.base_url_from_env}[Shopify_api.base_url_from_env]}). *)

val bulk_query :
  ?deadline:float ->
  ?backoff:Openapi_runner.Poll.backoff ->
  Client.t ->
  string ->
  'a Jsont.t ->
  ('acc -> 'a -> 'acc Lwt.t) ->
  'acc ->
  ('acc, Shopify_api.Bulk.failure) result Lwt.t
(** [bulk_query client query codec f acc] runs the bulk query [query], a
    document such as ["{ products { edges { node { id title } } } }"], and
    folds [f] over the lines of its results, decoded with [codec], such
    as [Jsont.json], starting from [acc] ({!Shopify_api.Bulk}).

    It starts the operation, polls it with [poll] and [backoff] until it
    is done, then reads its results as they come, without credentials.
    [deadline], in seconds, limits the wait for the operation, and then
    again the reading of its results. The client's timeout is the longest
    wait for the next piece of the results.

    It gives [Error] if the query is refused ([`User_errors]), if the
    operation fails ([`Bulk_failed]), or if a request fails. *)

val bulk_mutation :
  ?deadline:float ->
  ?backoff:Openapi_runner.Poll.backoff ->
  ?client_identifier:string ->
  Client.t ->
  string ->
  Jsont.json list ->
  'a Jsont.t ->
  ('acc -> 'a -> 'acc Lwt.t) ->
  'acc ->
  ('acc, Shopify_api.Bulk.failure) result Lwt.t
(** [bulk_mutation client mutation variables codec f acc] runs the bulk
    mutation [mutation], a document such as
    ["mutation($product: ProductCreateInput!) { productCreate(product: $product) { product { id } userErrors { message } } }"],
    once for each object of [variables], such as
    [{"product": {"title": "A"}}], and folds [f] over the lines of its
    results, as {!bulk_query} does. A line holds the response for one
    object of [variables], whose index is its [__lineNumber], in any
    order.

    It uploads the variables first, without credentials, to the place
    that Shopify gives. [client_identifier], of 10 to 255 characters,
    names the operation, to find it again. It gives [Error] if Shopify
    gives no place for the variables ([`No_upload_target]), and otherwise
    as {!bulk_query}. *)
