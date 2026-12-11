(** The input object [VariantOptionValueInput].

The input fields required to create or modify a product variant's option value. *)

open Graphql_select

type t = Types.variant_option_value_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: Specifies the product option value by ID.}
 {- [name]: Specifies the product option value by name. Case-sensitive.}
 {- [linked_metafield_value]: Metafield value associated with an option.}
 {- [option_id]: Specifies the product option by ID.}
 {- [option_name]: Specifies the product option by name.}} *)
let make ?id ?name ?linked_metafield_value ?option_id ?option_name () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "name" Jsont.string name;
      Input.opt "linkedMetafieldValue" Jsont.string linked_metafield_value;
      Input.opt "optionId" Id.jsont option_id;
      Input.opt "optionName" Jsont.string option_name;
    ]

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_name t] is [t] with [name] set to [null]. *)
let clear_name (t : t) : t = Input.clear "name" t

(** [clear_linked_metafield_value t] is [t] with [linkedMetafieldValue] set to [null]. *)
let clear_linked_metafield_value (t : t) : t =
  Input.clear "linkedMetafieldValue" t

(** [clear_option_id t] is [t] with [optionId] set to [null]. *)
let clear_option_id (t : t) : t = Input.clear "optionId" t

(** [clear_option_name t] is [t] with [optionName] set to [null]. *)
let clear_option_name (t : t) : t = Input.clear "optionName" t
