(** The input object [CollectionSourceExclusionConditionProductVendorInput].

The input fields for an exclusion condition based on product vendors. *)

open Graphql_select

type t = Types.collection_source_exclusion_condition_product_vendor_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the product vendor and the condition values.}
 {- [values]: The product vendor values to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ~relation ~values ~match_type () : t =
  Input.make
    [
      Input.field "relation"
        Collection_source_exclusion_condition_product_vendor_relation.jsont
        relation;
      Input.field "values" (Jsont.list Jsont.string) values;
      Input.field "matchType" Collection_condition_match_type.jsont match_type;
    ]
