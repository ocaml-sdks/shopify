(** The input object [CustomerEmailMarketingConsentInput].

Information that describes when a customer consented to receiving marketing material by email. *)

open Graphql_select

type t = Types.customer_email_marketing_consent_input

(** [make ()] is the input object with the fields given.

{ul
 {- [marketing_opt_in_level]: The customer opt-in level at the time of subscribing to marketing material.}
 {- [marketing_state]: The marketing state to set. Accepted values: SUBSCRIBED, UNSUBSCRIBED, and PENDING. NOT_SUBSCRIBED, REDACTED, and INVALID are rejected if sent as input.}
 {- [consent_updated_at]: The latest date and time when the customer consented or objected to receiving marketing material by email.}
 {- [source_location_id]: Identifies the location where the customer consented to receiving marketing material by email.}} *)
let make ?marketing_opt_in_level ~marketing_state ?consent_updated_at
    ?source_location_id () : t =
  Input.make
    [
      Input.opt "marketingOptInLevel" Customer_marketing_opt_in_level.jsont
        marketing_opt_in_level;
      Input.field "marketingState" Customer_email_marketing_state.jsont
        marketing_state;
      Input.opt "consentUpdatedAt" Scalar.date_time consent_updated_at;
      Input.opt "sourceLocationId" Id.jsont source_location_id;
    ]

(** [clear_marketing_opt_in_level t] is [t] with [marketingOptInLevel] set to [null]. *)
let clear_marketing_opt_in_level (t : t) : t =
  Input.clear "marketingOptInLevel" t

(** [clear_consent_updated_at t] is [t] with [consentUpdatedAt] set to [null]. *)
let clear_consent_updated_at (t : t) : t = Input.clear "consentUpdatedAt" t

(** [clear_source_location_id t] is [t] with [sourceLocationId] set to [null]. *)
let clear_source_location_id (t : t) : t = Input.clear "sourceLocationId" t
