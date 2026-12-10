(** The input object [CollectionSourceInclusionConditionUpdateMetafieldMetaobjectListInput].

The input fields for updating a condition based on metaobject list reference metafield values. *)

open Graphql_select

type t =
  Types
  .collection_source_inclusion_condition_update_metafield_metaobject_list_input

(** [make ()] is the input object with the fields given.

{ul
 {- [definition_id]: The ID of the metafield definition.}
 {- [relation]: The relationship between the metafield value and the condition values.}
 {- [values]: The metaobject IDs to match against.}
 {- [match_type]: Whether to match any or all of the values.}} *)
let make ?definition_id ?relation ?values ?match_type () : t =
  Input.make
    [
      Input.opt "definitionId" Id.jsont definition_id;
      Input.opt "relation"
        Collection_source_inclusion_condition_metafield_metaobject_list_relation
        .jsont relation;
      Input.opt "values" (Jsont.list Id.jsont) values;
      Input.opt "matchType" Collection_condition_match_type.jsont match_type;
    ]

(** [clear_definition_id t] is [t] with [definitionId] set to [null]. *)
let clear_definition_id (t : t) : t = Input.clear "definitionId" t

(** [clear_relation t] is [t] with [relation] set to [null]. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_values t] is [t] with [values] set to [null]. *)
let clear_values (t : t) : t = Input.clear "values" t

(** [clear_match_type t] is [t] with [matchType] set to [null]. *)
let clear_match_type (t : t) : t = Input.clear "matchType" t
