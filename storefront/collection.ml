(** The object type [Collection].

A group of products {{:https://help.shopify.com/manual/products/collections} organized by a merchant} to make their store easier to browse. Collections can help customers discover related products by category, season, promotion, or other criteria.

Query a collection's products with {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections/filter-products} filtering options} like availability, price range, vendor, and tags. Each collection includes {{:https://shopify.dev/docs/api/storefront/current/objects/SEO} [SEO]} information, an optional {{:https://shopify.dev/docs/api/storefront/current/objects/Image} [Image]}, and supports custom data through {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [metafields]}. *)

open Graphql_select

type t = Types.collection

(** The date and time when the collection was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Stripped description of the collection, single line with HTML tags removed.

{ul
 {- [truncate_at]: Truncates a string after the given length.}} *)
let description ?truncate_at () : (string, t) Selection.t =
  Field.scalar "description" "String"
    Field.(non_null named)
    ~args:[ Field.opt "truncateAt" "Int" Scalar.small_int truncate_at ]
    Jsont.string

(** The description of the collection, complete with HTML formatting. *)
let description_html : (Types.html, t) Selection.t =
  Field.scalar "descriptionHtml" "HTML" Field.(non_null named) Html.jsont

(** A human-friendly unique string for the collection automatically generated from its title. Limit of 255 characters. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Image associated with the collection. *)
let image (sel : ('a, Types.image) Selection.t) : ('a option, t) Selection.t =
  Field.obj "image" "Image" Field.named sel

(** A {{:https://shopify.dev/docs/apps/build/custom-data} custom field}, including its [namespace] and [key], that's associated with a Shopify resource for the purposes of adding and storing additional information.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The identifier for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [identifiers]: The list of metafields to retrieve by namespace and key.

The input must not contain more than [250] values.}} *)
let metafields ~(identifiers : Types.has_metafields_identifier list)
    (sel : ('a, Types.metafield) Selection.t) : ('a option list, t) Selection.t
    =
  Field.obj "metafields" "Metafield"
    Field.(non_null (list named))
    ~args:
      [
        Field.arg "identifiers" "[HasMetafieldsIdentifier!]!"
          (Jsont.list Input.jsont) identifiers;
      ]
    sel

(** The URL used for viewing the resource on the shop's Online Store. Returns [null] if the resource is currently not published to the Online Store sales channel. *)
let online_store_url : (Types.url option, t) Selection.t =
  Field.scalar "onlineStoreUrl" "URL" Field.named Url.jsont

(** List of products in the collection.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [filters]: Returns a subset of products matching all product filters.

The input must not contain more than [250] values.}} *)
let products ?first ?after ?last ?before ?reverse ?sort_key ?filters
    (sel : ('a, Types.product_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "products" "ProductConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ProductCollectionSortKeys"
          Product_collection_sort_keys.jsont sort_key;
        Field.opt "filters" "[ProductFilter!]" (Jsont.list Input.jsont)
          (filters : Types.product_filter list option);
      ]
    sel

(** The collection's SEO information. *)
let seo (sel : ('a, Types.seo) Selection.t) : ('a, t) Selection.t =
  Field.obj "seo" "SEO" Field.(non_null named) sel

(** The collection’s name. Limit of 255 characters. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** URL parameters to be added to a page URL to track the origin of on-site search traffic for {{:https://help.shopify.com/manual/reports-and-analytics/shopify-reports/report-types/default-reports/behaviour-reports} analytics reporting}. Returns a result when accessed through the {{:https://shopify.dev/docs/api/storefront/current/queries/search} search} or {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} predictiveSearch} queries, otherwise returns null. *)
let tracking_parameters : (string option, t) Selection.t =
  Field.scalar "trackingParameters" "String" Field.named Jsont.string

(** The date and time when the collection was last modified. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [products] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [filters]: Returns a subset of products matching all product filters.

The input must not contain more than [250] values.}} *)
let products_paged ?first ?after ?reverse ?sort_key ?filters
    (sel : ('a, Types.product) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Collection"
    (fun after ->
      products ?first ?after ?reverse ?sort_key ?filters (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Collection] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Collection" sel ids
