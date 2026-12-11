(** The enum [MediaPresentationFormat].

The possible formats for a media presentation.

{ul
 {- [`MODEL_VIEWER]: A model viewer presentation.}
 {- [`IMAGE]: A media image presentation.}} *)

type t = Types.media_presentation_format

let to_string : t -> string = function
  | `MODEL_VIEWER -> "MODEL_VIEWER"
  | `IMAGE -> "IMAGE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MODEL_VIEWER" -> `MODEL_VIEWER
  | "IMAGE" -> `IMAGE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MediaPresentationFormat" ~dec:of_string ~enc:to_string
         Jsont.string))
