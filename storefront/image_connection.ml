(** The object type [ImageConnection].

An auto-generated type for paginating through multiple Images. *)

open Graphql_select

type t = Types.image_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.image_edge) Selection.t) : ('a list, t) Selection.t
    =
  Field.obj "edges" "ImageEdge" Field.(non_null (list (non_null named))) sel
