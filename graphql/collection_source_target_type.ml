(** The enum [CollectionSourceTargetType].

Conditions that target variants cause either the entire product to be included when satisfied or only the matching variants.

{ul
 {- [`PRODUCTS]: The entire product is included if any variant satisfies the conditions.}
 {- [`VARIANTS]: Individual variants are included if they satisfy the conditions.}} *)

type t = Types.collection_source_target_type

let to_string : t -> string = function
  | `PRODUCTS -> "PRODUCTS"
  | `VARIANTS -> "VARIANTS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PRODUCTS" -> `PRODUCTS
  | "VARIANTS" -> `VARIANTS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSourceTargetType" ~dec:of_string
         ~enc:to_string Jsont.string))
