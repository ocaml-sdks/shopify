(** The object type [FulfillmentOrderLineItem].

Associates an order line item with the quantities that require fulfillment as part of a fulfillment order. Each Fulfillment Order Line Item object tracks the total quantity to fulfill and the remaining quantity yet to be fulfilled, along with details about the line item being fulfilled and pricing information.

The line item provides additional fulfillment data including whether the item requires shipping. Financial summaries show pricing details with discounts applied, while warning messages alert merchants to any issues that might affect fulfillment. *)

open Graphql_select

type t = Types.fulfillment_order_line_item

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The associated order line item. *)
let line_item (sel : ('a, Types.line_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "lineItem" "LineItem" Field.(non_null named) sel

(** The title of the product. *)
let product_title : (string, t) Selection.t =
  Field.scalar "productTitle" "String" Field.(non_null named) Jsont.string

(** The number of units remaining to be fulfilled. *)
let remaining_quantity : (int, t) Selection.t =
  Field.scalar "remainingQuantity" "Int" Field.(non_null named) Scalar.small_int

(** The variant SKU number. *)
let sku : (string option, t) Selection.t =
  Field.scalar "sku" "String" Field.named Jsont.string

(** The total number of units to be fulfilled. *)
let total_quantity : (int, t) Selection.t =
  Field.scalar "totalQuantity" "Int" Field.(non_null named) Scalar.small_int

(** The product variant associated to the fulfillment order line item. *)
let variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "variant" "ProductVariant" Field.named sel

(** The name of the variant. *)
let variant_title : (string option, t) Selection.t =
  Field.scalar "variantTitle" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [FulfillmentOrderLineItem] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"FulfillmentOrderLineItem" sel ids
