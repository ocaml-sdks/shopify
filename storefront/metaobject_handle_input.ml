(** The input object [MetaobjectHandleInput].

The input fields used to retrieve a metaobject by handle. *)

open Graphql_select

type t = Types.metaobject_handle_input

(** [make ()] is the input object with the fields given.

{ul
 {- [handle]: The handle of the metaobject.}
 {- [type_]: The type of the metaobject.}} *)
let make ~handle ~type_ () : t =
  Input.make
    [
      Input.field "handle" Jsont.string handle;
      Input.field "type" Jsont.string type_;
    ]
