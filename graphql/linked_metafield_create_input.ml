(** The input object [LinkedMetafieldCreateInput].

The input fields required to link a product option to a metafield. *)

open Graphql_select

type t = Types.linked_metafield_create_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~namespace ~key () |> clear_values]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [namespace]: The namespace of the metafield this option is linked to.}
 {- [key]: The key of the metafield this option is linked to.}
 {- [values]: Values associated with the option.}} *)
let make ~namespace ~key ?values () : t =
  Input.make
    [
      Input.field "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
      Input.opt "values" (Jsont.list Jsont.string) values;
    ]

(** [clear_values t] is [t] with the field [values] set to [null], whatever [make] gave it. This is not the same as leaving [~values] out of [make]: see {!make}. *)
let clear_values (t : t) : t = Input.clear "values" t
