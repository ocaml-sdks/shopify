(** The input object [CollectionSourceInclusionConditionUpdateMetafieldMetaobjectListInput].

The input fields for updating a condition based on metaobject list reference metafield values. *)

open Graphql_select

type t =
  Types
  .collection_source_inclusion_condition_update_metafield_metaobject_list_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_definition_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_definition_id t] is [t] with the field [definitionId] set to [null], whatever [make] gave it. This is not the same as leaving [~definition_id] out of [make]: see {!make}. *)
let clear_definition_id (t : t) : t = Input.clear "definitionId" t

(** [clear_relation t] is [t] with the field [relation] set to [null], whatever [make] gave it. This is not the same as leaving [~relation] out of [make]: see {!make}. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_values t] is [t] with the field [values] set to [null], whatever [make] gave it. This is not the same as leaving [~values] out of [make]: see {!make}. *)
let clear_values (t : t) : t = Input.clear "values" t

(** [clear_match_type t] is [t] with the field [matchType] set to [null], whatever [make] gave it. This is not the same as leaving [~match_type] out of [make]: see {!make}. *)
let clear_match_type (t : t) : t = Input.clear "matchType" t
