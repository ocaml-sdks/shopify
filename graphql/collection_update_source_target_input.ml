(** The input object [CollectionUpdateSourceTargetInput].

The input fields for updating a collection source - provide the one field that represents the type of source to update. *)

open Graphql_select

type t = Types.collection_update_source_target_input

(** [make ()] is the input object with the fields given.

{ul
 {- [condition]: An update to a shareable conditions-based source.}
 {- [sub_collections]: An update to a sub-collection source whose membership comes from one or more referenced collections.}} *)
let make ?condition ?sub_collections () : t =
  Input.make
    [
      Input.opt "condition" Input.jsont
        (condition : Types.collection_update_conditions_source_input option);
      Input.opt "subCollections" Input.jsont
        (sub_collections
          : Types.collection_update_sub_collections_source_input option);
    ]

(** [clear_condition t] is [t] with [condition] set to [null]. *)
let clear_condition (t : t) : t = Input.clear "condition" t

(** [clear_sub_collections t] is [t] with [subCollections] set to [null]. *)
let clear_sub_collections (t : t) : t = Input.clear "subCollections" t
