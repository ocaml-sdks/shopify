(** The enum [CollectionSortKeys].

The set of valid sort keys for the Collection query.

{ul
 {- [`TITLE]: Sort by the [title] value.}
 {- [`UPDATED_AT]: Sort by the [updated_at] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.collection_sort_keys

let to_string : t -> string = function
  | `TITLE -> "TITLE"
  | `UPDATED_AT -> "UPDATED_AT"
  | `ID -> "ID"
  | `CREATED_AT -> "CREATED_AT"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TITLE" -> `TITLE
  | "UPDATED_AT" -> `UPDATED_AT
  | "ID" -> `ID
  | "CREATED_AT" -> `CREATED_AT
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
