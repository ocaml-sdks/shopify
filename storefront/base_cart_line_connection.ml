(** The object type [BaseCartLineConnection].

An auto-generated type for paginating through multiple BaseCartLines. *)

open Graphql_select

type t = Types.base_cart_line_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.base_cart_line_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "BaseCartLineEdge"
    Field.(non_null (list (non_null named)))
    sel
