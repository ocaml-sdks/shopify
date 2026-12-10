(** The enum [MetafieldDefinitionPinnedStatus].

Possible metafield definition pinned statuses.

{ul
 {- [`ANY]: All metafield definitions.}
 {- [`PINNED]: Only metafield definitions that are pinned.}
 {- [`UNPINNED]: Only metafield definitions that are not pinned.}} *)

type t = Types.metafield_definition_pinned_status

let to_string : t -> string = function
  | `ANY -> "ANY"
  | `PINNED -> "PINNED"
  | `UNPINNED -> "UNPINNED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ANY" -> `ANY
  | "PINNED" -> `PINNED
  | "UNPINNED" -> `UNPINNED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MetafieldDefinitionPinnedStatus" ~dec:of_string
         ~enc:to_string Jsont.string))
