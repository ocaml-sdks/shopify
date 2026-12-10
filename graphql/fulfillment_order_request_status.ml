(** The enum [FulfillmentOrderRequestStatus].

The request status of a fulfillment order.

{ul
 {- [`UNSUBMITTED]: The initial request status for the newly-created fulfillment orders. This is the only valid request status for fulfillment orders that aren't assigned to a fulfillment service.}
 {- [`SUBMITTED]: The merchant requested fulfillment for this fulfillment order.}
 {- [`ACCEPTED]: The fulfillment service accepted the merchant's fulfillment request.}
 {- [`REJECTED]: The fulfillment service rejected the merchant's fulfillment request.}
 {- [`CANCELLATION_REQUESTED]: The merchant requested a cancellation of the fulfillment request for this fulfillment order.}
 {- [`CANCELLATION_ACCEPTED]: The fulfillment service accepted the merchant's fulfillment cancellation request.}
 {- [`CANCELLATION_REJECTED]: The fulfillment service rejected the merchant's fulfillment cancellation request.}
 {- [`CLOSED]: The fulfillment service closed the fulfillment order without completing it.}} *)

type t = Types.fulfillment_order_request_status

let to_string : t -> string = function
  | `UNSUBMITTED -> "UNSUBMITTED"
  | `SUBMITTED -> "SUBMITTED"
  | `ACCEPTED -> "ACCEPTED"
  | `REJECTED -> "REJECTED"
  | `CANCELLATION_REQUESTED -> "CANCELLATION_REQUESTED"
  | `CANCELLATION_ACCEPTED -> "CANCELLATION_ACCEPTED"
  | `CANCELLATION_REJECTED -> "CANCELLATION_REJECTED"
  | `CLOSED -> "CLOSED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UNSUBMITTED" -> `UNSUBMITTED
  | "SUBMITTED" -> `SUBMITTED
  | "ACCEPTED" -> `ACCEPTED
  | "REJECTED" -> `REJECTED
  | "CANCELLATION_REQUESTED" -> `CANCELLATION_REQUESTED
  | "CANCELLATION_ACCEPTED" -> `CANCELLATION_ACCEPTED
  | "CANCELLATION_REJECTED" -> `CANCELLATION_REJECTED
  | "CLOSED" -> `CLOSED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FulfillmentOrderRequestStatus" ~dec:of_string
         ~enc:to_string Jsont.string))
