(** The input object [LinkedMetafieldCreateInput].

The input fields required to link a product option to a metafield. *)

open Graphql_select

type t = Types.linked_metafield_create_input

(** [make ()] is the input object with the fields given.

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

(** [clear_values t] is [t] with [values] set to [null]. *)
let clear_values (t : t) : t = Input.clear "values" t
