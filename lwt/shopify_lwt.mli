(** Send queries to Shopify's Admin API with Lwt.

    This is the runner of [Openapi_lwt], made for Shopify's Admin API
    ({!Shopify_api.Api}): its functions return Lwt promises, and [Openapi_lwt.S] documents its
    functions. {!Client.from_env} reads the shop in [SHOPIFY_SHOP] and an
    access token in [SHOPIFY_ACCESS_TOKEN], and [SHOPIFY_LOG=debug] logs
    every request on stderr. A throttled query is sent again once the
    shop's bucket holds its cost ({!Shopify_api.classify}).

    The program links one backend: [openapi-lwt-curl] or
    [openapi-lwt-cohttp] natively, or [openapi-lwt-js], which uses
    [fetch], when compiled with js_of_ocaml or wasm_of_ocaml. *)

include Openapi_lwt.S

(** Typed queries and mutations, built with graphql-select and the modules
    of [shopify-api.graphql] ([Shopify_graphql]), sent to the shop's
    GraphQL endpoint: [Graphql.query client q]. *)
module Graphql : module type of Shopify_api.Graphql (Runner)

val bulk_query :
  ?timeout:float ->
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
    again the reading of its results. [timeout] is the longest wait for
    the next piece of the results.

    It gives [Error] if the query is refused ([`User_errors]), if the
    operation fails ([`Bulk_failed]), or if a request fails. *)
