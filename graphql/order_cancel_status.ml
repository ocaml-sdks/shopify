(** The enum [OrderCancelStatus].

Represents the status of the order's cancellation request.

{ul
 {- [`STARTED]: The order cancellation has been initiated.}
 {- [`SUCCEEDED]: The order cancellation has been completed successfully.}
 {- [`FAILED]: The order cancellation has failed.}} *)

type t = Types.order_cancel_status

let to_string : t -> string = function
  | `STARTED -> "STARTED"
  | `SUCCEEDED -> "SUCCEEDED"
  | `FAILED -> "FAILED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "STARTED" -> `STARTED
  | "SUCCEEDED" -> `SUCCEEDED
  | "FAILED" -> `FAILED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderCancelStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
