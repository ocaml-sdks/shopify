(** The input object [LocalizedFieldInput].

The input fields for a LocalizedFieldInput. *)

open Graphql_select

type t = Types.localized_field_input

(** [make ()] is the input object with the fields given.

{ul
 {- [key]: The key for the localized field.}
 {- [value]: The localized field value.}} *)
let make ~key ~value () : t =
  Input.make
    [
      Input.field "key" Localized_field_key.jsont key;
      Input.field "value" Jsont.string value;
    ]
