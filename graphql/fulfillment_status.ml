(** The enum [FulfillmentStatus].

The status of a fulfillment.

{ul
 {- [`PENDING]: Shopify has created the fulfillment and is waiting for the third-party fulfillment service to transition it to [open] or [success].}
 {- [`OPEN]: The third-party fulfillment service has acknowledged the fulfillment and is processing it.}
 {- [`SUCCESS]: The fulfillment was completed successfully.}
 {- [`CANCELLED]: The fulfillment was canceled.}
 {- [`ERROR]: There was an error with the fulfillment request.}
 {- [`FAILURE]: The fulfillment request failed.}} *)

type t = Types.fulfillment_status

let to_string : t -> string = function
  | `PENDING -> "PENDING"
  | `OPEN -> "OPEN"
  | `SUCCESS -> "SUCCESS"
  | `CANCELLED -> "CANCELLED"
  | `ERROR -> "ERROR"
  | `FAILURE -> "FAILURE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PENDING" -> `PENDING
  | "OPEN" -> `OPEN
  | "SUCCESS" -> `SUCCESS
  | "CANCELLED" -> `CANCELLED
  | "ERROR" -> `ERROR
  | "FAILURE" -> `FAILURE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FulfillmentStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
