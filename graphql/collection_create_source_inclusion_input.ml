(** The input object [CollectionCreateSourceInclusionInput].

The input fields for creating inclusion rules for a collection source. *)

open Graphql_select

type t = Types.collection_create_source_inclusion_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_match_type]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [match_type]: Whether products must match all or any of the conditions.}
 {- [conditions]: The conditions that products must match to be included in the collection.}
 {- [selections]: The products to explicitly include in the collection.}} *)
let make ?match_type ?conditions ?selections () : t =
  Input.make
    [
      Input.opt "matchType" Collection_condition_match_type.jsont match_type;
      Input.opt "conditions" (Jsont.list Input.jsont)
        (conditions
          : Types.collection_source_inclusion_condition_input list option);
      Input.opt "selections" (Jsont.list Input.jsont)
        (selections
          : Types.collection_inclusion_product_selection_input list option);
    ]

(** [clear_match_type t] is [t] with the field [matchType] set to [null], whatever [make] gave it. This is not the same as leaving [~match_type] out of [make]: see {!make}. *)
let clear_match_type (t : t) : t = Input.clear "matchType" t

(** [clear_conditions t] is [t] with the field [conditions] set to [null], whatever [make] gave it. This is not the same as leaving [~conditions] out of [make]: see {!make}. *)
let clear_conditions (t : t) : t = Input.clear "conditions" t

(** [clear_selections t] is [t] with the field [selections] set to [null], whatever [make] gave it. This is not the same as leaving [~selections] out of [make]: see {!make}. *)
let clear_selections (t : t) : t = Input.clear "selections" t
