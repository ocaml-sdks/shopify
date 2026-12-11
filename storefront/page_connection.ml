(** The object type [PageConnection].

An auto-generated type for paginating through multiple Pages. *)

open Graphql_select

type t = Types.page_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.page_edge) Selection.t) : ('a list, t) Selection.t =
  Field.obj "edges" "PageEdge" Field.(non_null (list (non_null named))) sel
