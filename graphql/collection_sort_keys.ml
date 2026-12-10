(** The enum [CollectionSortKeys].

The set of valid sort keys for the Collection query.

{ul
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}
 {- [`TITLE]: Sort by the [title] value.}
 {- [`UPDATED_AT]: Sort by the [updated_at] value.}} *)

type t = Types.collection_sort_keys

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `ID -> "ID"
  | `RELEVANCE -> "RELEVANCE"
  | `TITLE -> "TITLE"
  | `UPDATED_AT -> "UPDATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "ID" -> `ID
  | "RELEVANCE" -> `RELEVANCE
  | "TITLE" -> `TITLE
  | "UPDATED_AT" -> `UPDATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
