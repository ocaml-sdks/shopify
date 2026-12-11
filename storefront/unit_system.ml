(** The enum [UnitSystem].

Systems of weights and measures.

{ul
 {- [`IMPERIAL_SYSTEM]: Imperial system of weights and measures.}
 {- [`METRIC_SYSTEM]: Metric system of weights and measures.}} *)

type t = Types.unit_system

let to_string : t -> string = function
  | `IMPERIAL_SYSTEM -> "IMPERIAL_SYSTEM"
  | `METRIC_SYSTEM -> "METRIC_SYSTEM"
  | `Unknown s -> s

let of_string : string -> t = function
  | "IMPERIAL_SYSTEM" -> `IMPERIAL_SYSTEM
  | "METRIC_SYSTEM" -> `METRIC_SYSTEM
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"UnitSystem" ~dec:of_string ~enc:to_string Jsont.string))
