(** The object type [FulfillmentOrderLineItemEdge].

An auto-generated type which holds one FulfillmentOrderLineItem and a cursor during pagination. *)

open Graphql_select

type t = Types.fulfillment_order_line_item_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of FulfillmentOrderLineItemEdge. *)
let node (sel : ('a, Types.fulfillment_order_line_item) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "FulfillmentOrderLineItem" Field.(non_null named) sel
