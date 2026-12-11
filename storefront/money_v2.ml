(** The object type [MoneyV2].

A precise monetary value with its associated currency. Combines a decimal amount with a three-letter {{:https://shopify.dev/docs/api/storefront/current/enums/CurrencyCode} [CurrencyCode]} to express prices, costs, and other financial values. For example, 12.99 USD. *)

open Graphql_select

type t = Types.money_v2

(** Decimal money amount. *)
let amount : (Types.decimal, t) Selection.t =
  Field.scalar "amount" "Decimal" Field.(non_null named) Decimal.jsont

(** Currency of the money. *)
let currency_code : (Types.currency_code, t) Selection.t =
  Field.scalar "currencyCode" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont
