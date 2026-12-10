(** The input object [CollectionSourceExclusionConditionUpdateProductVendorInput].

The input fields for updating an exclusion condition based on product vendors. *)

open Graphql_select

type t = Types.collection_source_exclusion_condition_update_product_vendor_input

(** [make ()] is the input object with the fields given.

{ul
 {- [relation]: The relationship between the product vendor and the condition values.}
 {- [values]: The product vendor values to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ?relation ?values ?match_type () : t =
  Input.make
    [
      Input.opt "relation"
        Collection_source_exclusion_condition_product_vendor_relation.jsont
        relation;
      Input.opt "values" (Jsont.list Jsont.string) values;
      Input.opt "matchType" Collection_condition_match_type.jsont match_type;
    ]

(** [clear_relation t] is [t] with [relation] set to [null]. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_values t] is [t] with [values] set to [null]. *)
let clear_values (t : t) : t = Input.clear "values" t

(** [clear_match_type t] is [t] with [matchType] set to [null]. *)
let clear_match_type (t : t) : t = Input.clear "matchType" t
