(** The enum [MetafieldDeleteErrorCode].

Possible error codes that can be returned by [MetafieldDeleteUserError].

{ul
 {- [`INVALID_OWNER]: The owner ID is invalid.}
 {- [`METAFIELD_DOES_NOT_EXIST]: Metafield not found.}
 {- [`APP_NOT_AUTHORIZED]: The current app is not authorized to perform this action.}} *)

type t = Types.metafield_delete_error_code

let to_string : t -> string = function
  | `INVALID_OWNER -> "INVALID_OWNER"
  | `METAFIELD_DOES_NOT_EXIST -> "METAFIELD_DOES_NOT_EXIST"
  | `APP_NOT_AUTHORIZED -> "APP_NOT_AUTHORIZED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INVALID_OWNER" -> `INVALID_OWNER
  | "METAFIELD_DOES_NOT_EXIST" -> `METAFIELD_DOES_NOT_EXIST
  | "APP_NOT_AUTHORIZED" -> `APP_NOT_AUTHORIZED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MetafieldDeleteErrorCode" ~dec:of_string ~enc:to_string
         Jsont.string))
