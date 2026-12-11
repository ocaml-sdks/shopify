(** The input object [MoneyInput].

The input fields for a monetary value with currency. *)

open Graphql_select

type t = Types.money_input

(** [make ()] is the input object with the fields given.

{ul
 {- [amount]: Decimal money amount.}
 {- [currency_code]: Currency of the money.}} *)
let make ~amount ~currency_code () : t =
  Input.make
    [
      Input.field "amount" Decimal.jsont amount;
      Input.field "currencyCode" Currency_code.jsont currency_code;
    ]
