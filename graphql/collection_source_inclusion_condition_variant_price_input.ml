(** The input object [CollectionSourceInclusionConditionVariantPriceInput].

The input fields for a condition based on variant prices. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_variant_price_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the variant price and the condition value.}
 {- [value]: The variant price to match against.}} *)
let make ~relation ~(value : Types.money_input) () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_inclusion_condition_variant_price_relation.jsont
        relation;
      Input.field "value" Input.jsont value;
    ]
