(** The interface [Trackable].

Represents a resource that you can track the origin of the search traffic. *)

open Graphql_select

type t = Types.trackable

(** URL parameters to be added to a page URL to track the origin of on-site search traffic for {{:https://help.shopify.com/manual/reports-and-analytics/shopify-reports/report-types/default-reports/behaviour-reports} analytics reporting}. Returns a result when accessed through the {{:https://shopify.dev/docs/api/storefront/current/queries/search} search} or {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} predictiveSearch} queries, otherwise returns null. *)
let tracking_parameters : (string option, t) Selection.t =
  Field.scalar "trackingParameters" "String" Field.named Jsont.string

(** [on_article sel] is [sel] on the objects of type [Article], and [None] on the others. *)
let on_article (sel : ('a, Types.article) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Article" [ "Article" ] sel

(** [on_collection sel] is [sel] on the objects of type [Collection], and [None] on the others. *)
let on_collection (sel : ('a, Types.collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Collection" [ "Collection" ] sel

(** [on_page sel] is [sel] on the objects of type [Page], and [None] on the others. *)
let on_page (sel : ('a, Types.page) Selection.t) : ('a option, t) Selection.t =
  Field.on "Page" [ "Page" ] sel

(** [on_product sel] is [sel] on the objects of type [Product], and [None] on the others. *)
let on_product (sel : ('a, Types.product) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Product" [ "Product" ] sel

(** [on_search_query_suggestion sel] is [sel] on the objects of type [SearchQuerySuggestion], and [None] on the others. *)
let on_search_query_suggestion
    (sel : ('a, Types.search_query_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SearchQuerySuggestion" [ "SearchQuerySuggestion" ] sel

(** [on_has_metafields sel] is [sel] on the objects that implement [HasMetafields], and [None] on the others. *)
let on_has_metafields (sel : ('a, Types.has_metafields) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HasMetafields" [ "Article"; "Collection"; "Page"; "Product" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "Article"; "Collection"; "Page"; "Product" ] sel

(** [on_online_store_publishable sel] is [sel] on the objects that implement [OnlineStorePublishable], and [None] on the others. *)
let on_online_store_publishable
    (sel : ('a, Types.online_store_publishable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OnlineStorePublishable"
    [ "Article"; "Collection"; "Page"; "Product" ]
    sel
