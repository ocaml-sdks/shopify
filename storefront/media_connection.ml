(** The object type [MediaConnection].

An auto-generated type for paginating through multiple Media. *)

open Graphql_select

type t = Types.media_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.media_edge) Selection.t) : ('a list, t) Selection.t
    =
  Field.obj "edges" "MediaEdge" Field.(non_null (list (non_null named))) sel
