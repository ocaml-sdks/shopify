(** The enum [CustomerEmailAddressMarketingState].

Possible marketing states for the customer’s email address.

{ul
 {- [`INVALID]: The customer’s email address marketing state is invalid.}
 {- [`NOT_SUBSCRIBED]: The customer is not subscribed to email marketing.}
 {- [`PENDING]: The customer is in the process of subscribing to email marketing.}
 {- [`SUBSCRIBED]: The customer is subscribed to email marketing.}
 {- [`UNSUBSCRIBED]: The customer is not subscribed to email marketing but was previously subscribed.}} *)

type t = Types.customer_email_address_marketing_state

let to_string : t -> string = function
  | `INVALID -> "INVALID"
  | `NOT_SUBSCRIBED -> "NOT_SUBSCRIBED"
  | `PENDING -> "PENDING"
  | `SUBSCRIBED -> "SUBSCRIBED"
  | `UNSUBSCRIBED -> "UNSUBSCRIBED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INVALID" -> `INVALID
  | "NOT_SUBSCRIBED" -> `NOT_SUBSCRIBED
  | "PENDING" -> `PENDING
  | "SUBSCRIBED" -> `SUBSCRIBED
  | "UNSUBSCRIBED" -> `UNSUBSCRIBED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CustomerEmailAddressMarketingState" ~dec:of_string
         ~enc:to_string Jsont.string))
