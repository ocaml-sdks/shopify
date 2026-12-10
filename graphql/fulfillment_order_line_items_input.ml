(** The input object [FulfillmentOrderLineItemsInput].

The input fields used to include the line items of a specified fulfillment order that should be fulfilled. *)

open Graphql_select

type t = Types.fulfillment_order_line_items_input

(** [make ()] is the input object with the fields given.

{ul
 {- [fulfillment_order_id]: The ID of the fulfillment order.}
 {- [fulfillment_order_line_items]: The fulfillment order line items to be fulfilled. If left blank, all line items of the fulfillment order will be fulfilled. Accepts a maximum of 512 line items.}} *)
let make ~fulfillment_order_id ?fulfillment_order_line_items () : t =
  Input.make
    [
      Input.field "fulfillmentOrderId" Id.jsont fulfillment_order_id;
      Input.opt "fulfillmentOrderLineItems" (Jsont.list Input.jsont)
        (fulfillment_order_line_items
          : Types.fulfillment_order_line_item_input list option);
    ]

(** [clear_fulfillment_order_line_items t] is [t] with [fulfillmentOrderLineItems] set to [null]. *)
let clear_fulfillment_order_line_items (t : t) : t =
  Input.clear "fulfillmentOrderLineItems" t
