(** The input object [MetafieldIdentifierInput].

The input fields that identify metafields. *)

open Graphql_select

type t = Types.metafield_identifier_input

(** [make ()] is the input object with the fields given.

{ul
 {- [owner_id]: The unique ID of the resource that the metafield is attached to.}
 {- [namespace]: The namespace of the metafield.}
 {- [key]: The key of the metafield.}} *)
let make ~owner_id ~namespace ~key () : t =
  Input.make
    [
      Input.field "ownerId" Id.jsont owner_id;
      Input.field "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
    ]
