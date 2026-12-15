(** The input object [CollectionSourceInclusionConditionUpdateProductStatusInput].

The input fields for updating a condition based on product status. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_update_product_status_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_relation]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [relation]: The relationship between the product status and the condition values.}
 {- [values]: The product status values to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ?relation ?values ?match_type () : t =
  Input.make
    [
      Input.opt "relation"
        Collection_source_inclusion_condition_product_status_relation.jsont
        relation;
      Input.opt "values" (Jsont.list Product_status.jsont) values;
      Input.opt "matchType" Collection_condition_match_type.jsont match_type;
    ]

(** [clear_relation t] is [t] with the field [relation] set to [null], whatever [make] gave it. This is not the same as leaving [~relation] out of [make]: see {!make}. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_values t] is [t] with the field [values] set to [null], whatever [make] gave it. This is not the same as leaving [~values] out of [make]: see {!make}. *)
let clear_values (t : t) : t = Input.clear "values" t

(** [clear_match_type t] is [t] with the field [matchType] set to [null], whatever [make] gave it. This is not the same as leaving [~match_type] out of [make]: see {!make}. *)
let clear_match_type (t : t) : t = Input.clear "matchType" t
