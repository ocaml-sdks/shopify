(** The input object [CollectionUpdateSubCollectionsSourceInput].

The input fields for updating a sub-collection source — a source whose membership comes from one or more referenced collections. *)

open Graphql_select

type t = Types.collection_update_sub_collections_source_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the source to update.}
 {- [collection_ids]: The global IDs of the sub-collections whose products supply this source. When provided, it replaces the source's current referenced collections.}
 {- [title]: The title of the source.}
 {- [description]: An optional description of the source.}} *)
let make ~id ?collection_ids ?title ?description () : t =
  Input.make
    [
      Input.field "id" Id.jsont id;
      Input.opt "collectionIds" (Jsont.list Id.jsont) collection_ids;
      Input.opt "title" Jsont.string title;
      Input.opt "description" Jsont.string description;
    ]

(** [clear_collection_ids t] is [t] with [collectionIds] set to [null]. *)
let clear_collection_ids (t : t) : t = Input.clear "collectionIds" t

(** [clear_title t] is [t] with [title] set to [null]. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_description t] is [t] with [description] set to [null]. *)
let clear_description (t : t) : t = Input.clear "description" t
