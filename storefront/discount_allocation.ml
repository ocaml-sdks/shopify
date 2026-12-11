(** The object type [DiscountAllocation].

The calculated discount amount applied to a line item or shipping line. While a {{:https://shopify.dev/docs/api/storefront/current/interfaces/DiscountApplication} [DiscountApplication]} captures the discount's rules and intentions, the allocation shows how much was actually deducted.

Each allocation includes the discounted amount and a reference to the originating discount application. *)

open Graphql_select

type t = Types.discount_allocation

(** Amount of discount allocated. *)
let allocated_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "allocatedAmount" "MoneyV2" Field.(non_null named) sel

(** The discount this allocated amount originated from. *)
let discount_application (sel : ('a, Types.discount_application) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "discountApplication" "DiscountApplication"
    Field.(non_null named)
    sel
