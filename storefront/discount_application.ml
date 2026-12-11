(** The interface [DiscountApplication].

Captures the intent of a discount at the time it was applied. Each implementation represents a different discount source, such as {{:https://help.shopify.com/manual/discounts/discount-methods/automatic-discounts} automatic discounts}, {{:https://help.shopify.com/manual/discounts/discount-methods/discount-codes} discount codes}, and manual discounts.

The actual discounted amount on a line item or shipping line is represented by the {{:https://shopify.dev/docs/api/storefront/current/objects/DiscountAllocation} [DiscountAllocation]} object, which references the discount application it originated from. *)

open Graphql_select

type t = Types.discount_application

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

(** The value of the discount application. *)
let value (sel : ('a, Types.pricing_value) Selection.t) : ('a, t) Selection.t =
  Field.obj "value" "PricingValue" Field.(non_null named) sel

(** [on_automatic_discount_application sel] is [sel] on the objects of type [AutomaticDiscountApplication], and [None] on the others. *)
let on_automatic_discount_application
    (sel : ('a, Types.automatic_discount_application) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AutomaticDiscountApplication" [ "AutomaticDiscountApplication" ] sel

(** [on_discount_code_application sel] is [sel] on the objects of type [DiscountCodeApplication], and [None] on the others. *)
let on_discount_code_application
    (sel : ('a, Types.discount_code_application) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscountCodeApplication" [ "DiscountCodeApplication" ] sel

(** [on_manual_discount_application sel] is [sel] on the objects of type [ManualDiscountApplication], and [None] on the others. *)
let on_manual_discount_application
    (sel : ('a, Types.manual_discount_application) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ManualDiscountApplication" [ "ManualDiscountApplication" ] sel

(** [on_script_discount_application sel] is [sel] on the objects of type [ScriptDiscountApplication], and [None] on the others. *)
let on_script_discount_application
    (sel : ('a, Types.script_discount_application) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ScriptDiscountApplication" [ "ScriptDiscountApplication" ] sel
