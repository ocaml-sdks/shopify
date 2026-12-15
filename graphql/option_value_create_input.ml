(** The input object [OptionValueCreateInput].

The input fields required to create a product option value. *)

open Graphql_select

type t = Types.option_value_create_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_name]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [name]: Value associated with an option. Case-sensitive.}
 {- [linked_metafield_value]: Metafield value associated with an option.}} *)
let make ?name ?linked_metafield_value () : t =
  Input.make
    [
      Input.opt "name" Jsont.string name;
      Input.opt "linkedMetafieldValue" Jsont.string linked_metafield_value;
    ]

(** [clear_name t] is [t] with the field [name] set to [null], whatever [make] gave it. This is not the same as leaving [~name] out of [make]: see {!make}. *)
let clear_name (t : t) : t = Input.clear "name" t

(** [clear_linked_metafield_value t] is [t] with the field [linkedMetafieldValue] set to [null], whatever [make] gave it. This is not the same as leaving [~linked_metafield_value] out of [make]: see {!make}. *)
let clear_linked_metafield_value (t : t) : t =
  Input.clear "linkedMetafieldValue" t
