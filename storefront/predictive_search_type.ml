(** The enum [PredictiveSearchType].

The types of search items to perform predictive search on.

{ul
 {- [`COLLECTION]: Returns matching collections.}
 {- [`PRODUCT]: Returns matching products.}
 {- [`PAGE]: Returns matching pages.}
 {- [`ARTICLE]: Returns matching articles.}
 {- [`QUERY]: Returns matching query strings.}} *)

type t = Types.predictive_search_type

let to_string : t -> string = function
  | `COLLECTION -> "COLLECTION"
  | `PRODUCT -> "PRODUCT"
  | `PAGE -> "PAGE"
  | `ARTICLE -> "ARTICLE"
  | `QUERY -> "QUERY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "COLLECTION" -> `COLLECTION
  | "PRODUCT" -> `PRODUCT
  | "PAGE" -> `PAGE
  | "ARTICLE" -> `ARTICLE
  | "QUERY" -> `QUERY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PredictiveSearchType" ~dec:of_string ~enc:to_string
         Jsont.string))
