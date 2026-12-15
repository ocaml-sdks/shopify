(** The input object [CollectionSourceInclusionConditionVariantCompareAtPriceInput].

The input fields for a condition based on variant compare at prices. *)

open Graphql_select

type t =
  Types.collection_source_inclusion_condition_variant_compare_at_price_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~relation () |> clear_value]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [relation]: The relationship between the variant compare at price and the condition value.}
 {- [value]: The variant compare at price to match against. Required for numeric relations and must be absent for IS_SET or IS_NOT_SET.}} *)
let make ~relation ?value () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_inclusion_condition_variant_compare_at_price_relation
        .jsont relation;
      Input.opt "value" Input.jsont (value : Types.money_input option);
    ]

(** [clear_value t] is [t] with the field [value] set to [null], whatever [make] gave it. This is not the same as leaving [~value] out of [make]: see {!make}. *)
let clear_value (t : t) : t = Input.clear "value" t
