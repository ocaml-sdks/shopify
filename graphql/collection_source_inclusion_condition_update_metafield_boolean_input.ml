(** The input object [CollectionSourceInclusionConditionUpdateMetafieldBooleanInput].

The input fields for updating a condition based on boolean metafield values. *)

open Graphql_select

type t =
  Types.collection_source_inclusion_condition_update_metafield_boolean_input

(** [make ()] is the input object with the fields given.

{ul
 {- [definition_id]: The ID of the metafield definition.}
 {- [relation]: The relationship between the metafield value and the condition value.}
 {- [value]: The boolean value to match against.}} *)
let make ?definition_id ?relation ?value () : t =
  Input.make
    [
      Input.opt "definitionId" Id.jsont definition_id;
      Input.opt "relation"
        Collection_source_inclusion_condition_metafield_boolean_relation.jsont
        relation;
      Input.opt "value" Jsont.bool value;
    ]

(** [clear_definition_id t] is [t] with [definitionId] set to [null]. *)
let clear_definition_id (t : t) : t = Input.clear "definitionId" t

(** [clear_relation t] is [t] with [relation] set to [null]. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_value t] is [t] with [value] set to [null]. *)
let clear_value (t : t) : t = Input.clear "value" t
