(** The enum [DeliveryMethodType].

List of different delivery method types.

{ul
 {- [`SHIPPING]: Shipping.}
 {- [`PICK_UP]: Local Pickup.}
 {- [`RETAIL]: Retail.}
 {- [`LOCAL]: Local Delivery.}
 {- [`PICKUP_POINT]: Shipping to a Pickup Point.}
 {- [`NONE]: None.}} *)

type t = Types.delivery_method_type

let to_string : t -> string = function
  | `SHIPPING -> "SHIPPING"
  | `PICK_UP -> "PICK_UP"
  | `RETAIL -> "RETAIL"
  | `LOCAL -> "LOCAL"
  | `PICKUP_POINT -> "PICKUP_POINT"
  | `NONE -> "NONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SHIPPING" -> `SHIPPING
  | "PICK_UP" -> `PICK_UP
  | "RETAIL" -> `RETAIL
  | "LOCAL" -> `LOCAL
  | "PICKUP_POINT" -> `PICKUP_POINT
  | "NONE" -> `NONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DeliveryMethodType" ~dec:of_string ~enc:to_string
         Jsont.string))
