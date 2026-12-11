(** The object type [StringConnection].

An auto-generated type for paginating through multiple Strings. *)

open Graphql_select

type t = Types.string_connection

(** A list of edges. *)
let edges (sel : ('a, Types.string_edge) Selection.t) : ('a list, t) Selection.t
    =
  Field.obj "edges" "StringEdge" Field.(non_null (list (non_null named))) sel

(** A list of the nodes contained in StringEdge. *)
let nodes : (string list, t) Selection.t =
  Field.scalar "nodes" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** Information to aid in pagination. *)
let page_info (sel : ('a, Types.page_info) Selection.t) : ('a, t) Selection.t =
  Field.obj "pageInfo" "PageInfo" Field.(non_null named) sel
