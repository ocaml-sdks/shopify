(** The enum [ProductOperationStatus].

Represents the state of this product operation.

{ul
 {- [`CREATED]: Operation has been created.}
 {- [`ACTIVE]: Operation is currently running.}
 {- [`COMPLETE]: Operation is complete.}} *)

type t = Types.product_operation_status

let to_string : t -> string = function
  | `CREATED -> "CREATED"
  | `ACTIVE -> "ACTIVE"
  | `COMPLETE -> "COMPLETE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED" -> `CREATED
  | "ACTIVE" -> `ACTIVE
  | "COMPLETE" -> `COMPLETE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductOperationStatus" ~dec:of_string ~enc:to_string
         Jsont.string))
