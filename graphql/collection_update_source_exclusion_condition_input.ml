(** The input object [CollectionUpdateSourceExclusionConditionInput].

The input fields for updating an exclusion condition in a collection source. *)

open Graphql_select

type t = Types.collection_update_source_exclusion_condition_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the exclusion condition to update.}
 {- [condition]: The updated exclusion condition.}} *)
let make ~id
    ~(condition : Types.collection_source_exclusion_condition_update_input) () :
    t =
  Input.make
    [
      Input.field "id" Id.jsont id;
      Input.field "condition" Input.jsont condition;
    ]
