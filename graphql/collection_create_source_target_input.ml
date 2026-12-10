(** The input object [CollectionCreateSourceTargetInput].

The input fields for adding a source to a collection — provide exactly one field that represents the type of source to create. *)

open Graphql_select

type t = Types.collection_create_source_target_input

(** [make ()] is the input object with the fields given.

{ul
 {- [source]: Net new conditions-based source (target_type products or variants) to create — must belong to one collection.}
 {- [sub_collections]: Net new sub-collection source (target_type collections) whose membership comes from one or more referenced collections.}
 {- [shareable_source]: An existing shareable source to link to the collection.}} *)
let make ?source ?sub_collections ?shareable_source () : t =
  Input.make
    [
      Input.opt "source" Input.jsont
        (source : Types.collection_create_conditions_source_input option);
      Input.opt "subCollections" Input.jsont
        (sub_collections
          : Types.collection_create_sub_collections_source_input option);
      Input.opt "shareableSource" Input.jsont
        (shareable_source : Types.collection_shareable_source_input option);
    ]

(** [clear_source t] is [t] with [source] set to [null]. *)
let clear_source (t : t) : t = Input.clear "source" t

(** [clear_sub_collections t] is [t] with [subCollections] set to [null]. *)
let clear_sub_collections (t : t) : t = Input.clear "subCollections" t

(** [clear_shareable_source t] is [t] with [shareableSource] set to [null]. *)
let clear_shareable_source (t : t) : t = Input.clear "shareableSource" t
