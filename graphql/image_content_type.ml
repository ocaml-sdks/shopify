(** The enum [ImageContentType].

List of supported image content types.

{ul
 {- [`PNG]: A PNG image.}
 {- [`JPG]: A JPG image.}
 {- [`WEBP]: A WEBP image.}} *)

type t = Types.image_content_type

let to_string : t -> string = function
  | `PNG -> "PNG"
  | `JPG -> "JPG"
  | `WEBP -> "WEBP"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PNG" -> `PNG
  | "JPG" -> `JPG
  | "WEBP" -> `WEBP
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ImageContentType" ~dec:of_string ~enc:to_string
         Jsont.string))
