(** The object type [DiscountApplicationConnection].

An auto-generated type for paginating through multiple DiscountApplications. *)

open Graphql_select

type t = Types.discount_application_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.discount_application_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "DiscountApplicationEdge"
    Field.(non_null (list (non_null named)))
    sel
