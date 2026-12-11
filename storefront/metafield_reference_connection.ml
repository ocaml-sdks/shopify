(** The object type [MetafieldReferenceConnection].

An auto-generated type for paginating through multiple MetafieldReferences. *)

open Graphql_select

type t = Types.metafield_reference_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.metafield_reference_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "MetafieldReferenceEdge"
    Field.(non_null (list (non_null named)))
    sel
