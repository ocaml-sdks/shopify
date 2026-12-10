(** The input object [CollectionDeleteInput].

The input fields for specifying the collection to delete. *)

open Graphql_select

type t = Types.collection_delete_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the collection to be deleted.}} *)
let make ~id () : t = Input.make [ Input.field "id" Id.jsont id ]
