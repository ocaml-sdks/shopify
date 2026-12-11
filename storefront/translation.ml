(** The object type [Translation].

Translation represents a translation of a key-value pair. *)

open Graphql_select

type t = Types.translation

(** The key of the translation. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The value of the translation. *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string
