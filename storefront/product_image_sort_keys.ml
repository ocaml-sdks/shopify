(** The enum [ProductImageSortKeys].

The set of valid sort keys for the ProductImage query.

{ul
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`POSITION]: Sort by the [position] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.product_image_sort_keys

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `POSITION -> "POSITION"
  | `ID -> "ID"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "POSITION" -> `POSITION
  | "ID" -> `ID
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductImageSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
