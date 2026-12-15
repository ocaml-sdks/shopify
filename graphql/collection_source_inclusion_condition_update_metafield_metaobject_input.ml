(** The input object [CollectionSourceInclusionConditionUpdateMetafieldMetaobjectInput].

The input fields for updating a condition based on single metaobject reference metafield values. *)

open Graphql_select

type t =
  Types.collection_source_inclusion_condition_update_metafield_metaobject_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_definition_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [definition_id]: The ID of the metafield definition.}
 {- [relation]: The relationship between the metafield value and the condition value.}
 {- [value]: The metaobject ID to match against.}} *)
let make ?definition_id ?relation ?value () : t =
  Input.make
    [
      Input.opt "definitionId" Id.jsont definition_id;
      Input.opt "relation"
        Collection_source_inclusion_condition_metafield_metaobject_relation
        .jsont relation;
      Input.opt "value" Id.jsont value;
    ]

(** [clear_definition_id t] is [t] with the field [definitionId] set to [null], whatever [make] gave it. This is not the same as leaving [~definition_id] out of [make]: see {!make}. *)
let clear_definition_id (t : t) : t = Input.clear "definitionId" t

(** [clear_relation t] is [t] with the field [relation] set to [null], whatever [make] gave it. This is not the same as leaving [~relation] out of [make]: see {!make}. *)
let clear_relation (t : t) : t = Input.clear "relation" t

(** [clear_value t] is [t] with the field [value] set to [null], whatever [make] gave it. This is not the same as leaving [~value] out of [make]: see {!make}. *)
let clear_value (t : t) : t = Input.clear "value" t
