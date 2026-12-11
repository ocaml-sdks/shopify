(** The enum [ProductVariantSortKeys].

The set of valid sort keys for the ProductVariant query.

{ul
 {- [`TITLE]: Sort by the [title] value.}
 {- [`SKU]: Sort by the [sku] value.}
 {- [`POSITION]: Sort by the [position] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}
 {- [`CREATED_AT]: Sort by the [created_at] value.}} *)

type t = Types.product_variant_sort_keys

let to_string : t -> string = function
  | `TITLE -> "TITLE"
  | `SKU -> "SKU"
  | `POSITION -> "POSITION"
  | `ID -> "ID"
  | `RELEVANCE -> "RELEVANCE"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TITLE" -> `TITLE
  | "SKU" -> `SKU
  | "POSITION" -> `POSITION
  | "ID" -> `ID
  | "RELEVANCE" -> `RELEVANCE
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductVariantSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
