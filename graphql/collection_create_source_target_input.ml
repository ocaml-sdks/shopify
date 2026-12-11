(** The input object [CollectionCreateSourceTargetInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

The input fields for adding a source to a collection — provide exactly one field that represents the type of source to create. *)

open Graphql_select

type t = Types.collection_create_source_target_input

(** [source v] is the input object whose one field is [source], set to [v].

Net new conditions-based source (target_type products or variants) to create — must belong to one collection. *)
let source (v : Types.collection_create_conditions_source_input) : t =
  Input.make [ Input.field "source" Input.jsont v ]

(** [sub_collections v] is the input object whose one field is [subCollections], set to [v].

Net new sub-collection source (target_type collections) whose membership comes from one or more referenced collections. *)
let sub_collections (v : Types.collection_create_sub_collections_source_input) :
    t =
  Input.make [ Input.field "subCollections" Input.jsont v ]

(** [shareable_source v] is the input object whose one field is [shareableSource], set to [v].

An existing shareable source to link to the collection. *)
let shareable_source (v : Types.collection_shareable_source_input) : t =
  Input.make [ Input.field "shareableSource" Input.jsont v ]
