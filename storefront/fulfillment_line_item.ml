(** The object type [FulfillmentLineItem].

Records how many units of an {{:https://shopify.dev/docs/api/storefront/current/objects/OrderLineItem} [OrderLineItem]} were included in a {{:https://shopify.dev/docs/api/storefront/current/objects/Fulfillment} [Fulfillment]}. Each order line item has at most one fulfillment line item per fulfillment. *)

open Graphql_select

type t = Types.fulfillment_line_item

(** The associated order's line item. *)
let line_item (sel : ('a, Types.order_line_item) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "lineItem" "OrderLineItem" Field.(non_null named) sel

(** The amount fulfilled in this fulfillment. *)
let quantity : (int, t) Selection.t =
  Field.scalar "quantity" "Int" Field.(non_null named) Scalar.small_int
