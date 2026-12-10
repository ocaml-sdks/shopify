(** The input object [CollectionSourceInclusionConditionProductTitleInput].

The input fields for a condition based on product titles. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_product_title_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the product title and the condition values.}
 {- [values]: The title values to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ~relation ~values ~match_type () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_inclusion_condition_product_title_relation.jsont
        relation;
      Input.field "values" (Jsont.list Jsont.string) values;
      Input.field "matchType" Collection_condition_match_type.jsont match_type;
    ]
