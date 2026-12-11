(** The enum [SearchType].

The types of search items to perform search within.

{ul
 {- [`PRODUCT]: Returns matching products.}
 {- [`PAGE]: Returns matching pages.}
 {- [`ARTICLE]: Returns matching articles.}} *)

type t = Types.search_type

let to_string : t -> string = function
  | `PRODUCT -> "PRODUCT"
  | `PAGE -> "PAGE"
  | `ARTICLE -> "ARTICLE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PRODUCT" -> `PRODUCT
  | "PAGE" -> `PAGE
  | "ARTICLE" -> `ARTICLE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SearchType" ~dec:of_string ~enc:to_string Jsont.string))
