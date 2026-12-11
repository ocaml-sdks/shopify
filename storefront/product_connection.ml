(** The object type [ProductConnection].

An auto-generated type for paginating through multiple Products. *)

open Graphql_select

type t = Types.product_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.product_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "ProductEdge" Field.(non_null (list (non_null named))) sel

(** A list of available filters. *)
let filters (sel : ('a, Types.filter) Selection.t) : ('a list, t) Selection.t =
  Field.obj "filters" "Filter" Field.(non_null (list (non_null named))) sel
