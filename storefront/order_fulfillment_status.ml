(** The enum [OrderFulfillmentStatus].

The aggregated fulfillment status of an {{:https://shopify.dev/docs/api/storefront/current/objects/Order} [Order]}, summarizing the state of all line items. Used for display purposes.

Statuses range from unfulfilled to fully fulfilled, with intermediate states such as in progress and on hold.

Learn more about {{:https://help.shopify.com/manual/fulfillment/managing-orders/order-status} order statuses}.

{ul
 {- [`UNFULFILLED]: Displayed as {b Unfulfilled}. None of the items in the order have been fulfilled.}
 {- [`PARTIALLY_FULFILLED]: Displayed as {b Partially fulfilled}. Some of the items in the order have been fulfilled.}
 {- [`FULFILLED]: Displayed as {b Fulfilled}. All of the items in the order have been fulfilled.}
 {- [`RESTOCKED]: Displayed as {b Restocked}. All of the items in the order have been restocked. Replaced by "UNFULFILLED" status.}
 {- [`PENDING_FULFILLMENT]: Displayed as {b Pending fulfillment}. A request for fulfillment of some items awaits a response from the fulfillment service. Replaced by "IN_PROGRESS" status.}
 {- [`OPEN]: Displayed as {b Open}. None of the items in the order have been fulfilled. Replaced by "UNFULFILLED" status.}
 {- [`IN_PROGRESS]: Displayed as {b In progress}. Some of the items in the order have been fulfilled, or a request for fulfillment has been sent to the fulfillment service.}
 {- [`ON_HOLD]: Displayed as {b On hold}. All of the unfulfilled items in this order are on hold.}
 {- [`SCHEDULED]: Displayed as {b Scheduled}. All of the unfulfilled items in this order are scheduled for fulfillment at later time.}} *)

type t = Types.order_fulfillment_status

let to_string : t -> string = function
  | `UNFULFILLED -> "UNFULFILLED"
  | `PARTIALLY_FULFILLED -> "PARTIALLY_FULFILLED"
  | `FULFILLED -> "FULFILLED"
  | `RESTOCKED -> "RESTOCKED"
  | `PENDING_FULFILLMENT -> "PENDING_FULFILLMENT"
  | `OPEN -> "OPEN"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `ON_HOLD -> "ON_HOLD"
  | `SCHEDULED -> "SCHEDULED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UNFULFILLED" -> `UNFULFILLED
  | "PARTIALLY_FULFILLED" -> `PARTIALLY_FULFILLED
  | "FULFILLED" -> `FULFILLED
  | "RESTOCKED" -> `RESTOCKED
  | "PENDING_FULFILLMENT" -> `PENDING_FULFILLMENT
  | "OPEN" -> `OPEN
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "ON_HOLD" -> `ON_HOLD
  | "SCHEDULED" -> `SCHEDULED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderFulfillmentStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
