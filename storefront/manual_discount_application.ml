(** The object type [ManualDiscountApplication].

A discount created manually by a merchant, as opposed to {{:https://help.shopify.com/manual/discounts/discount-methods/automatic-discounts} automatic discounts} or {{:https://help.shopify.com/manual/discounts/discount-methods/discount-codes} discount codes}. Implements the {{:https://shopify.dev/docs/api/storefront/current/interfaces/DiscountApplication} [DiscountApplication]} interface and includes a title, optional description, and the discount value as either a fixed amount or percentage. *)

open Graphql_select

type t = Types.manual_discount_application

(** The method by which the discount's value is allocated to its entitled items. *)
let allocation_method :
    (Types.discount_application_allocation_method, t) Selection.t =
  Field.scalar "allocationMethod" "DiscountApplicationAllocationMethod"
    Field.(non_null named)
    Discount_application_allocation_method.jsont

(** The description of the application. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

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
