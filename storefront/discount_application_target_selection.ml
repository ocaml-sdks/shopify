(** The enum [DiscountApplicationTargetSelection].

The lines on the order to which the discount is applied, of the type defined by the discount application's [targetType]. For example, the value [ENTITLED], combined with a [targetType] of [LINE_ITEM], applies the discount on all line items that are entitled to the discount. The value [ALL], combined with a [targetType] of [SHIPPING_LINE], applies the discount on all shipping lines.

{ul
 {- [`ALL]: The discount is allocated onto all the lines.}
 {- [`ENTITLED]: The discount is allocated onto only the lines that it's entitled for.}
 {- [`EXPLICIT]: The discount is allocated onto explicitly chosen lines.}} *)

type t = Types.discount_application_target_selection

let to_string : t -> string = function
  | `ALL -> "ALL"
  | `ENTITLED -> "ENTITLED"
  | `EXPLICIT -> "EXPLICIT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALL" -> `ALL
  | "ENTITLED" -> `ENTITLED
  | "EXPLICIT" -> `EXPLICIT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiscountApplicationTargetSelection" ~dec:of_string
         ~enc:to_string Jsont.string))
