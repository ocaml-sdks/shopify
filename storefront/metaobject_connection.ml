(** The object type [MetaobjectConnection].

An auto-generated type for paginating through multiple Metaobjects. *)

open Graphql_select

type t = Types.metaobject_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.metaobject_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "MetaobjectEdge"
    Field.(non_null (list (non_null named)))
    sel
