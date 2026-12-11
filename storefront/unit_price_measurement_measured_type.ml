(** The enum [UnitPriceMeasurementMeasuredType].

The accepted types of unit of measurement.

{ul
 {- [`VOLUME]: Unit of measurements representing volumes.}
 {- [`WEIGHT]: Unit of measurements representing weights.}
 {- [`LENGTH]: Unit of measurements representing lengths.}
 {- [`AREA]: Unit of measurements representing areas.}
 {- [`COUNT]: Unit of measurements representing counts.}
 {- [`UNKNOWN]: The type of measurement is unknown. Upgrade to the latest version of the API to resolve this type.}} *)

type t = Types.unit_price_measurement_measured_type

let to_string : t -> string = function
  | `VOLUME -> "VOLUME"
  | `WEIGHT -> "WEIGHT"
  | `LENGTH -> "LENGTH"
  | `AREA -> "AREA"
  | `COUNT -> "COUNT"
  | `UNKNOWN -> "UNKNOWN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "VOLUME" -> `VOLUME
  | "WEIGHT" -> `WEIGHT
  | "LENGTH" -> `LENGTH
  | "AREA" -> `AREA
  | "COUNT" -> `COUNT
  | "UNKNOWN" -> `UNKNOWN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"UnitPriceMeasurementMeasuredType" ~dec:of_string
         ~enc:to_string Jsont.string))
