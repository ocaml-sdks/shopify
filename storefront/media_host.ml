(** The enum [MediaHost].

Host for a Media Resource.

{ul
 {- [`YOUTUBE]: Host for YouTube embedded videos.}
 {- [`VIMEO]: Host for Vimeo embedded videos.}} *)

type t = Types.media_host

let to_string : t -> string = function
  | `YOUTUBE -> "YOUTUBE"
  | `VIMEO -> "VIMEO"
  | `Unknown s -> s

let of_string : string -> t = function
  | "YOUTUBE" -> `YOUTUBE
  | "VIMEO" -> `VIMEO
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MediaHost" ~dec:of_string ~enc:to_string Jsont.string))
