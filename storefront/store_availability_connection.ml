(** The object type [StoreAvailabilityConnection].

An auto-generated type for paginating through multiple StoreAvailabilities. *)

open Graphql_select

type t = Types.store_availability_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.store_availability_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "StoreAvailabilityEdge"
    Field.(non_null (list (non_null named)))
    sel
