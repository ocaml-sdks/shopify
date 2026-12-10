(** The object type [FulfillmentOrderEdge].

An auto-generated type which holds one FulfillmentOrder and a cursor during pagination. *)

open Graphql_select

type t = Types.fulfillment_order_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of FulfillmentOrderEdge. *)
let node (sel : ('a, Types.fulfillment_order) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "node" "FulfillmentOrder" Field.(non_null named) sel
