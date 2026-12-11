(** The enum [ArticleSortKeys].

The set of valid sort keys for the Article query.

{ul
 {- [`TITLE]: Sort by the [title] value.}
 {- [`BLOG_TITLE]: Sort by the [blog_title] value.}
 {- [`AUTHOR]: Sort by the [author] value.}
 {- [`UPDATED_AT]: Sort by the [updated_at] value.}
 {- [`PUBLISHED_AT]: Sort by the [published_at] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.article_sort_keys

let to_string : t -> string = function
  | `TITLE -> "TITLE"
  | `BLOG_TITLE -> "BLOG_TITLE"
  | `AUTHOR -> "AUTHOR"
  | `UPDATED_AT -> "UPDATED_AT"
  | `PUBLISHED_AT -> "PUBLISHED_AT"
  | `ID -> "ID"
  | `CREATED_AT -> "CREATED_AT"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TITLE" -> `TITLE
  | "BLOG_TITLE" -> `BLOG_TITLE
  | "AUTHOR" -> `AUTHOR
  | "UPDATED_AT" -> `UPDATED_AT
  | "PUBLISHED_AT" -> `PUBLISHED_AT
  | "ID" -> `ID
  | "CREATED_AT" -> `CREATED_AT
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ArticleSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
