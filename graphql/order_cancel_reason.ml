(** The enum [OrderCancelReason].

Represents the reason for the order's cancellation.

{ul
 {- [`CUSTOMER]: The customer wanted to cancel the order.}
 {- [`DECLINED]: Payment was declined.}
 {- [`FRAUD]: The order was fraudulent.}
 {- [`INVENTORY]: There was insufficient inventory.}
 {- [`STAFF]: Staff made an error.}
 {- [`OTHER]: The order was canceled for an unlisted reason.}} *)

type t = Types.order_cancel_reason

let to_string : t -> string = function
  | `CUSTOMER -> "CUSTOMER"
  | `DECLINED -> "DECLINED"
  | `FRAUD -> "FRAUD"
  | `INVENTORY -> "INVENTORY"
  | `STAFF -> "STAFF"
  | `OTHER -> "OTHER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CUSTOMER" -> `CUSTOMER
  | "DECLINED" -> `DECLINED
  | "FRAUD" -> `FRAUD
  | "INVENTORY" -> `INVENTORY
  | "STAFF" -> `STAFF
  | "OTHER" -> `OTHER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderCancelReason" ~dec:of_string ~enc:to_string
         Jsont.string))
