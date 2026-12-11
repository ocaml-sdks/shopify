(** The enum [MetafieldsSetUserErrorCode].

Possible error codes that can be returned by [MetafieldsSetUserError].

{ul
 {- [`BLANK]: The input value is blank.}
 {- [`INCLUSION]: The input value isn't included in the list.}
 {- [`LESS_THAN_OR_EQUAL_TO]: The input value should be less than or equal to the maximum value allowed.}
 {- [`PRESENT]: The input value needs to be blank.}
 {- [`TOO_SHORT]: The input value is too short.}
 {- [`TOO_LONG]: The input value is too long.}
 {- [`INVALID_OWNER]: The owner ID is invalid.}
 {- [`INVALID_VALUE]: The value is invalid for metafield type or for definition options.}
 {- [`INVALID_TYPE]: The type is invalid.}
 {- [`APP_NOT_AUTHORIZED]: The current app is not authorized to perform this action.}} *)

type t = Types.metafields_set_user_error_code

let to_string : t -> string = function
  | `BLANK -> "BLANK"
  | `INCLUSION -> "INCLUSION"
  | `LESS_THAN_OR_EQUAL_TO -> "LESS_THAN_OR_EQUAL_TO"
  | `PRESENT -> "PRESENT"
  | `TOO_SHORT -> "TOO_SHORT"
  | `TOO_LONG -> "TOO_LONG"
  | `INVALID_OWNER -> "INVALID_OWNER"
  | `INVALID_VALUE -> "INVALID_VALUE"
  | `INVALID_TYPE -> "INVALID_TYPE"
  | `APP_NOT_AUTHORIZED -> "APP_NOT_AUTHORIZED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "BLANK" -> `BLANK
  | "INCLUSION" -> `INCLUSION
  | "LESS_THAN_OR_EQUAL_TO" -> `LESS_THAN_OR_EQUAL_TO
  | "PRESENT" -> `PRESENT
  | "TOO_SHORT" -> `TOO_SHORT
  | "TOO_LONG" -> `TOO_LONG
  | "INVALID_OWNER" -> `INVALID_OWNER
  | "INVALID_VALUE" -> `INVALID_VALUE
  | "INVALID_TYPE" -> `INVALID_TYPE
  | "APP_NOT_AUTHORIZED" -> `APP_NOT_AUTHORIZED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MetafieldsSetUserErrorCode" ~dec:of_string
         ~enc:to_string Jsont.string))
