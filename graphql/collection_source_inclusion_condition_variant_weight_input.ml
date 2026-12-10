(** The input object [CollectionSourceInclusionConditionVariantWeightInput].

The input fields for a condition based on variant weights. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_variant_weight_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the variant weight and the condition value.}
 {- [value]: The variant weight to match against.}} *)
let make ~relation ~(value : Types.weight_input) () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_inclusion_condition_variant_weight_relation.jsont
        relation;
      Input.field "value" Input.jsont value;
    ]
