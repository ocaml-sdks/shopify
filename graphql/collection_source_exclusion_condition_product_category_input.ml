(** The input object [CollectionSourceExclusionConditionProductCategoryInput].

The input fields for an exclusion condition based on product categories. *)

open Graphql_select

type t = Types.collection_source_exclusion_condition_product_category_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the product category and the condition values.}
 {- [values]: The product category values to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ~relation
    ~(values :
       Types.collection_source_exclusion_condition_product_category_value_input
       list) ~match_type () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_exclusion_condition_product_category_relation.jsont
        relation;
      Input.field "values" (Jsont.list Input.jsont) values;
      Input.field "matchType" Collection_condition_match_type.jsont match_type;
    ]
