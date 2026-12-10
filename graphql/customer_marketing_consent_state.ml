(** The enum [CustomerMarketingConsentState].

The valid marketing consent states for a customer on a specific marketing channel. The {{:https://shopify.dev/docs/api/admin-graphql/latest/interfaces/CustomerMarketingConsent} [CustomerMarketingConsent]} interface and channel-specific consent mutations use these values.

{ul
 {- [`NEVER_SUBSCRIBED]: The customer has never subscribed to marketing on this channel. This is the default state for any channel the customer hasn't interacted with. Read-only: can't be set as an input.}
 {- [`PENDING]: The customer is in the process of subscribing to marketing on this channel, for example, pending an opt-in confirmation.}
 {- [`SUBSCRIBED]: The customer is subscribed to marketing on this channel.}
 {- [`UNSUBSCRIBED]: The customer isn't currently subscribed to marketing on this channel but was previously subscribed.}
 {- [`REDACTED]: The customer's personal data is erased. This value is internally-set and read-only.}} *)

type t = Types.customer_marketing_consent_state

let to_string : t -> string = function
  | `NEVER_SUBSCRIBED -> "NEVER_SUBSCRIBED"
  | `PENDING -> "PENDING"
  | `SUBSCRIBED -> "SUBSCRIBED"
  | `UNSUBSCRIBED -> "UNSUBSCRIBED"
  | `REDACTED -> "REDACTED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NEVER_SUBSCRIBED" -> `NEVER_SUBSCRIBED
  | "PENDING" -> `PENDING
  | "SUBSCRIBED" -> `SUBSCRIBED
  | "UNSUBSCRIBED" -> `UNSUBSCRIBED
  | "REDACTED" -> `REDACTED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CustomerMarketingConsentState" ~dec:of_string
         ~enc:to_string Jsont.string))
