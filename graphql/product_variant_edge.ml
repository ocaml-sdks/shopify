(** The object type [ProductVariantEdge].

An auto-generated type which holds one ProductVariant and a cursor during pagination. *)

open Graphql_select

type t = Types.product_variant_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of ProductVariantEdge. *)
let node (sel : ('a, Types.product_variant) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "ProductVariant" Field.(non_null named) sel
