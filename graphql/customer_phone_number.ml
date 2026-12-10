(** The object type [CustomerPhoneNumber].

A phone number. *)

open Graphql_select

type t = Types.customer_phone_number

(** A customer's phone number. *)
let phone_number : (string, t) Selection.t =
  Field.scalar "phoneNumber" "String" Field.(non_null named) Jsont.string
