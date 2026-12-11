(** The enum [SearchUnavailableProductsType].

Specifies whether to display results for unavailable products.

{ul
 {- [`SHOW]: Show unavailable products in the order that they're found.}
 {- [`HIDE]: Exclude unavailable products.}
 {- [`LAST]: Show unavailable products after all other matching results. This is the default.}} *)

type t = Types.search_unavailable_products_type

let to_string : t -> string = function
  | `SHOW -> "SHOW"
  | `HIDE -> "HIDE"
  | `LAST -> "LAST"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SHOW" -> `SHOW
  | "HIDE" -> `HIDE
  | "LAST" -> `LAST
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SearchUnavailableProductsType" ~dec:of_string
         ~enc:to_string Jsont.string))
