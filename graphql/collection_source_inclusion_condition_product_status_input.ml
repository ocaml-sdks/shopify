(** The input object [CollectionSourceInclusionConditionProductStatusInput].

The input fields for a condition based on product status. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_product_status_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the product status and the condition values.}
 {- [values]: The product status values to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ~relation ~values ~match_type () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_inclusion_condition_product_status_relation.jsont
        relation;
      Input.field "values" (Jsont.list Product_status.jsont) values;
      Input.field "matchType" Collection_condition_match_type.jsont match_type;
    ]
