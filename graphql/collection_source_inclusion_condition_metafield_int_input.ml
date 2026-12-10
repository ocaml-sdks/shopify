(** The input object [CollectionSourceInclusionConditionMetafieldIntInput].

The input fields for a condition based on integer metafield values. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_metafield_int_input

(** [make ()] is the input object with the fields given.

{ul
 {- [definition_id]: The ID of the metafield definition.}
 {- [relation]: The relationship between the metafield value and the condition value.}
 {- [value]: The integer value to match against, as a string.}} *)
let make ~definition_id ~relation ~value () : t =
  Input.make
    [
      Input.field "definitionId" Id.jsont definition_id;
      Input.field "relation"
        Collection_source_inclusion_condition_metafield_int_relation.jsont
        relation;
      Input.field "value" Jsont.string value;
    ]
