(** The object type [ProductVariant].

The [ProductVariant] object represents a version of a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} product} that comes in more than one {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOption} option}, such as size or color. For example, if a merchant sells t-shirts with options for size and color, then a small, blue t-shirt would be one product variant and a large, blue t-shirt would be another.

Use the [ProductVariant] object to manage the full lifecycle and configuration of a product's variants. Common use cases for using the [ProductVariant] object include:

{ul
{- Tracking inventory for each variant}
{- Setting unique prices for each variant}
{- Assigning barcodes and SKUs to connect variants to fulfillment services}
{- Attaching variant-specific images and media}
{- Setting delivery and tax requirements}
{- Supporting product bundles, subscriptions, and selling plans}}

A [ProductVariant] is associated with a parent {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} [Product]} object. [ProductVariant] serves as the central link between a product's merchandising configuration, inventory, pricing, fulfillment, and sales channels within the GraphQL Admin API schema. Each variant can reference other GraphQL types such as:

{ul
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem} [InventoryItem]}: Used for inventory tracking}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Image} [Image]}: Used for variant-specific images}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/SellingPlanGroup} [SellingPlanGroup]}: Used for subscriptions and selling plans}}

Learn more about {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/product-model-components} Shopify's product model}. *)

open Graphql_select

type t = Types.product_variant

(** Whether the product variant is available for sale. *)
let available_for_sale : (bool, t) Selection.t =
  Field.scalar "availableForSale" "Boolean" Field.(non_null named) Jsont.bool

(** The compare-at price of the variant in the default shop currency. *)
let compare_at_price : (Types.money option, t) Selection.t =
  Field.scalar "compareAtPrice" "Money" Field.named Money.jsont

(** The date and time when the variant was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Display name of the variant, based on product's title + variant's title. *)
let display_name : (string, t) Selection.t =
  Field.scalar "displayName" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The inventory item, which is used to query for inventory information. *)
let inventory_item (sel : ('a, Types.inventory_item) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "inventoryItem" "InventoryItem" Field.(non_null named) sel

(** Whether customers are allowed to place an order for the product variant when it's out of stock. *)
let inventory_policy : (Types.product_variant_inventory_policy, t) Selection.t =
  Field.scalar "inventoryPolicy" "ProductVariantInventoryPolicy"
    Field.(non_null named)
    Product_variant_inventory_policy.jsont

(** The total sellable quantity of the variant. *)
let inventory_quantity : (int option, t) Selection.t =
  Field.scalar "inventoryQuantity" "Int" Field.named Scalar.small_int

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

(** The order of the product variant in the list of product variants. The first position in the list is 1. *)
let position : (int, t) Selection.t =
  Field.scalar "position" "Int" Field.(non_null named) Scalar.small_int

(** The price of the product variant in the default shop currency. *)
let price : (Types.money, t) Selection.t =
  Field.scalar "price" "Money" Field.(non_null named) Money.jsont

(** The product that this variant belongs to. *)
let product (sel : ('a, Types.product) Selection.t) : ('a, t) Selection.t =
  Field.obj "product" "Product" Field.(non_null named) sel

(** List of product options applied to the variant. *)
let selected_options (sel : ('a, Types.selected_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "selectedOptions" "SelectedOption"
    Field.(non_null (list (non_null named)))
    sel

(** A case-sensitive identifier for the product variant in the shop. Required in order to connect to a fulfillment service. *)
let sku : (string option, t) Selection.t =
  Field.scalar "sku" "String" Field.named Jsont.string

(** Whether a tax is charged when the product variant is sold. *)
let taxable : (bool, t) Selection.t =
  Field.scalar "taxable" "Boolean" Field.(non_null named) Jsont.bool

(** The title of the product variant. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The date and time (ISO 8601 format) when the product variant was last modified. *)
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
  Page.field ~typename:"ProductVariant"
    (fun after ->
      metafields ?namespace ?keys ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [ProductVariant] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProductVariant" sel ids
