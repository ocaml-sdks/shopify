(** The enum [CropRegion].

The part of the image that should remain after cropping.

{ul
 {- [`CENTER]: Keep the center of the image.}
 {- [`TOP]: Keep the top of the image.}
 {- [`BOTTOM]: Keep the bottom of the image.}
 {- [`LEFT]: Keep the left of the image.}
 {- [`RIGHT]: Keep the right of the image.}} *)

type t = Types.crop_region

let to_string : t -> string = function
  | `CENTER -> "CENTER"
  | `TOP -> "TOP"
  | `BOTTOM -> "BOTTOM"
  | `LEFT -> "LEFT"
  | `RIGHT -> "RIGHT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CENTER" -> `CENTER
  | "TOP" -> `TOP
  | "BOTTOM" -> `BOTTOM
  | "LEFT" -> `LEFT
  | "RIGHT" -> `RIGHT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CropRegion" ~dec:of_string ~enc:to_string Jsont.string))
