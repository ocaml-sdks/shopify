(** The object type [Product].

The [Product] object lets you manage products in a merchant’s store.

Products are the goods and services that merchants offer to customers. They can include various details such as title, description, price, images, and options such as size or color. You can use {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/productvariant} product variants} to create or update different versions of the same product. You can also add or update product {{:https://shopify.dev/docs/api/admin-graphql/latest/interfaces/media} media}. Products can be organized by grouping them into a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/collection} collection}.

Learn more about working with {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/product-model-components} Shopify's product model}, including limitations and considerations. *)

open Graphql_select

type t = Types.product

(** A list of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Collection} collections} that include the product.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | collection_type | string | | - [custom]<br/> - [smart] | | created_at | time | Filter by creation date and time. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | handle | string | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | product_id | id | Filter by collections containing a product by its ID. | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_at | time | Filter by the date and time when the collection was published to the Online Store. | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | title | string | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let collections ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.collection_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "collections" "CollectionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "CollectionSortKeys" Collection_sort_keys.jsont
          sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** The date and time when the product was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A single-line description of the product, with {{:https://developer.mozilla.org/en-US/docs/Web/HTML} HTML tags} removed.

{ul
 {- [truncate_at]: Truncates a string after the given length.}} *)
let description ?truncate_at () : (string, t) Selection.t =
  Field.scalar "description" "String"
    Field.(non_null named)
    ~args:[ Field.opt "truncateAt" "Int" Scalar.small_int truncate_at ]
    Jsont.string

(** The description of the product, with HTML tags. For example, the description might include bold [<strong></strong>] and italic [<i></i>] text. *)
let description_html : (Types.html, t) Selection.t =
  Field.scalar "descriptionHtml" "HTML" Field.(non_null named) Html.jsont

(** The featured {{:https://shopify.dev/docs/apps/build/online-store/product-media} media} associated with the product. *)
let featured_media (sel : ('a, Types.media) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "featuredMedia" "Media" Field.named sel

(** A unique, human-readable string of the product's title. A handle can contain letters, hyphens ([-]), and numbers, but no spaces. The handle is used in the online store URL for the product. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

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

(** The product's URL on the online store. If [null], then the product isn't published to the online store sales channel. *)
let online_store_url : (Types.url option, t) Selection.t =
  Field.scalar "onlineStoreUrl" "URL" Field.named Url.jsont

(** A list of product options. The limit is defined by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Shop#field-resourcelimits} shop's resource limits for product options} ([Shop.resourceLimits.maxProductOptions]).

{ul
 {- [first]: Truncate the array result to this size.}} *)
let options ?first (sel : ('a, Types.product_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "options" "ProductOption"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "first" "Int" Scalar.small_int first ]
    sel

(** The minimum and maximum prices of a product, expressed in decimal numbers. For example, if the product is priced between $10.00 and $50.00, then the price range is $10.00 - $50.00. *)
let price_range_v2 (sel : ('a, Types.product_price_range_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "priceRangeV2" "ProductPriceRangeV2" Field.(non_null named) sel

(** The {{:https://help.shopify.com/manual/products/details/product-type} product type} that merchants define. *)
let product_type : (string, t) Selection.t =
  Field.scalar "productType" "String" Field.(non_null named) Jsont.string

(** The date and time when the product was published to the online store. *)
let published_at : (Ptime.t option, t) Selection.t =
  Field.scalar "publishedAt" "DateTime" Field.named Scalar.date_time

(** The {{:https://help.shopify.com/manual/promoting-marketing/seo/adding-keywords} SEO title and description} that are associated with a product. *)
let seo (sel : ('a, Types.seo) Selection.t) : ('a, t) Selection.t =
  Field.obj "seo" "SEO" Field.(non_null named) sel

(** The {{:https://help.shopify.com/manual/products/details/product-details-page#product-status} product status}, which controls visibility across all sales channels. *)
let status : (Types.product_status, t) Selection.t =
  Field.scalar "status" "ProductStatus"
    Field.(non_null named)
    Product_status.jsont

(** A comma-separated list of searchable keywords that are associated with the product. For example, a merchant might apply the [sports] and [summer] tags to products that are associated with sportwear for summer.

Updating [tags] overwrites any existing tags that were previously added to the product. To add new tags without overwriting existing tags, use the {{:https://shopify.dev/api/admin-graphql/latest/mutations/tagsadd} [tagsAdd]} mutation. *)
let tags : (string list, t) Selection.t =
  Field.scalar "tags" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The name for the product that displays to customers. The title is used to construct the product's handle. For example, if a product is titled "Black Sunglasses", then the handle is [black-sunglasses]. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The quantity of inventory that's in stock. *)
let total_inventory : (int, t) Selection.t =
  Field.scalar "totalInventory" "Int" Field.(non_null named) Scalar.small_int

(** Whether {{:https://help.shopify.com/manual/products/inventory/getting-started-with-inventory/set-up-inventory-tracking} inventory tracking} has been enabled for the product. *)
let tracks_inventory : (bool, t) Selection.t =
  Field.scalar "tracksInventory" "Boolean" Field.(non_null named) Jsont.bool

(** The date and time when the product was last modified. A product's [updatedAt] value can change for different reasons. For example, if an order is placed for a product that has inventory tracking set up, then the inventory adjustment is counted as an update. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A list of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} variants} associated with the product. If querying a single product at the root, you can fetch up to 2048 variants.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}} *)
let variants ?first ?after ?last ?before ?reverse ?sort_key
    (sel : ('a, Types.product_variant_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "variants" "ProductVariantConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ProductVariantSortKeys"
          Product_variant_sort_keys.jsont sort_key;
      ]
    sel

(** The number of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} variants} that are associated with the product. *)
let variants_count (sel : ('a, Types.count) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "variantsCount" "Count" Field.named sel

(** The name of the product's vendor. *)
let vendor : (string, t) Selection.t =
  Field.scalar "vendor" "String" Field.(non_null named) Jsont.string

(** [collections] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | collection_type | string | | - [custom]<br/> - [smart] | | created_at | time | Filter by creation date and time. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | handle | string | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | product_id | id | Filter by collections containing a product by its ID. | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_at | time | Filter by the date and time when the collection was published to the Online Store. | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | title | string | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let collections_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.collection) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Product"
    (fun after ->
      collections ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [metafields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [namespace]: The metafield namespace to filter by. If omitted, all metafields are returned.}
 {- [keys]: A list of metafields to retrieve, in the format [namespace.key]. If the namespace is omitted, then the app-reserved namespace is used. Each returned metafield's [key] field uses the same format as its entry in this list: [custom.material] returns [custom.material], and [material] returns [material]. App-reserved namespaces are returned in resolved form, such as [app--12345--foo.material] for [$app:foo.material]. Metafields are returned in the order of this list, and keys that don't match a metafield are left out. Can't be used with the [namespace] argument.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metafields_paged ?namespace ?keys ?first ?after ?reverse
    (sel : ('a, Types.metafield) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Product"
    (fun after ->
      metafields ?namespace ?keys ?first ?after ?reverse (Connection.page sel))
    after

(** [variants] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}} *)
let variants_paged ?first ?after ?reverse ?sort_key
    (sel : ('a, Types.product_variant) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Product"
    (fun after ->
      variants ?first ?after ?reverse ?sort_key (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Product] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Product" sel ids
