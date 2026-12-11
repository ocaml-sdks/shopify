(** The object type [OrderConnection].

An auto-generated type for paginating through multiple Orders. *)

open Graphql_select

type t = Types.order_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.order_edge) Selection.t) : ('a list, t) Selection.t
    =
  Field.obj "edges" "OrderEdge" Field.(non_null (list (non_null named))) sel

(** The total count of Orders. *)
let total_count : (Types.unsigned_int64, t) Selection.t =
  Field.scalar "totalCount" "UnsignedInt64"
    Field.(non_null named)
    Unsigned_int64.jsont
