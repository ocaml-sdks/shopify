(** The enum [CustomerEmailMarketingState].

The possible email marketing states for a customer.

{ul
 {- [`NOT_SUBSCRIBED]: Default state for customers who have never subscribed to email marketing. This value cannot be set via the mutation; use UNSUBSCRIBED instead to indicate a customer has opted out.}
 {- [`PENDING]: The customer is in the process of subscribing to email marketing.}
 {- [`SUBSCRIBED]: The customer is subscribed to email marketing.}
 {- [`UNSUBSCRIBED]: The customer isn't currently subscribed to email marketing but was previously subscribed.}
 {- [`REDACTED]: The customer's personal data is erased. This value is internally-set and read-only.}
 {- [`INVALID]: This value is internally-set and read-only.}} *)

type t = Types.customer_email_marketing_state

let to_string : t -> string = function
  | `NOT_SUBSCRIBED -> "NOT_SUBSCRIBED"
  | `PENDING -> "PENDING"
  | `SUBSCRIBED -> "SUBSCRIBED"
  | `UNSUBSCRIBED -> "UNSUBSCRIBED"
  | `REDACTED -> "REDACTED"
  | `INVALID -> "INVALID"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NOT_SUBSCRIBED" -> `NOT_SUBSCRIBED
  | "PENDING" -> `PENDING
  | "SUBSCRIBED" -> `SUBSCRIBED
  | "UNSUBSCRIBED" -> `UNSUBSCRIBED
  | "REDACTED" -> `REDACTED
  | "INVALID" -> `INVALID
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CustomerEmailMarketingState" ~dec:of_string
         ~enc:to_string Jsont.string))
