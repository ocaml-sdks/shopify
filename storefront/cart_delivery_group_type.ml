(** The enum [CartDeliveryGroupType].

Defines what type of merchandise is in the delivery group.

{ul
 {- [`SUBSCRIPTION]: The delivery group only contains subscription merchandise.}
 {- [`ONE_TIME_PURCHASE]: The delivery group only contains merchandise that is either a one time purchase or a first delivery of subscription merchandise.}} *)

type t = Types.cart_delivery_group_type

let to_string : t -> string = function
  | `SUBSCRIPTION -> "SUBSCRIPTION"
  | `ONE_TIME_PURCHASE -> "ONE_TIME_PURCHASE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SUBSCRIPTION" -> `SUBSCRIPTION
  | "ONE_TIME_PURCHASE" -> `ONE_TIME_PURCHASE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CartDeliveryGroupType" ~dec:of_string ~enc:to_string
         Jsont.string))
