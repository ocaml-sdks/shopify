(** The interface [CartDiscountAllocation].

A common interface for querying discount allocations regardless of how the discount was applied ({{:https://help.shopify.com/manual/discounts/discount-methods/automatic-discounts} automatic}, {{:https://help.shopify.com/manual/discounts/discount-methods/discount-codes} code}, or custom). Each implementation represents a different discount source.

Tracks how a discount distributes across {{:https://shopify.dev/docs/api/storefront/current/objects/CartLine} cart lines}. Each allocation includes the {{:https://shopify.dev/docs/api/storefront/current/objects/CartDiscountApplication} [CartDiscountApplication]} details, the discounted amount, and whether the discount targets line items or shipping. *)

open Graphql_select

type t = Types.cart_discount_allocation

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

(** [on_cart_automatic_discount_allocation sel] is [sel] on the objects of type [CartAutomaticDiscountAllocation], and [None] on the others. *)
let on_cart_automatic_discount_allocation
    (sel : ('a, Types.cart_automatic_discount_allocation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartAutomaticDiscountAllocation"
    [ "CartAutomaticDiscountAllocation" ]
    sel

(** [on_cart_code_discount_allocation sel] is [sel] on the objects of type [CartCodeDiscountAllocation], and [None] on the others. *)
let on_cart_code_discount_allocation
    (sel : ('a, Types.cart_code_discount_allocation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartCodeDiscountAllocation" [ "CartCodeDiscountAllocation" ] sel

(** [on_cart_custom_discount_allocation sel] is [sel] on the objects of type [CartCustomDiscountAllocation], and [None] on the others. *)
let on_cart_custom_discount_allocation
    (sel : ('a, Types.cart_custom_discount_allocation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartCustomDiscountAllocation" [ "CartCustomDiscountAllocation" ] sel
