(** The input object [CollectionUpdateSourceTargetInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

The input fields for updating a collection source - provide the one field that represents the type of source to update. *)

open Graphql_select

type t = Types.collection_update_source_target_input

(** [condition v] is the input object whose one field is [condition], set to [v].

An update to a shareable conditions-based source. *)
let condition (v : Types.collection_update_conditions_source_input) : t =
  Input.make [ Input.field "condition" Input.jsont v ]

(** [sub_collections v] is the input object whose one field is [subCollections], set to [v].

An update to a sub-collection source whose membership comes from one or more referenced collections. *)
let sub_collections (v : Types.collection_update_sub_collections_source_input) :
    t =
  Input.make [ Input.field "subCollections" Input.jsont v ]
