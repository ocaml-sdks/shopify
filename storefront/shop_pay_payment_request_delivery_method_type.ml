(** The enum [ShopPayPaymentRequestDeliveryMethodType].

Represents the delivery method type for a Shop Pay payment request.

{ul
 {- [`SHIPPING]: The delivery method type is shipping.}
 {- [`PICKUP]: The delivery method type is pickup.}} *)

type t = Types.shop_pay_payment_request_delivery_method_type

let to_string : t -> string = function
  | `SHIPPING -> "SHIPPING"
  | `PICKUP -> "PICKUP"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SHIPPING" -> `SHIPPING
  | "PICKUP" -> `PICKUP
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ShopPayPaymentRequestDeliveryMethodType" ~dec:of_string
         ~enc:to_string Jsont.string))
