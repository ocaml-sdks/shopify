(** The enum [ProductMediaSortKeys].

The set of valid sort keys for the ProductMedia query.

{ul
 {- [`POSITION]: Sort by the [position] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.product_media_sort_keys

let to_string : t -> string = function
  | `POSITION -> "POSITION"
  | `ID -> "ID"
  | `CREATED_AT -> "CREATED_AT"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "POSITION" -> `POSITION
  | "ID" -> `ID
  | "CREATED_AT" -> `CREATED_AT
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductMediaSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
