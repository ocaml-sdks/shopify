(** The input object [CollectionSourceInclusionConditionUpdateVariantCompareAtPriceInput].

The input fields for updating a condition based on variant compare at prices. *)

open Graphql_select

type t =
  Types
  .collection_source_inclusion_condition_update_variant_compare_at_price_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the variant compare at price and the condition value.}
 {- [value]: The variant compare at price to match against. Required for numeric relations and must be absent for IS_SET or IS_NOT_SET.}} *)
let make ?relation ?value () : t =
  Input.make
    [
      Input.opt "relation"
        Collection_source_inclusion_condition_variant_compare_at_price_relation
        .jsont relation;
      Input.opt "value" Input.jsont (value : Types.money_input option);
    ]

(** [clear_relation t] is [t] with [relation] set to [null]. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_value t] is [t] with [value] set to [null]. *)
let clear_value (t : t) : t = Input.clear "value" t
