(** The input object [CollectionSourceInclusionConditionMetafieldMetaobjectInput].

The input fields for a condition based on single metaobject reference metafield values. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_metafield_metaobject_input

(** [make ()] is the input object with the fields given.

{ul
 {- [definition_id]: The ID of the metafield definition.}
 {- [relation]: The relationship between the metafield value and the condition value.}
 {- [value]: The metaobject ID to match against.}} *)
let make ~definition_id ~relation ~value () : t =
  Input.make
    [
      Input.field "definitionId" Id.jsont definition_id;
      Input.field "relation"
        Collection_source_inclusion_condition_metafield_metaobject_relation
        .jsont relation;
      Input.field "value" Id.jsont value;
    ]
