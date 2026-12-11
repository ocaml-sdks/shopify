(** The enum [SellingPlanInterval].

Represents a valid selling plan interval.

{ul
 {- [`DAY]: Day interval.}
 {- [`MONTH]: Month interval.}
 {- [`WEEK]: Week interval.}
 {- [`YEAR]: Year interval.}} *)

type t = Types.selling_plan_interval

let to_string : t -> string = function
  | `DAY -> "DAY"
  | `MONTH -> "MONTH"
  | `WEEK -> "WEEK"
  | `YEAR -> "YEAR"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DAY" -> `DAY
  | "MONTH" -> `MONTH
  | "WEEK" -> `WEEK
  | "YEAR" -> `YEAR
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SellingPlanInterval" ~dec:of_string ~enc:to_string
         Jsont.string))
