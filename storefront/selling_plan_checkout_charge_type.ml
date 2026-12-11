(** The enum [SellingPlanCheckoutChargeType].

The checkout charge when the full amount isn't charged at checkout.

{ul
 {- [`PERCENTAGE]: The checkout charge is a percentage of the product or variant price.}
 {- [`PRICE]: The checkout charge is a fixed price amount.}} *)

type t = Types.selling_plan_checkout_charge_type

let to_string : t -> string = function
  | `PERCENTAGE -> "PERCENTAGE"
  | `PRICE -> "PRICE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PERCENTAGE" -> `PERCENTAGE
  | "PRICE" -> `PRICE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SellingPlanCheckoutChargeType" ~dec:of_string
         ~enc:to_string Jsont.string))
