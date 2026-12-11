(** The object type [AutomaticDiscountApplication].

An {{:https://help.shopify.com/manual/discounts/discount-methods/automatic-discounts} automatic discount} applied to a cart or checkout without requiring a discount code. Implements the {{:https://shopify.dev/docs/api/storefront/current/interfaces/DiscountApplication} [DiscountApplication]} interface.

Includes the discount's title, value, and allocation details that specify how the discount amount distributes across entitled line items or shipping lines. *)

open Graphql_select

type t = Types.automatic_discount_application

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

(** The title of the application. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The value of the discount application. *)
let value (sel : ('a, Types.pricing_value) Selection.t) : ('a, t) Selection.t =
  Field.obj "value" "PricingValue" Field.(non_null named) sel
