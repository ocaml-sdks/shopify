(** The input object [FulfillmentInput].

The input fields used to create a fulfillment from fulfillment orders. *)

open Graphql_select

type t = Types.fulfillment_input

(** [make ()] is the input object with the fields given.

{ul
 {- [tracking_info]: The fulfillment's tracking information, including a tracking URL, a tracking number, and the company associated with the fulfillment.}
 {- [notify_customer]: Whether the customer is notified. If [true], then a notification is sent when the fulfillment is created. The default value is [false].}
 {- [line_items_by_fulfillment_order]: Pairs of [fulfillment_order_id] and [fulfillment_order_line_items] that represent the fulfillment order line items that have to be fulfilled for each fulfillment order.  For any given pair, if the fulfillment order line items are left blank then all the fulfillment order line items of the associated fulfillment order ID will be fulfilled.}
 {- [origin_address]: Address information about the location from which the order was fulfilled.}} *)
let make ?tracking_info ?notify_customer
    ~(line_items_by_fulfillment_order :
       Types.fulfillment_order_line_items_input list) ?origin_address () : t =
  Input.make
    [
      Input.opt "trackingInfo" Input.jsont
        (tracking_info : Types.fulfillment_tracking_input option);
      Input.opt "notifyCustomer" Jsont.bool notify_customer;
      Input.field "lineItemsByFulfillmentOrder" (Jsont.list Input.jsont)
        line_items_by_fulfillment_order;
      Input.opt "originAddress" Input.jsont
        (origin_address : Types.fulfillment_origin_address_input option);
    ]

(** [clear_tracking_info t] is [t] with [trackingInfo] set to [null]. *)
let clear_tracking_info (t : t) : t = Input.clear "trackingInfo" t

(** [clear_notify_customer t] is [t] with [notifyCustomer] set to [null]. *)
let clear_notify_customer (t : t) : t = Input.clear "notifyCustomer" t

(** [clear_origin_address t] is [t] with [originAddress] set to [null]. *)
let clear_origin_address (t : t) : t = Input.clear "originAddress" t
