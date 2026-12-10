(** The enum [BulkOperationUserErrorCode].

Possible error codes that can be returned by [BulkOperationUserError].

{ul
 {- [`OPERATION_IN_PROGRESS]: A bulk operation is already in progress.}
 {- [`INVALID]: The input value is invalid.}
 {- [`LIMIT_REACHED]: Bulk operations limit reached. Please try again later.}} *)

type t = Types.bulk_operation_user_error_code

let to_string : t -> string = function
  | `OPERATION_IN_PROGRESS -> "OPERATION_IN_PROGRESS"
  | `INVALID -> "INVALID"
  | `LIMIT_REACHED -> "LIMIT_REACHED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OPERATION_IN_PROGRESS" -> `OPERATION_IN_PROGRESS
  | "INVALID" -> `INVALID
  | "LIMIT_REACHED" -> `LIMIT_REACHED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"BulkOperationUserErrorCode" ~dec:of_string
         ~enc:to_string Jsont.string))
