(** The object type [CartLineEstimatedCost].

The estimated cost of the merchandise line that the buyer will pay at checkout. *)

open Graphql_select

type t = Types.cart_line_estimated_cost

(** The amount of the merchandise line. *)
let amount (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "amount" "MoneyV2" Field.(non_null named) sel

(** The compare at amount of the merchandise line. *)
let compare_at_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "compareAtAmount" "MoneyV2" Field.named sel

(** The estimated cost of the merchandise line before discounts. *)
let subtotal_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "subtotalAmount" "MoneyV2" Field.(non_null named) sel

(** The estimated total cost of the merchandise line. *)
let total_amount (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "totalAmount" "MoneyV2" Field.(non_null named) sel
