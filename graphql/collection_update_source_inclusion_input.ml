(** The input object [CollectionUpdateSourceInclusionInput].

The input fields for updating inclusion rules for a collection source. *)

open Graphql_select

type t = Types.collection_update_source_inclusion_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_match_type]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [match_type]: Whether products must match all or any of the conditions.}
 {- [conditions_to_create]: The conditions to create for the source.}
 {- [conditions_to_delete]: The IDs of the conditions to delete from the source.}
 {- [conditions_to_update]: The conditions to update for the source.}
 {- [selections_to_add]: The product selections to add to the source.}
 {- [selections_to_remove]: The product selections to remove from the source. For sources that target variants, omitting variant IDs will remove all for the product.}} *)
let make ?match_type ?conditions_to_create ?conditions_to_delete
    ?conditions_to_update ?selections_to_add ?selections_to_remove () : t =
  Input.make
    [
      Input.opt "matchType" Collection_condition_match_type.jsont match_type;
      Input.opt "conditionsToCreate" (Jsont.list Input.jsont)
        (conditions_to_create
          : Types.collection_source_inclusion_condition_input list option);
      Input.opt "conditionsToDelete" (Jsont.list Id.jsont) conditions_to_delete;
      Input.opt "conditionsToUpdate" (Jsont.list Input.jsont)
        (conditions_to_update
          : Types.collection_update_source_inclusion_condition_input list option);
      Input.opt "selectionsToAdd" (Jsont.list Input.jsont)
        (selections_to_add
          : Types.collection_inclusion_product_selection_input list option);
      Input.opt "selectionsToRemove" (Jsont.list Input.jsont)
        (selections_to_remove
          : Types.collection_inclusion_product_selection_input list option);
    ]

(** [clear_match_type t] is [t] with the field [matchType] set to [null], whatever [make] gave it. This is not the same as leaving [~match_type] out of [make]: see {!make}. *)
let clear_match_type (t : t) : t = Input.clear "matchType" t

(** [clear_conditions_to_create t] is [t] with the field [conditionsToCreate] set to [null], whatever [make] gave it. This is not the same as leaving [~conditions_to_create] out of [make]: see {!make}. *)
let clear_conditions_to_create (t : t) : t = Input.clear "conditionsToCreate" t

(** [clear_conditions_to_delete t] is [t] with the field [conditionsToDelete] set to [null], whatever [make] gave it. This is not the same as leaving [~conditions_to_delete] out of [make]: see {!make}. *)
let clear_conditions_to_delete (t : t) : t = Input.clear "conditionsToDelete" t

(** [clear_conditions_to_update t] is [t] with the field [conditionsToUpdate] set to [null], whatever [make] gave it. This is not the same as leaving [~conditions_to_update] out of [make]: see {!make}. *)
let clear_conditions_to_update (t : t) : t = Input.clear "conditionsToUpdate" t

(** [clear_selections_to_add t] is [t] with the field [selectionsToAdd] set to [null], whatever [make] gave it. This is not the same as leaving [~selections_to_add] out of [make]: see {!make}. *)
let clear_selections_to_add (t : t) : t = Input.clear "selectionsToAdd" t

(** [clear_selections_to_remove t] is [t] with the field [selectionsToRemove] set to [null], whatever [make] gave it. This is not the same as leaving [~selections_to_remove] out of [make]: see {!make}. *)
let clear_selections_to_remove (t : t) : t = Input.clear "selectionsToRemove" t
