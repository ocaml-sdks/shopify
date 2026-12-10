(** The input object [CollectionUpdateSourceInclusionConditionInput].

The input fields for updating a condition in a collection source. *)

open Graphql_select

type t = Types.collection_update_source_inclusion_condition_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the condition to update.}
 {- [condition]: The updated condition.}} *)
let make ~id
    ~(condition : Types.collection_source_inclusion_condition_update_input) () :
    t =
  Input.make
    [
      Input.field "id" Id.jsont id;
      Input.field "condition" Input.jsont condition;
    ]
