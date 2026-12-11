(** The enum [SearchPrefixQueryType].

For page and article results, specifies whether to match partial words on the last search term. Product results match partial words automatically.

{ul
 {- [`LAST]: For page and article results, match partial words on the last search term.}
 {- [`NONE]: For page and article results, don't match partial words on the last search term.}} *)

type t = Types.search_prefix_query_type

let to_string : t -> string = function
  | `LAST -> "LAST"
  | `NONE -> "NONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LAST" -> `LAST
  | "NONE" -> `NONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SearchPrefixQueryType" ~dec:of_string ~enc:to_string
         Jsont.string))
