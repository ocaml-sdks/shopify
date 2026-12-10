(** The enum [BulkOperationType].

The valid values for the bulk operation's type.

{ul
 {- [`QUERY]: The bulk operation is a query.}
 {- [`MUTATION]: The bulk operation is a mutation.}} *)

type t = Types.bulk_operation_type

let to_string : t -> string = function
  | `QUERY -> "QUERY"
  | `MUTATION -> "MUTATION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "QUERY" -> `QUERY
  | "MUTATION" -> `MUTATION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"BulkOperationType" ~dec:of_string ~enc:to_string
         Jsont.string))
