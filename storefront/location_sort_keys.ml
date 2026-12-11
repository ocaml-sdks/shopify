(** The enum [LocationSortKeys].

The set of valid sort keys for the Location query.

{ul
 {- [`ID]: Sort by the [id] value.}
 {- [`NAME]: Sort by the [name] value.}
 {- [`CITY]: Sort by the [city] value.}
 {- [`DISTANCE]: Sort by the [distance] value.}
 {- [`CREATED_AT]: Sort by the [created_at] value.}} *)

type t = Types.location_sort_keys

let to_string : t -> string = function
  | `ID -> "ID"
  | `NAME -> "NAME"
  | `CITY -> "CITY"
  | `DISTANCE -> "DISTANCE"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ID" -> `ID
  | "NAME" -> `NAME
  | "CITY" -> `CITY
  | "DISTANCE" -> `DISTANCE
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"LocationSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
