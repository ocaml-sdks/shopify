(** The object type [ProductVariantComponentConnection].

An auto-generated type for paginating through multiple ProductVariantComponents. *)

open Graphql_select

type t = Types.product_variant_component_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.product_variant_component_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "ProductVariantComponentEdge"
    Field.(non_null (list (non_null named)))
    sel
