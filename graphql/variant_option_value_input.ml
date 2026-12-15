(** The input object [VariantOptionValueInput].

The input fields required to create or modify a product variant's option value. *)

open Graphql_select

type t = Types.variant_option_value_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_name t] is [t] with the field [name] set to [null], whatever [make] gave it. This is not the same as leaving [~name] out of [make]: see {!make}. *)
let clear_name (t : t) : t = Input.clear "name" t

(** [clear_linked_metafield_value t] is [t] with the field [linkedMetafieldValue] set to [null], whatever [make] gave it. This is not the same as leaving [~linked_metafield_value] out of [make]: see {!make}. *)
let clear_linked_metafield_value (t : t) : t =
  Input.clear "linkedMetafieldValue" t

(** [clear_option_id t] is [t] with the field [optionId] set to [null], whatever [make] gave it. This is not the same as leaving [~option_id] out of [make]: see {!make}. *)
let clear_option_id (t : t) : t = Input.clear "optionId" t

(** [clear_option_name t] is [t] with the field [optionName] set to [null], whatever [make] gave it. This is not the same as leaving [~option_name] out of [make]: see {!make}. *)
let clear_option_name (t : t) : t = Input.clear "optionName" t
