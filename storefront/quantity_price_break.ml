(** The object type [QuantityPriceBreak].

Quantity price breaks lets you offer different rates that are based on the amount of a specific variant being ordered. *)

open Graphql_select

type t = Types.quantity_price_break

(** Minimum quantity required to reach new quantity break price. *)
let minimum_quantity : (int, t) Selection.t =
  Field.scalar "minimumQuantity" "Int" Field.(non_null named) Scalar.small_int

(** The price of variant after reaching the minimum quantity. *)
let price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "price" "MoneyV2" Field.(non_null named) sel
