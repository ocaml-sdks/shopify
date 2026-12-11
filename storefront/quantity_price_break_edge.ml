(** The object type [QuantityPriceBreakEdge].

An auto-generated type which holds one QuantityPriceBreak and a cursor during pagination. *)

open Graphql_select

type t = Types.quantity_price_break_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of QuantityPriceBreakEdge. *)
let node (sel : ('a, Types.quantity_price_break) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "QuantityPriceBreak" Field.(non_null named) sel
