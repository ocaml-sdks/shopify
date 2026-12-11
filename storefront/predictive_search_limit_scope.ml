(** The enum [PredictiveSearchLimitScope].

Decides the distribution of results.

{ul
 {- [`ALL]: Return results up to limit across all types.}
 {- [`EACH]: Return results up to limit per type.}} *)

type t = Types.predictive_search_limit_scope

let to_string : t -> string = function
  | `ALL -> "ALL"
  | `EACH -> "EACH"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALL" -> `ALL
  | "EACH" -> `EACH
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PredictiveSearchLimitScope" ~dec:of_string
         ~enc:to_string Jsont.string))
