(** The enum [ProductSortKeys].

Sorting options for the {{:https://shopify.dev/docs/api/storefront/current/queries/products} [products]} query. Supports sorting products by criteria such as best-selling and price, and by product attributes such as type, and vendor.

Note: Use the {{:https://shopify.dev/docs/api/storefront/current/enums/ProductSortKeys#enums-RELEVANCE} [RELEVANCE]} key only when a search query is specified.

{ul
 {- [`TITLE]: Sort by the [title] value.}
 {- [`PRODUCT_TYPE]: Sort by the [product_type] value.}
 {- [`VENDOR]: Sort by the [vendor] value.}
 {- [`UPDATED_AT]: Sort by the [updated_at] value.}
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`BEST_SELLING]: Sort by the [best_selling] value.}
 {- [`PRICE]: Sort by the [price] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.product_sort_keys

let to_string : t -> string = function
  | `TITLE -> "TITLE"
  | `PRODUCT_TYPE -> "PRODUCT_TYPE"
  | `VENDOR -> "VENDOR"
  | `UPDATED_AT -> "UPDATED_AT"
  | `CREATED_AT -> "CREATED_AT"
  | `BEST_SELLING -> "BEST_SELLING"
  | `PRICE -> "PRICE"
  | `ID -> "ID"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TITLE" -> `TITLE
  | "PRODUCT_TYPE" -> `PRODUCT_TYPE
  | "VENDOR" -> `VENDOR
  | "UPDATED_AT" -> `UPDATED_AT
  | "CREATED_AT" -> `CREATED_AT
  | "BEST_SELLING" -> `BEST_SELLING
  | "PRICE" -> `PRICE
  | "ID" -> `ID
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
