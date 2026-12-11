(** The enum [SearchSortKeys].

The set of valid sort keys for the search query.

{ul
 {- [`PRICE]: Sort by the [price] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms.}} *)

type t = Types.search_sort_keys

let to_string : t -> string = function
  | `PRICE -> "PRICE"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PRICE" -> `PRICE
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SearchSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
