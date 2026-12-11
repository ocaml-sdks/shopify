(** The enum [FilterType].

The type of data that the filter group represents.

For more information, refer to \[Filter products in a collection with the Storefront API\] (https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections/filter-products).

{ul
 {- [`LIST]: A list of selectable values.}
 {- [`PRICE_RANGE]: A range of prices.}
 {- [`BOOLEAN]: A boolean value.}} *)

type t = Types.filter_type

let to_string : t -> string = function
  | `LIST -> "LIST"
  | `PRICE_RANGE -> "PRICE_RANGE"
  | `BOOLEAN -> "BOOLEAN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LIST" -> `LIST
  | "PRICE_RANGE" -> `PRICE_RANGE
  | "BOOLEAN" -> `BOOLEAN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FilterType" ~dec:of_string ~enc:to_string Jsont.string))
