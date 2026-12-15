(** The input object [CustomerSmsMarketingConsentInput].

The marketing consent information when the customer consented to receiving marketing material by SMS. *)

open Graphql_select

type t = Types.customer_sms_marketing_consent_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~marketing_state () |> clear_marketing_opt_in_level]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [marketing_opt_in_level]: The marketing subscription opt-in level that was set when the customer consented to receive marketing information.}
 {- [marketing_state]: The current SMS marketing state for the customer.}
 {- [consent_updated_at]: The date and time when the customer consented to receive marketing material by SMS. If no date is provided, then the date and time when the consent information was sent is used.}
 {- [source_location_id]: Identifies the location where the customer consented to receiving marketing material by SMS.}} *)
let make ?marketing_opt_in_level ~marketing_state ?consent_updated_at
    ?source_location_id () : t =
  Input.make
    [
      Input.opt "marketingOptInLevel" Customer_marketing_opt_in_level.jsont
        marketing_opt_in_level;
      Input.field "marketingState" Customer_sms_marketing_state.jsont
        marketing_state;
      Input.opt "consentUpdatedAt" Scalar.date_time consent_updated_at;
      Input.opt "sourceLocationId" Id.jsont source_location_id;
    ]

(** [clear_marketing_opt_in_level t] is [t] with the field [marketingOptInLevel] set to [null], whatever [make] gave it. This is not the same as leaving [~marketing_opt_in_level] out of [make]: see {!make}. *)
let clear_marketing_opt_in_level (t : t) : t =
  Input.clear "marketingOptInLevel" t

(** [clear_consent_updated_at t] is [t] with the field [consentUpdatedAt] set to [null], whatever [make] gave it. This is not the same as leaving [~consent_updated_at] out of [make]: see {!make}. *)
let clear_consent_updated_at (t : t) : t = Input.clear "consentUpdatedAt" t

(** [clear_source_location_id t] is [t] with the field [sourceLocationId] set to [null], whatever [make] gave it. This is not the same as leaving [~source_location_id] out of [make]: see {!make}. *)
let clear_source_location_id (t : t) : t = Input.clear "sourceLocationId" t
