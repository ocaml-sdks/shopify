(** The enum [OrderSortKeys].

The set of valid sort keys for the Order query.

{ul
 {- [`PROCESSED_AT]: Sort by the [processed_at] value.}
 {- [`TOTAL_PRICE]: Sort by the [total_price] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.order_sort_keys

let to_string : t -> string = function
  | `PROCESSED_AT -> "PROCESSED_AT"
  | `TOTAL_PRICE -> "TOTAL_PRICE"
  | `ID -> "ID"
  | `CREATED_AT -> "CREATED_AT"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PROCESSED_AT" -> `PROCESSED_AT
  | "TOTAL_PRICE" -> `TOTAL_PRICE
  | "ID" -> `ID
  | "CREATED_AT" -> `CREATED_AT
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
