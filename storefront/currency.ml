(** The object type [Currency].

A currency. *)

open Graphql_select

type t = Types.currency

(** The ISO code of the currency. *)
let iso_code : (Types.currency_code, t) Selection.t =
  Field.scalar "isoCode" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont

(** The name of the currency. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The symbol of the currency. *)
let symbol : (string, t) Selection.t =
  Field.scalar "symbol" "String" Field.(non_null named) Jsont.string
