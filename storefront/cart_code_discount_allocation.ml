(** The object type [CartCodeDiscountAllocation].

A discount allocation applied to a cart line when a customer enters a {{:https://help.shopify.com/manual/discounts/discount-methods/discount-codes} discount code}. *)

open Graphql_select

type t = Types.cart_code_discount_allocation

(** The code used to apply the discount. *)
let code : (string, t) Selection.t =
  Field.scalar "code" "String" Field.(non_null named) Jsont.string

include (
  struct
    let discount_application
        (sel : ('a, Types.cart_discount_application) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "discountApplication" "CartDiscountApplication"
        Field.(non_null named)
        sel
  end :
    sig
      val discount_application :
        ('a, Types.cart_discount_application) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `sourceDiscountApplication` instead."]
      (** The discount that have been applied on the cart line. *)
    end)

(** The discounted amount that has been applied to the cart line. *)
let discounted_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "discountedAmount" "MoneyV2" Field.(non_null named) sel

(** The discount application that created this allocation, with corrected value semantics. *)
let source_discount_application
    (sel : ('a, Types.base_cart_discount_application) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sourceDiscountApplication" "BaseCartDiscountApplication"
    Field.(non_null named)
    sel

(** The type of line that the discount is applicable towards. *)
let target_type : (Types.discount_application_target_type, t) Selection.t =
  Field.scalar "targetType" "DiscountApplicationTargetType"
    Field.(non_null named)
    Discount_application_target_type.jsont
