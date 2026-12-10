(** The enum [FulfillmentDisplayStatus].

The display status of a fulfillment.

{ul
 {- [`ATTEMPTED_DELIVERY]: Displayed as {b Attempted delivery}.}
 {- [`CANCELED]: Displayed as {b Canceled}.}
 {- [`CONFIRMED]: Displayed as {b Confirmed}.}
 {- [`DELAYED]: Displayed as {b Delayed}.}
 {- [`DELIVERED]: Displayed as {b Delivered}.}
 {- [`FAILURE]: Displayed as {b Failure}.}
 {- [`FULFILLED]: Displayed as {b Fulfilled}.}
 {- [`CARRIER_PICKED_UP]: Displayed as {b Picked up by carrier}.}
 {- [`IN_TRANSIT]: Displayed as {b In transit}.}
 {- [`LABEL_PRINTED]: Displayed as {b Label printed}.}
 {- [`LABEL_PURCHASED]: Displayed as {b Label purchased}.}
 {- [`LABEL_VOIDED]: Displayed as {b Label voided}.}
 {- [`MARKED_AS_FULFILLED]: Displayed as {b Marked as fulfilled}.}
 {- [`NOT_DELIVERED]: Displayed as {b Not delivered}.}
 {- [`OUT_FOR_DELIVERY]: Displayed as {b Out for delivery}.}
 {- [`READY_FOR_PICKUP]: Displayed as {b Ready for pickup}.}
 {- [`PICKED_UP]: Displayed as {b Picked up}.}
 {- [`SUBMITTED]: Displayed as {b Submitted}.}} *)

type t = Types.fulfillment_display_status

let to_string : t -> string = function
  | `ATTEMPTED_DELIVERY -> "ATTEMPTED_DELIVERY"
  | `CANCELED -> "CANCELED"
  | `CONFIRMED -> "CONFIRMED"
  | `DELAYED -> "DELAYED"
  | `DELIVERED -> "DELIVERED"
  | `FAILURE -> "FAILURE"
  | `FULFILLED -> "FULFILLED"
  | `CARRIER_PICKED_UP -> "CARRIER_PICKED_UP"
  | `IN_TRANSIT -> "IN_TRANSIT"
  | `LABEL_PRINTED -> "LABEL_PRINTED"
  | `LABEL_PURCHASED -> "LABEL_PURCHASED"
  | `LABEL_VOIDED -> "LABEL_VOIDED"
  | `MARKED_AS_FULFILLED -> "MARKED_AS_FULFILLED"
  | `NOT_DELIVERED -> "NOT_DELIVERED"
  | `OUT_FOR_DELIVERY -> "OUT_FOR_DELIVERY"
  | `READY_FOR_PICKUP -> "READY_FOR_PICKUP"
  | `PICKED_UP -> "PICKED_UP"
  | `SUBMITTED -> "SUBMITTED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ATTEMPTED_DELIVERY" -> `ATTEMPTED_DELIVERY
  | "CANCELED" -> `CANCELED
  | "CONFIRMED" -> `CONFIRMED
  | "DELAYED" -> `DELAYED
  | "DELIVERED" -> `DELIVERED
  | "FAILURE" -> `FAILURE
  | "FULFILLED" -> `FULFILLED
  | "CARRIER_PICKED_UP" -> `CARRIER_PICKED_UP
  | "IN_TRANSIT" -> `IN_TRANSIT
  | "LABEL_PRINTED" -> `LABEL_PRINTED
  | "LABEL_PURCHASED" -> `LABEL_PURCHASED
  | "LABEL_VOIDED" -> `LABEL_VOIDED
  | "MARKED_AS_FULFILLED" -> `MARKED_AS_FULFILLED
  | "NOT_DELIVERED" -> `NOT_DELIVERED
  | "OUT_FOR_DELIVERY" -> `OUT_FOR_DELIVERY
  | "READY_FOR_PICKUP" -> `READY_FOR_PICKUP
  | "PICKED_UP" -> `PICKED_UP
  | "SUBMITTED" -> `SUBMITTED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FulfillmentDisplayStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
