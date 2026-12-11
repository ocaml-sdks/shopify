(** The enum [DiscountApplicationTargetType].

The type of line (i.e. line item or shipping line) on an order that the discount is applicable towards.

{ul
 {- [`LINE_ITEM]: The discount applies onto line items.}
 {- [`SHIPPING_LINE]: The discount applies onto shipping lines.}} *)

type t = Types.discount_application_target_type

let to_string : t -> string = function
  | `LINE_ITEM -> "LINE_ITEM"
  | `SHIPPING_LINE -> "SHIPPING_LINE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LINE_ITEM" -> `LINE_ITEM
  | "SHIPPING_LINE" -> `SHIPPING_LINE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiscountApplicationTargetType" ~dec:of_string
         ~enc:to_string Jsont.string))
