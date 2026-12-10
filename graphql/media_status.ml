(** The enum [MediaStatus].

The possible statuses for a media object.

{ul
 {- [`UPLOADED]: Media has been uploaded but not yet processed.}
 {- [`PROCESSING]: Media is being processed.}
 {- [`READY]: Media is ready to be displayed.}
 {- [`FAILED]: Media processing has failed.}} *)

type t = Types.media_status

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
      (Jsont.map ~kind:"MediaStatus" ~dec:of_string ~enc:to_string Jsont.string))
