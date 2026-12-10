(** The enum [BulkOperationErrorCode].

Error codes for failed bulk operations.

{ul
 {- [`ACCESS_DENIED]: The provided operation [query] returned access denied due to missing {{:https://shopify.dev/api/usage/access-scopes} access scopes}. Review the requested object permissions and execute the query as a normal non-bulk GraphQL request to see more details.}
 {- [`INTERNAL_SERVER_ERROR]: The operation resulted in partial or incomplete data due to internal server errors during execution. These errors might be intermittent, so you can try performing the same query again.}
 {- [`TIMEOUT]: The operation resulted in partial or incomplete data due to query timeouts during execution. In some cases, timeouts can be avoided by modifying your [query] to select fewer fields.}} *)

type t = Types.bulk_operation_error_code

let to_string : t -> string = function
  | `ACCESS_DENIED -> "ACCESS_DENIED"
  | `INTERNAL_SERVER_ERROR -> "INTERNAL_SERVER_ERROR"
  | `TIMEOUT -> "TIMEOUT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ACCESS_DENIED" -> `ACCESS_DENIED
  | "INTERNAL_SERVER_ERROR" -> `INTERNAL_SERVER_ERROR
  | "TIMEOUT" -> `TIMEOUT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"BulkOperationErrorCode" ~dec:of_string ~enc:to_string
         Jsont.string))
