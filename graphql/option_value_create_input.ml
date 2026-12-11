(** The input object [OptionValueCreateInput].

The input fields required to create a product option value. *)

open Graphql_select

type t = Types.option_value_create_input

(** [make ()] is the input object with the fields given.

{ul
 {- [name]: Value associated with an option. Case-sensitive.}
 {- [linked_metafield_value]: Metafield value associated with an option.}} *)
let make ?name ?linked_metafield_value () : t =
  Input.make
    [
      Input.opt "name" Jsont.string name;
      Input.opt "linkedMetafieldValue" Jsont.string linked_metafield_value;
    ]

(** [clear_name t] is [t] with [name] set to [null]. *)
let clear_name (t : t) : t = Input.clear "name" t

(** [clear_linked_metafield_value t] is [t] with [linkedMetafieldValue] set to [null]. *)
let clear_linked_metafield_value (t : t) : t =
  Input.clear "linkedMetafieldValue" t
