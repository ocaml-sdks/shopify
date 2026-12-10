(** The enum [CustomerSmsMarketingState].

The valid SMS marketing states for a customer’s phone number.

{ul
 {- [`NOT_SUBSCRIBED]: The customer hasn't subscribed to SMS marketing.}
 {- [`PENDING]: The customer is in the process of subscribing to SMS marketing.}
 {- [`SUBSCRIBED]: The customer is subscribed to SMS marketing.}
 {- [`UNSUBSCRIBED]: The customer isn't currently subscribed to SMS marketing but was previously subscribed.}
 {- [`REDACTED]: The customer's personal data is erased. This value is internally-set and read-only.}} *)

type t = Types.customer_sms_marketing_state

let to_string : t -> string = function
  | `NOT_SUBSCRIBED -> "NOT_SUBSCRIBED"
  | `PENDING -> "PENDING"
  | `SUBSCRIBED -> "SUBSCRIBED"
  | `UNSUBSCRIBED -> "UNSUBSCRIBED"
  | `REDACTED -> "REDACTED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NOT_SUBSCRIBED" -> `NOT_SUBSCRIBED
  | "PENDING" -> `PENDING
  | "SUBSCRIBED" -> `SUBSCRIBED
  | "UNSUBSCRIBED" -> `UNSUBSCRIBED
  | "REDACTED" -> `REDACTED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CustomerSmsMarketingState" ~dec:of_string ~enc:to_string
         Jsont.string))
