(** The enum [BlogSortKeys].

The set of valid sort keys for the Blog query.

{ul
 {- [`HANDLE]: Sort by the [handle] value.}
 {- [`TITLE]: Sort by the [title] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.blog_sort_keys

let to_string : t -> string = function
  | `HANDLE -> "HANDLE"
  | `TITLE -> "TITLE"
  | `ID -> "ID"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "HANDLE" -> `HANDLE
  | "TITLE" -> `TITLE
  | "ID" -> `ID
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"BlogSortKeys" ~dec:of_string ~enc:to_string Jsont.string))
