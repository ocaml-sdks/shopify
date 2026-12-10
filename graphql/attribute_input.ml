(** The input object [AttributeInput].

The input fields for an attribute. *)

open Graphql_select

type t = Types.attribute_input

(** [make ()] is the input object with the fields given.

{ul
 {- [key]: Key or name of the attribute.}
 {- [value]: Value of the attribute.}} *)
let make ~key ~value () : t =
  Input.make
    [
      Input.field "key" Jsont.string key; Input.field "value" Jsont.string value;
    ]
