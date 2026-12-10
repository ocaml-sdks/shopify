(** The input object [CollectionSourceInclusionConditionVariantInventoryInput].

The input fields for a condition based on variant inventory quantities. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_variant_inventory_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the variant inventory and the condition value.}
 {- [value]: The variant inventory quantity to match against.}} *)
let make ~relation ~value () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_inclusion_condition_variant_inventory_relation.jsont
        relation;
      Input.field "value" Scalar.small_int value;
    ]
