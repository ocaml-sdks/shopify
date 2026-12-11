(** The object type [CartDeliveryGroupEdge].

An auto-generated type which holds one CartDeliveryGroup and a cursor during pagination. *)

open Graphql_select

type t = Types.cart_delivery_group_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of CartDeliveryGroupEdge. *)
let node (sel : ('a, Types.cart_delivery_group) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "CartDeliveryGroup" Field.(non_null named) sel
