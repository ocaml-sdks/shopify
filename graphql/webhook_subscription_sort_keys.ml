(** The enum [WebhookSubscriptionSortKeys].

The set of valid sort keys for the WebhookSubscription query.

{ul
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`ID]: Sort by the [id] value.}} *)

type t = Types.webhook_subscription_sort_keys

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `ID -> "ID"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "ID" -> `ID
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"WebhookSubscriptionSortKeys" ~dec:of_string
         ~enc:to_string Jsont.string))
