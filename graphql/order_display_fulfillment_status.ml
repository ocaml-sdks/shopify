(** The enum [OrderDisplayFulfillmentStatus].

Represents the order's aggregated fulfillment status for display purposes.

{ul
 {- [`UNFULFILLED]: Displayed as {b Unfulfilled}. None of the items in the order have been fulfilled.}
 {- [`PARTIALLY_FULFILLED]: Displayed as {b Partially fulfilled}. Some of the items in the order have been fulfilled.}
 {- [`FULFILLED]: Displayed as {b Fulfilled}. All the items in the order have been fulfilled.}
 {- [`RESTOCKED]: Displayed as {b Restocked}. All the items in the order have been restocked. Replaced by the "UNFULFILLED" status.}
 {- [`PENDING_FULFILLMENT]: Displayed as {b Pending fulfillment}. A request for fulfillment of some items awaits a response from the fulfillment service. Replaced by the "IN_PROGRESS" status.}
 {- [`OPEN]: Displayed as {b Open}. None of the items in the order have been fulfilled. Replaced by "UNFULFILLED" status.}
 {- [`IN_PROGRESS]: Displayed as {b In progress}. All of the items in the order have had a request for fulfillment sent to the fulfillment service or all of the items have been marked as in progress.}
 {- [`ON_HOLD]: Displayed as {b On hold}. All of the unfulfilled items in this order are on hold.}
 {- [`SCHEDULED]: Displayed as {b Scheduled}. All of the unfulfilled items in this order are scheduled for fulfillment at later time.}
 {- [`REQUEST_DECLINED]: Displayed as {b Request declined}. Some of the items in the order have been rejected for fulfillment by the fulfillment service.}
 {- [`FULFILLMENT_NOT_REQUIRED]: Displayed as {b Not required} on the orders list and {b Fulfillment not required} in the order details header. The order has no items to be fulfilled.}} *)

type t = Types.order_display_fulfillment_status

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
  | `REQUEST_DECLINED -> "REQUEST_DECLINED"
  | `FULFILLMENT_NOT_REQUIRED -> "FULFILLMENT_NOT_REQUIRED"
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
  | "REQUEST_DECLINED" -> `REQUEST_DECLINED
  | "FULFILLMENT_NOT_REQUIRED" -> `FULFILLMENT_NOT_REQUIRED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderDisplayFulfillmentStatus" ~dec:of_string
         ~enc:to_string Jsont.string))
