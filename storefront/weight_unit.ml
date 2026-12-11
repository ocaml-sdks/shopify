(** The enum [WeightUnit].

Units of measurement for weight, supporting both metric and imperial systems. Used by {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} [ProductVariant]} to specify the unit for the variant's weight value.

{ul
 {- [`KILOGRAMS]: 1 kilogram equals 1000 grams.}
 {- [`GRAMS]: Metric system unit of mass.}
 {- [`POUNDS]: 1 pound equals 16 ounces.}
 {- [`OUNCES]: Imperial system unit of mass.}} *)

type t = Types.weight_unit

let to_string : t -> string = function
  | `KILOGRAMS -> "KILOGRAMS"
  | `GRAMS -> "GRAMS"
  | `POUNDS -> "POUNDS"
  | `OUNCES -> "OUNCES"
  | `Unknown s -> s

let of_string : string -> t = function
  | "KILOGRAMS" -> `KILOGRAMS
  | "GRAMS" -> `GRAMS
  | "POUNDS" -> `POUNDS
  | "OUNCES" -> `OUNCES
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"WeightUnit" ~dec:of_string ~enc:to_string Jsont.string))
