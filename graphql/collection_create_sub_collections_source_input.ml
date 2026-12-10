(** The input object [CollectionCreateSubCollectionsSourceInput].

The input fields required to create a sub-collection source — a source whose membership comes from one or more referenced collections. *)

open Graphql_select

type t = Types.collection_create_sub_collections_source_input

(** [make ()] is the input object with the fields given.

{ul
 {- [title]: The title of the source.}
 {- [description]: An optional description of the source.}
 {- [collection_ids]: The global IDs of the sub-collections whose products supply this source.}} *)
let make ~title ?description ~collection_ids () : t =
  Input.make
    [
      Input.field "title" Jsont.string title;
      Input.opt "description" Jsont.string description;
      Input.field "collectionIds" (Jsont.list Id.jsont) collection_ids;
    ]

(** [clear_description t] is [t] with [description] set to [null]. *)
let clear_description (t : t) : t = Input.clear "description" t
