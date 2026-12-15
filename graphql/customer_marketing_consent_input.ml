(** The input object [CustomerMarketingConsentInput].

The input fields for marketing consent information when a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer} customer} consents to receive marketing material on a specific channel. Channel-specific consent mutations like {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/customerWhatsAppMarketingConsentUpdate} [customerWhatsAppMarketingConsentUpdate]} use this input. *)

open Graphql_select

type t = Types.customer_marketing_consent_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~state () |> clear_opt_in_level]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_opt_in_level t] is [t] with the field [optInLevel] set to [null], whatever [make] gave it. This is not the same as leaving [~opt_in_level] out of [make]: see {!make}. *)
let clear_opt_in_level (t : t) : t = Input.clear "optInLevel" t

(** [clear_updated_at t] is [t] with the field [updatedAt] set to [null], whatever [make] gave it. This is not the same as leaving [~updated_at] out of [make]: see {!make}. *)
let clear_updated_at (t : t) : t = Input.clear "updatedAt" t

(** [clear_source_location_id t] is [t] with the field [sourceLocationId] set to [null], whatever [make] gave it. This is not the same as leaving [~source_location_id] out of [make]: see {!make}. *)
let clear_source_location_id (t : t) : t = Input.clear "sourceLocationId" t
