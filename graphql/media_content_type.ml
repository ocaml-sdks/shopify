(** The enum [MediaContentType].

The possible content types for a media object.

{ul
 {- [`VIDEO]: A Shopify-hosted video.}
 {- [`EXTERNAL_VIDEO]: An externally hosted video.}
 {- [`MODEL_3D]: A 3d model.}
 {- [`IMAGE]: A Shopify-hosted image.}} *)

type t = Types.media_content_type

let to_string : t -> string = function
  | `VIDEO -> "VIDEO"
  | `EXTERNAL_VIDEO -> "EXTERNAL_VIDEO"
  | `MODEL_3D -> "MODEL_3D"
  | `IMAGE -> "IMAGE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "VIDEO" -> `VIDEO
  | "EXTERNAL_VIDEO" -> `EXTERNAL_VIDEO
  | "MODEL_3D" -> `MODEL_3D
  | "IMAGE" -> `IMAGE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MediaContentType" ~dec:of_string ~enc:to_string
         Jsont.string))
