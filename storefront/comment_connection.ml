(** The object type [CommentConnection].

An auto-generated type for paginating through multiple Comments. *)

open Graphql_select

type t = Types.comment_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.comment_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "CommentEdge" Field.(non_null (list (non_null named))) sel
