(** The enum [FulfillmentOrderSortKeys].

The set of valid sort keys for the FulfillmentOrder query.

{ul
 {- [`ID]: Sort by the [id] value.}
 {- [`UPDATED_AT]: Sort by the [updated_at] value.}} *)

type t = Types.fulfillment_order_sort_keys

let to_string : t -> string = function
  | `ID -> "ID"
  | `UPDATED_AT -> "UPDATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ID" -> `ID
  | "UPDATED_AT" -> `UPDATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FulfillmentOrderSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
