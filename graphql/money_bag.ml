(** The object type [MoneyBag].

A collection of monetary values in their respective currencies. Used throughout the API for multi-currency pricing and transactions, when an amount in the shop's currency is converted to the customer's currency of choice. The [presentmentMoney] field contains the amount in the customer's selected currency. The [shopMoney] field contains the equivalent in the shop's base currency. *)

open Graphql_select

type t = Types.money_bag

(** Amount in presentment currency. *)
let presentment_money (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "presentmentMoney" "MoneyV2" Field.(non_null named) sel

(** Amount in shop currency. *)
let shop_money (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "shopMoney" "MoneyV2" Field.(non_null named) sel
