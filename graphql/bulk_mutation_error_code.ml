(** The enum [BulkMutationErrorCode].

Possible error codes that can be returned by [BulkMutationUserError].

{ul
 {- [`OPERATION_IN_PROGRESS]: The operation did not run because another bulk mutation is already running. {{:https://shopify.dev/api/usage/bulk-operations/imports#wait-for-the-operation-to-finish} Wait for the operation to finish} before retrying this operation.}
 {- [`INVALID_MUTATION]: The operation did not run because the mutation is invalid. Check your mutation syntax and try again.}
 {- [`INVALID_STAGED_UPLOAD_FILE]: The JSONL file submitted via the [stagedUploadsCreate] mutation is invalid. Update the file and try again.}
 {- [`NO_SUCH_FILE]: The JSONL file could not be found. Try {{:https://shopify.dev/api/usage/bulk-operations/imports#generate-the-uploaded-url-and-parameters} uploading the file} again, and check that you've entered the URL correctly for the [stagedUploadPath] mutation argument.}
 {- [`INTERNAL_FILE_SERVER_ERROR]: There was a problem reading the JSONL file. This error might be intermittent, so you can try performing the same query again.}
 {- [`LIMIT_REACHED]: Bulk operations limit reached. Please try again later.}} *)

type t = Types.bulk_mutation_error_code

let to_string : t -> string = function
  | `OPERATION_IN_PROGRESS -> "OPERATION_IN_PROGRESS"
  | `INVALID_MUTATION -> "INVALID_MUTATION"
  | `INVALID_STAGED_UPLOAD_FILE -> "INVALID_STAGED_UPLOAD_FILE"
  | `NO_SUCH_FILE -> "NO_SUCH_FILE"
  | `INTERNAL_FILE_SERVER_ERROR -> "INTERNAL_FILE_SERVER_ERROR"
  | `LIMIT_REACHED -> "LIMIT_REACHED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OPERATION_IN_PROGRESS" -> `OPERATION_IN_PROGRESS
  | "INVALID_MUTATION" -> `INVALID_MUTATION
  | "INVALID_STAGED_UPLOAD_FILE" -> `INVALID_STAGED_UPLOAD_FILE
  | "NO_SUCH_FILE" -> `NO_SUCH_FILE
  | "INTERNAL_FILE_SERVER_ERROR" -> `INTERNAL_FILE_SERVER_ERROR
  | "LIMIT_REACHED" -> `LIMIT_REACHED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"BulkMutationErrorCode" ~dec:of_string ~enc:to_string
         Jsont.string))
