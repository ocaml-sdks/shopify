(** The enum [BulkOperationStatus].

The valid values for the status of a bulk operation.

{ul
 {- [`CANCELED]: The bulk operation has been canceled.}
 {- [`CANCELING]: Cancelation has been initiated on the bulk operation. There may be a short delay from when a cancelation starts until the operation is actually canceled.}
 {- [`COMPLETED]: The bulk operation has successfully completed.}
 {- [`CREATED]: The bulk operation has been created.}
 {- [`EXPIRED]: The bulk operation URL has expired.}
 {- [`FAILED]: The bulk operation has failed. For information on why the operation failed, use {{:https://shopify.dev/api/admin-graphql/latest/enums/bulkoperationerrorcode} BulkOperation.errorCode}.}
 {- [`RUNNING]: The bulk operation is running.}} *)

type t = Types.bulk_operation_status

let to_string : t -> string = function
  | `CANCELED -> "CANCELED"
  | `CANCELING -> "CANCELING"
  | `COMPLETED -> "COMPLETED"
  | `CREATED -> "CREATED"
  | `EXPIRED -> "EXPIRED"
  | `FAILED -> "FAILED"
  | `RUNNING -> "RUNNING"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CANCELED" -> `CANCELED
  | "CANCELING" -> `CANCELING
  | "COMPLETED" -> `COMPLETED
  | "CREATED" -> `CREATED
  | "EXPIRED" -> `EXPIRED
  | "FAILED" -> `FAILED
  | "RUNNING" -> `RUNNING
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"BulkOperationStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
