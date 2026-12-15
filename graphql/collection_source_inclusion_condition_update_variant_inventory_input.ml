(** The input object [CollectionSourceInclusionConditionUpdateVariantInventoryInput].

The input fields for updating a condition based on variant inventory quantities. *)

open Graphql_select

type t =
  Types.collection_source_inclusion_condition_update_variant_inventory_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_relation]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [relation]: The relationship between the variant inventory and the condition value.}
 {- [value]: The variant inventory quantity to match against.}} *)
let make ?relation ?value () : t =
  Input.make
    [
      Input.opt "relation"
        Collection_source_inclusion_condition_variant_inventory_relation.jsont
        relation;
      Input.opt "value" Scalar.small_int value;
    ]

(** [clear_relation t] is [t] with the field [relation] set to [null], whatever [make] gave it. This is not the same as leaving [~relation] out of [make]: see {!make}. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_value t] is [t] with the field [value] set to [null], whatever [make] gave it. This is not the same as leaving [~value] out of [make]: see {!make}. *)
let clear_value (t : t) : t = Input.clear "value" t
