(** The object type [ProductVariantComponentEdge].

An auto-generated type which holds one ProductVariantComponent and a cursor during pagination. *)

open Graphql_select

type t = Types.product_variant_component_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of ProductVariantComponentEdge. *)
let node (sel : ('a, Types.product_variant_component) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "ProductVariantComponent" Field.(non_null named) sel
