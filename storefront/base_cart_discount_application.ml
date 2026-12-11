(** The interface [BaseCartDiscountApplication].

Captures the intent of a discount source at the time it was applied to a cart. This includes the discount value, how it's allocated across entitled items, and which line types it targets.

The actual discounted amounts on specific cart lines are represented by {{:https://shopify.dev/docs/api/storefront/current/interfaces/CartDiscountAllocation} [CartDiscountAllocation]} objects, which reference this application. *)

open Graphql_select

type t = Types.base_cart_discount_application

(** The method by which the discount's value is allocated to its entitled items. *)
let allocation_method :
    (Types.discount_application_allocation_method, t) Selection.t =
  Field.scalar "allocationMethod" "DiscountApplicationAllocationMethod"
    Field.(non_null named)
    Discount_application_allocation_method.jsont

(** Which lines of targetType that the discount is allocated over. *)
let target_selection :
    (Types.discount_application_target_selection, t) Selection.t =
  Field.scalar "targetSelection" "DiscountApplicationTargetSelection"
    Field.(non_null named)
    Discount_application_target_selection.jsont

(** The type of line that the discount is applicable towards. *)
let target_type : (Types.discount_application_target_type, t) Selection.t =
  Field.scalar "targetType" "DiscountApplicationTargetType"
    Field.(non_null named)
    Discount_application_target_type.jsont

(** The total amount allocated by this discount application across all entitled items. *)
let total_allocated_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "totalAllocatedAmount" "MoneyV2" Field.(non_null named) sel

(** The value of the discount application. *)
let value (sel : ('a, Types.pricing_value) Selection.t) : ('a, t) Selection.t =
  Field.obj "value" "PricingValue" Field.(non_null named) sel

(** [on_cart_automatic_discount_application sel] is [sel] on the objects of type [CartAutomaticDiscountApplication], and [None] on the others. *)
let on_cart_automatic_discount_application
    (sel : ('a, Types.cart_automatic_discount_application) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartAutomaticDiscountApplication"
    [ "CartAutomaticDiscountApplication" ]
    sel

(** [on_cart_code_discount_application sel] is [sel] on the objects of type [CartCodeDiscountApplication], and [None] on the others. *)
let on_cart_code_discount_application
    (sel : ('a, Types.cart_code_discount_application) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartCodeDiscountApplication" [ "CartCodeDiscountApplication" ] sel

(** [on_cart_custom_discount_application sel] is [sel] on the objects of type [CartCustomDiscountApplication], and [None] on the others. *)
let on_cart_custom_discount_application
    (sel : ('a, Types.cart_custom_discount_application) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartCustomDiscountApplication"
    [ "CartCustomDiscountApplication" ]
    sel
