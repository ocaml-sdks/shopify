(** The input object [CollectionSourceInclusionConditionMetafieldMetaobjectListInput].

The input fields for a condition based on metaobject list reference metafield values. *)

open Graphql_select

type t =
  Types.collection_source_inclusion_condition_metafield_metaobject_list_input

(** [make ()] is the input object with the fields given.

{ul
 {- [definition_id]: The ID of the metafield definition.}
 {- [relation]: The relationship between the metafield value and the condition values.}
 {- [values]: The metaobject IDs to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ~definition_id ~relation ~values ~match_type () : t =
  Input.make
    [
      Input.field "definitionId" Id.jsont definition_id;
      Input.field "relation"
        Collection_source_inclusion_condition_metafield_metaobject_list_relation
        .jsont relation;
      Input.field "values" (Jsont.list Id.jsont) values;
      Input.field "matchType" Collection_condition_match_type.jsont match_type;
    ]
