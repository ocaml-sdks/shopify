(** The enum [CountPrecision].

The precision of the value returned by a count field.

{ul
 {- [`EXACT]: The count is exactly the value. A write may not be reflected instantaneously.}
 {- [`AT_LEAST]: The count is at least the value. A limit was imposed and reached.}} *)

type t = Types.count_precision

let to_string : t -> string = function
  | `EXACT -> "EXACT"
  | `AT_LEAST -> "AT_LEAST"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EXACT" -> `EXACT
  | "AT_LEAST" -> `AT_LEAST
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CountPrecision" ~dec:of_string ~enc:to_string
         Jsont.string))
