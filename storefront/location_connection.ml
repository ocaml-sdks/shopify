(** The object type [LocationConnection].

An auto-generated type for paginating through multiple Locations. *)

open Graphql_select

type t = Types.location_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.location_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "LocationEdge" Field.(non_null (list (non_null named))) sel
