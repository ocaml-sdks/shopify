(** The enum [MediaContentType].

The possible content types for a media object.

{ul
 {- [`EXTERNAL_VIDEO]: An externally hosted video.}
 {- [`IMAGE]: A Shopify hosted image.}
 {- [`MODEL_3D]: A 3d model.}
 {- [`VIDEO]: A Shopify hosted video.}} *)

type t = Types.media_content_type

let to_string : t -> string = function
  | `EXTERNAL_VIDEO -> "EXTERNAL_VIDEO"
  | `IMAGE -> "IMAGE"
  | `MODEL_3D -> "MODEL_3D"
  | `VIDEO -> "VIDEO"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EXTERNAL_VIDEO" -> `EXTERNAL_VIDEO
  | "IMAGE" -> `IMAGE
  | "MODEL_3D" -> `MODEL_3D
  | "VIDEO" -> `VIDEO
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MediaContentType" ~dec:of_string ~enc:to_string
         Jsont.string))
