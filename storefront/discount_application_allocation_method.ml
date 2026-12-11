(** The enum [DiscountApplicationAllocationMethod].

Controls how a discount's value is distributed across entitled lines. A discount can either spread its value across all entitled lines or apply the full value to each line individually.

Used by the {{:https://shopify.dev/docs/api/storefront/current/interfaces/DiscountApplication} [DiscountApplication]} interface and its implementations to capture the intentions of a discount source at the time of application.

{ul
 {- [`ACROSS]: The value is spread across all entitled lines.}
 {- [`EACH]: The value is applied onto every entitled line.}
 {- [`ONE]: The value is specifically applied onto a particular line.}} *)

type t = Types.discount_application_allocation_method

let to_string : t -> string = function
  | `ACROSS -> "ACROSS"
  | `EACH -> "EACH"
  | `ONE -> "ONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ACROSS" -> `ACROSS
  | "EACH" -> `EACH
  | "ONE" -> `ONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DiscountApplicationAllocationMethod" ~dec:of_string
         ~enc:to_string Jsont.string))
