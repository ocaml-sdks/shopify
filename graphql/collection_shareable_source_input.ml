(** The input object [CollectionShareableSourceInput].

The input fields for linking an existing shareable source to a collection. *)

open Graphql_select

type t = Types.collection_shareable_source_input

(** [make ()] is the input object with the fields given.

{ul
 {- [source_id]: The ID of an existing shareable source to link to the collection.}} *)
let make ~source_id () : t =
  Input.make [ Input.field "sourceId" Id.jsont source_id ]
