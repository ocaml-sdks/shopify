(** The object type [MoneyV2].

A precise monetary value and its associated currency. Combines a decimal amount with a three-letter currency code to express prices, costs, and other financial values throughout the API. For example, 12.99 USD. *)

open Graphql_select

type t = Types.money_v2

(** A monetary value in decimal format, allowing for precise representation of cents or fractional currency. For example, 12.99. *)
let amount : (Types.decimal, t) Selection.t =
  Field.scalar "amount" "Decimal" Field.(non_null named) Decimal.jsont

(** The three-letter currency code that represents a world currency used in a store. Currency codes include {{:https://en.wikipedia.org/wiki/ISO_4217} standard ISO 4217 codes}, legacy codes, and non-standard codes. For example, USD. *)
let currency_code : (Types.currency_code, t) Selection.t =
  Field.scalar "currencyCode" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont
