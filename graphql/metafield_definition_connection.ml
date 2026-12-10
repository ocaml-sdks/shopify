(** The object type [MetafieldDefinitionConnection].

An auto-generated type for paginating through multiple MetafieldDefinitions. *)

open Graphql_select

type t = Types.metafield_definition_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** The connection between the node and its parent. Each edge contains a minimum of the edge's cursor and the node. *)
let edges (sel : ('a, Types.metafield_definition_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "MetafieldDefinitionEdge"
    Field.(non_null (list (non_null named)))
    sel
