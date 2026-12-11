(** The object type [Collection].

The [Collection] object represents a group of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} products} that merchants can organize to make their stores easier to browse and help customers find related products. Collections serve as the primary way to categorize and display products across {{:https://shopify.dev/docs/apps/build/online-store} online stores}, {{:https://shopify.dev/docs/apps/build/sales-channels} sales channels}, and marketing campaigns.

The [Collection] object provides information to:

{ul
{- Organize products by category, season, or promotion.}
{- Automate product grouping using rules (for example, by tag, type, or price).}
{- Configure product sorting and display order (for example, alphabetical, best-selling, price, or manual).}
{- Manage collection visibility and publication across sales channels.}
{- Add rich descriptions, images, and metadata to enhance discovery.}}

Note: Collections are unpublished by default. To make them available to customers, use the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/publishablePublish} [publishablePublish]} mutation after creation.

Collections can be displayed in a store with Shopify's theme system through {{:https://shopify.dev/docs/storefronts/themes/architecture/templates/collection} Liquid templates} and can be customized with {{:https://shopify.dev/docs/storefronts/themes/architecture/templates/alternate-templates} template suffixes} for unique layouts. They also support advanced features like translated content, resource feedback, and contextual publication for location-based catalogs.

Learn about {{:https://shopify.dev/docs/apps/build/custom-data/metafields/use-metafield-capabilities} using metafields with collection conditions}. *)

open Graphql_select

type t = Types.collection

(** A single-line, text-only description of the collection, stripped of any HTML tags and formatting that were included in the description.

{ul
 {- [truncate_at]: Truncates a string after the given length.}} *)
let description ?truncate_at () : (string, t) Selection.t =
  Field.scalar "description" "String"
    Field.(non_null named)
    ~args:[ Field.opt "truncateAt" "Int" Scalar.small_int truncate_at ]
    Jsont.string

(** The description of the collection, including any HTML tags and formatting. This content is typically displayed to customers, such as on an online store, depending on the theme. *)
let description_html : (Types.html, t) Selection.t =
  Field.scalar "descriptionHtml" "HTML" Field.(non_null named) Html.jsont

(** A unique string that identifies the collection. If a handle isn't specified when a collection is created, it's automatically generated from the collection's original title, and typically includes words from the title separated by hyphens. For example, a collection that was created with the title [Summer Catalog 2022] might have the handle [summer-catalog-2022].

If the title is changed, the handle doesn't automatically change.

The handle can be used in themes by the Liquid templating language to refer to the collection, but using the ID is preferred because it never changes. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The image associated with the collection. *)
let image (sel : ('a, Types.image) Selection.t) : ('a option, t) Selection.t =
  Field.obj "image" "Image" Field.named sel

(** A {{:https://shopify.dev/docs/apps/build/custom-data} custom field}, including its [namespace] and [key], that's associated with a Shopify resource for the purposes of adding and storing additional information.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The key for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:https://shopify.dev/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [namespace]: The metafield namespace to filter by. If omitted, all metafields are returned.}
 {- [keys]: A list of metafields to retrieve, in the format [namespace.key]. If the namespace is omitted, then the app-reserved namespace is used. Each returned metafield's [key] field uses the same format as its entry in this list: [custom.material] returns [custom.material], and [material] returns [material]. App-reserved namespaces are returned in resolved form, such as [app--12345--foo.material] for [$app:foo.material]. Metafields are returned in the order of this list, and keys that don't match a metafield are left out. Can't be used with the [namespace] argument.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metafields ?namespace ?keys ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.metafield_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "metafields" "MetafieldConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.opt "keys" "[String!]" (Jsont.list Jsont.string) keys;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The products that are included in the collection.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}} *)
let products ?first ?after ?last ?before ?reverse ?sort_key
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
      ]
    sel

(** The number of products in the collection. *)
let products_count (sel : ('a, Types.count) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "productsCount" "Count" Field.named sel

(** If the default SEO fields for page title and description have been modified, contains the modified information. *)
let seo (sel : ('a, Types.seo) Selection.t) : ('a, t) Selection.t =
  Field.obj "seo" "SEO" Field.(non_null named) sel

(** The order in which the products in the collection are displayed by default in the Shopify admin and in sales channels, such as an online store. *)
let sort_order : (Types.collection_sort_order, t) Selection.t =
  Field.scalar "sortOrder" "CollectionSortOrder"
    Field.(non_null named)
    Collection_sort_order.jsont

(** The suffix of the Liquid template being used to show the collection in an online store. For example, if the value is [custom], then the collection is using the [collection.custom.liquid] template. If the value is [null], then the collection is using the default [collection.liquid] template. *)
let template_suffix : (string option, t) Selection.t =
  Field.scalar "templateSuffix" "String" Field.named Jsont.string

(** The name of the collection. It's displayed in the Shopify admin and is typically displayed in sales channels, such as an online store. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The date and time ({{:http://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format}) when the collection was last modified. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [metafields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [namespace]: The metafield namespace to filter by. If omitted, all metafields are returned.}
 {- [keys]: A list of metafields to retrieve, in the format [namespace.key]. If the namespace is omitted, then the app-reserved namespace is used. Each returned metafield's [key] field uses the same format as its entry in this list: [custom.material] returns [custom.material], and [material] returns [material]. App-reserved namespaces are returned in resolved form, such as [app--12345--foo.material] for [$app:foo.material]. Metafields are returned in the order of this list, and keys that don't match a metafield are left out. Can't be used with the [namespace] argument.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metafields_paged ?namespace ?keys ?first ?after ?reverse
    (sel : ('a, Types.metafield) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Collection"
    (fun after ->
      metafields ?namespace ?keys ?first ?after ?reverse (Connection.page sel))
    after

(** [products] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}} *)
let products_paged ?first ?after ?reverse ?sort_key
    (sel : ('a, Types.product) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Collection"
    (fun after ->
      products ?first ?after ?reverse ?sort_key (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Collection] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Collection" sel ids
