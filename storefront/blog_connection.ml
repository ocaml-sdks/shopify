(** The object type [BlogConnection].

An auto-generated type for paginating through multiple Blogs. *)

open Graphql_select

type t = Types.blog_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.blog_edge) Selection.t) : ('a list, t) Selection.t =
  Field.obj "edges" "BlogEdge" Field.(non_null (list (non_null named))) sel
