(** The input object [OptionCreateInput].

The input fields for creating a product option. *)

open Graphql_select

type t = Types.option_create_input

(** [make ()] is the input object with the fields given.

{ul
 {- [name]: Name of the option.}
 {- [position]: Position of the option.}
 {- [values]: Values associated with the option.}
 {- [linked_metafield]: Specifies the metafield the option is linked to.}} *)
let make ?name ?position ?values ?linked_metafield () : t =
  Input.make
    [
      Input.opt "name" Jsont.string name;
      Input.opt "position" Scalar.small_int position;
      Input.opt "values" (Jsont.list Input.jsont)
        (values : Types.option_value_create_input list option);
      Input.opt "linkedMetafield" Input.jsont
        (linked_metafield : Types.linked_metafield_create_input option);
    ]

(** [clear_name t] is [t] with [name] set to [null]. *)
let clear_name (t : t) : t = Input.clear "name" t

(** [clear_position t] is [t] with [position] set to [null]. *)
let clear_position (t : t) : t = Input.clear "position" t

(** [clear_values t] is [t] with [values] set to [null]. *)
let clear_values (t : t) : t = Input.clear "values" t

(** [clear_linked_metafield t] is [t] with [linkedMetafield] set to [null]. *)
let clear_linked_metafield (t : t) : t = Input.clear "linkedMetafield" t
