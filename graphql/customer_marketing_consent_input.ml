(** The input object [CustomerMarketingConsentInput].

The input fields for marketing consent information when a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer} customer} consents to receive marketing material on a specific channel. Channel-specific consent mutations like {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/customerWhatsAppMarketingConsentUpdate} [customerWhatsAppMarketingConsentUpdate]} use this input. *)

open Graphql_select

type t = Types.customer_marketing_consent_input

(** [make ()] is the input object with the fields given.

{ul
 {- [state]: The {{:https://shopify.dev/docs/api/admin-graphql/latest/enums/CustomerMarketingConsentState} marketing consent state} to set for the customer on this channel.}
 {- [opt_in_level]: The {{:https://shopify.dev/docs/api/admin-graphql/latest/enums/CustomerMarketingOptInLevel} marketing subscription opt-in level} that was set when the customer consented to receive marketing information.}
 {- [updated_at]: The date and time when the customer consented to receive marketing material. If no date is provided, then the date and time when the consent information was sent is used.}
 {- [source_location_id]: Identifies the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} location} where the customer consented to receiving marketing material.}} *)
let make ~state ?opt_in_level ?updated_at ?source_location_id () : t =
  Input.make
    [
      Input.field "state" Customer_marketing_consent_state.jsont state;
      Input.opt "optInLevel" Customer_marketing_opt_in_level.jsont opt_in_level;
      Input.opt "updatedAt" Scalar.date_time updated_at;
      Input.opt "sourceLocationId" Id.jsont source_location_id;
    ]

(** [clear_opt_in_level t] is [t] with [optInLevel] set to [null]. *)
let clear_opt_in_level (t : t) : t = Input.clear "optInLevel" t

(** [clear_updated_at t] is [t] with [updatedAt] set to [null]. *)
let clear_updated_at (t : t) : t = Input.clear "updatedAt" t

(** [clear_source_location_id t] is [t] with [sourceLocationId] set to [null]. *)
let clear_source_location_id (t : t) : t = Input.clear "sourceLocationId" t
