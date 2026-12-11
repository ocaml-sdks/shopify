(** The object type [OrderLineItem].

Represents a single line in an order. There is one line item for each distinct product variant. *)

open Graphql_select

type t = Types.order_line_item

(** The number of entries associated to the line item minus the items that have been removed. *)
let current_quantity : (int, t) Selection.t =
  Field.scalar "currentQuantity" "Int" Field.(non_null named) Scalar.small_int

(** List of custom attributes associated to the line item. *)
let custom_attributes (sel : ('a, Types.attribute) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "customAttributes" "Attribute"
    Field.(non_null (list (non_null named)))
    sel

(** The discounts that have been allocated onto the order line item by discount applications. *)
let discount_allocations (sel : ('a, Types.discount_allocation) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "discountAllocations" "DiscountAllocation"
    Field.(non_null (list (non_null named)))
    sel

(** The total price of the line item, including discounts, and displayed in the presentment currency. *)
let discounted_total_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "discountedTotalPrice" "MoneyV2" Field.(non_null named) sel

(** The total price of the line item, not including any discounts. The total price is calculated using the original unit price multiplied by the quantity, and it's displayed in the presentment currency. *)
let original_total_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "originalTotalPrice" "MoneyV2" Field.(non_null named) sel

(** The number of products variants associated to the line item. *)
let quantity : (int, t) Selection.t =
  Field.scalar "quantity" "Int" Field.(non_null named) Scalar.small_int

(** The title of the product combined with title of the variant. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The product variant object associated to the line item. *)
let variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "variant" "ProductVariant" Field.named sel
