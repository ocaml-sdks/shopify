(** The enum [MediaPreviewImageStatus].

The possible statuses for a media preview image.

{ul
 {- [`UPLOADED]: Preview image is uploaded but not yet processed.}
 {- [`PROCESSING]: Preview image is being processed.}
 {- [`READY]: Preview image is ready to be displayed.}
 {- [`FAILED]: Preview image processing has failed.}} *)

type t = Types.media_preview_image_status

let to_string : t -> string = function
  | `UPLOADED -> "UPLOADED"
  | `PROCESSING -> "PROCESSING"
  | `READY -> "READY"
  | `FAILED -> "FAILED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UPLOADED" -> `UPLOADED
  | "PROCESSING" -> `PROCESSING
  | "READY" -> `READY
  | "FAILED" -> `FAILED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MediaPreviewImageStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
