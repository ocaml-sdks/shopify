(** The input object [CollectionSourceInclusionConditionUpdateVariantPriceInput].

The input fields for updating a condition based on variant prices. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_update_variant_price_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the variant price and the condition value.}
 {- [value]: The variant price to match against.}} *)
let make ?relation ?value () : t =
  Input.make
    [
      Input.opt "relation"
        Collection_source_inclusion_condition_variant_price_relation.jsont
        relation;
      Input.opt "value" Input.jsont (value : Types.money_input option);
    ]

(** [clear_relation t] is [t] with [relation] set to [null]. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_value t] is [t] with [value] set to [null]. *)
let clear_value (t : t) : t = Input.clear "value" t
