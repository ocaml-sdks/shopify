(** The object type [ArticleConnection].

An auto-generated type for paginating through multiple Articles. *)

open Graphql_select

type t = Types.article_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.article_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "ArticleEdge" Field.(non_null (list (non_null named))) sel
