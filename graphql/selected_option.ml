(** The object type [SelectedOption].

Properties used by customers to select a product variant. Products can have multiple options, like different sizes or colors. *)

open Graphql_select

type t = Types.selected_option

(** The product option’s name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The product option’s value. Case-sensitive. *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string
