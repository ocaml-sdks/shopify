(** The enum [FilterPresentation].

Defines how to present the filter values, specifies the presentation of the filter.

{ul
 {- [`IMAGE]: Image presentation, filter values display an image.}
 {- [`SWATCH]: Swatch presentation, filter values display color or image patterns.}
 {- [`TEXT]: Text presentation, no additional visual display for filter values.}} *)

type t = Types.filter_presentation

let to_string : t -> string = function
  | `IMAGE -> "IMAGE"
  | `SWATCH -> "SWATCH"
  | `TEXT -> "TEXT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "IMAGE" -> `IMAGE
  | "SWATCH" -> `SWATCH
  | "TEXT" -> `TEXT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FilterPresentation" ~dec:of_string ~enc:to_string
         Jsont.string))
