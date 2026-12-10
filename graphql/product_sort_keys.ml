(** The enum [ProductSortKeys].

The set of valid sort keys for the Product query.

{ul
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`INVENTORY_TOTAL]: Sort by the [inventory_total] value.}
 {- [`PRODUCT_TYPE]: Sort by the [product_type] value.}
 {- [`PUBLISHED_AT]: Sort by the [published_at] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}
 {- [`TITLE]: Sort by the [title] value.}
 {- [`UPDATED_AT]: Sort by the [updated_at] value.}
 {- [`VENDOR]: Sort by the [vendor] value.}} *)

type t = Types.product_sort_keys

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `ID -> "ID"
  | `INVENTORY_TOTAL -> "INVENTORY_TOTAL"
  | `PRODUCT_TYPE -> "PRODUCT_TYPE"
  | `PUBLISHED_AT -> "PUBLISHED_AT"
  | `RELEVANCE -> "RELEVANCE"
  | `TITLE -> "TITLE"
  | `UPDATED_AT -> "UPDATED_AT"
  | `VENDOR -> "VENDOR"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "ID" -> `ID
  | "INVENTORY_TOTAL" -> `INVENTORY_TOTAL
  | "PRODUCT_TYPE" -> `PRODUCT_TYPE
  | "PUBLISHED_AT" -> `PUBLISHED_AT
  | "RELEVANCE" -> `RELEVANCE
  | "TITLE" -> `TITLE
  | "UPDATED_AT" -> `UPDATED_AT
  | "VENDOR" -> `VENDOR
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
