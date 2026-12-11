(** The object type [PredictiveSearchResult].

Returned by the {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} [predictiveSearch]} query to power type-ahead search experiences. Includes matching {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]}, {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} [Collection]}, {{:https://shopify.dev/docs/api/storefront/current/objects/Page} [Page]}, and {{:https://shopify.dev/docs/api/storefront/current/objects/Article} [Article]} objects, along with query suggestions that help customers refine their search. *)

open Graphql_select

type t = Types.predictive_search_result

(** The articles that match the search query. *)
let articles (sel : ('a, Types.article) Selection.t) : ('a list, t) Selection.t
    =
  Field.obj "articles" "Article" Field.(non_null (list (non_null named))) sel

(** The collections that match the search query. *)
let collections (sel : ('a, Types.collection) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "collections" "Collection"
    Field.(non_null (list (non_null named)))
    sel

(** The pages that match the search query. *)
let pages (sel : ('a, Types.page) Selection.t) : ('a list, t) Selection.t =
  Field.obj "pages" "Page" Field.(non_null (list (non_null named))) sel

(** The products that match the search query. *)
let products (sel : ('a, Types.product) Selection.t) : ('a list, t) Selection.t
    =
  Field.obj "products" "Product" Field.(non_null (list (non_null named))) sel

(** The query suggestions that are relevant to the search query. *)
let queries (sel : ('a, Types.search_query_suggestion) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "queries" "SearchQuerySuggestion"
    Field.(non_null (list (non_null named)))
    sel
