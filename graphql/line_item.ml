(** The object type [LineItem].

The [LineItem] object represents a single product or service that a customer purchased in an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} order}. Each line item is associated with a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variant} and can have multiple {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/DiscountAllocation} discount allocations}. Line items contain details about what was purchased, including the product variant, quantity, pricing, and fulfillment status.

Use the [LineItem] object to manage the following processes:

{ul
{- {{:https://shopify.dev/docs/apps/build/orders-fulfillment/order-management-apps/build-fulfillment-solutions} Track the quantity of items} ordered, fulfilled, and unfulfilled.}
{- {{:https://shopify.dev/docs/apps/build/orders-fulfillment/order-management-apps/edit-orders} Calculate prices}, including discounts and taxes.}
{- Manage fulfillment through {{:https://shopify.dev/docs/apps/build/orders-fulfillment/fulfillment-service-apps} fulfillment services}.}
{- Manage {{:https://shopify.dev/docs/apps/build/orders-fulfillment/returns-apps/build-return-management} returns} and {{:https://shopify.dev/docs/apps/build/orders-fulfillment/returns-apps/manage-exchanges} exchanges}.}
{- Handle {{:https://shopify.dev/docs/apps/build/purchase-options/subscriptions} subscriptions} and recurring orders.}}

Line items can also include custom attributes and properties, allowing merchants to add specific details about each item in an order. Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment} managing orders and fulfillment}. *)

open Graphql_select

type t = Types.line_item

(** The number of units ordered, excluding refunded and removed units. *)
let current_quantity : (int, t) Selection.t =
  Field.scalar "currentQuantity" "Int" Field.(non_null named) Scalar.small_int

(** A list of attributes that represent custom features or special requests. *)
let custom_attributes (sel : ('a, Types.attribute) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "customAttributes" "Attribute"
    Field.(non_null (list (non_null named)))
    sel

(** The total discounted price of the line item in shop and presentment currencies, including refunded and removed quantities. This value doesn't include order-level discounts. Code-based discounts aren't included by default.

{ul
 {- [with_code_discounts]: Whether to include code-based discounts in the total.}} *)
let discounted_total_set ?with_code_discounts
    (sel : ('a, Types.money_bag) Selection.t) : ('a, t) Selection.t =
  Field.obj "discountedTotalSet" "MoneyBag"
    Field.(non_null named)
    ~args:
      [ Field.opt "withCodeDiscounts" "Boolean" Jsont.bool with_code_discounts ]
    sel

(** The approximate unit price of the line item in shop and presentment currencies. This value includes line-level discounts and discounts applied to refunded and removed quantities. It doesn't include order-level or code-based discounts. *)
let discounted_unit_price_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "discountedUnitPriceSet" "MoneyBag" Field.(non_null named) sel

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The title of the product, optionally appended with the title of the variant (if applicable). *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** In shop and presentment currencies, the total price of the line item when the order was created. This value doesn't include discounts. *)
let original_total_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "originalTotalSet" "MoneyBag" Field.(non_null named) sel

(** In shop and presentment currencies, the unit price of the line item when the order was created. This value doesn't include discounts. *)
let original_unit_price_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "originalUnitPriceSet" "MoneyBag" Field.(non_null named) sel

(** The Product object associated with this line item's variant. *)
let product (sel : ('a, Types.product) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "product" "Product" Field.named sel

(** The number of units ordered, including refunded and removed units. *)
let quantity : (int, t) Selection.t =
  Field.scalar "quantity" "Int" Field.(non_null named) Scalar.small_int

(** Whether physical shipping is required for the variant. *)
let requires_shipping : (bool, t) Selection.t =
  Field.scalar "requiresShipping" "Boolean" Field.(non_null named) Jsont.bool

(** The variant SKU number. *)
let sku : (string option, t) Selection.t =
  Field.scalar "sku" "String" Field.named Jsont.string

(** The taxes charged for the line item, including taxes charged for refunded and removed quantities.

{ul
 {- [first]: Truncate the array result to this size.}} *)
let tax_lines ?first (sel : ('a, Types.tax_line) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "taxLines" "TaxLine"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "first" "Int" Scalar.small_int first ]
    sel

(** Whether the variant is taxable. *)
let taxable : (bool, t) Selection.t =
  Field.scalar "taxable" "Boolean" Field.(non_null named) Jsont.bool

(** The title of the product at time of order creation. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The number of units not yet fulfilled. *)
let unfulfilled_quantity : (int, t) Selection.t =
  Field.scalar "unfulfilledQuantity" "Int"
    Field.(non_null named)
    Scalar.small_int

(** The Variant object associated with this line item. *)
let variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "variant" "ProductVariant" Field.named sel

(** The title of the variant at time of order creation. *)
let variant_title : (string option, t) Selection.t =
  Field.scalar "variantTitle" "String" Field.named Jsont.string

(** The name of the vendor who made the variant. *)
let vendor : (string option, t) Selection.t =
  Field.scalar "vendor" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [LineItem] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"LineItem" sel ids
