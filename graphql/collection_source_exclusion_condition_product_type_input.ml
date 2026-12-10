(** The input object [CollectionSourceExclusionConditionProductTypeInput].

The input fields for an exclusion condition based on product types. *)

open Graphql_select

type t = Types.collection_source_exclusion_condition_product_type_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the product type and the condition values.}
 {- [values]: The product type values to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ~relation ~values ~match_type () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_exclusion_condition_product_type_relation.jsont
        relation;
      Input.field "values" (Jsont.list Jsont.string) values;
      Input.field "matchType" Collection_condition_match_type.jsont match_type;
    ]
