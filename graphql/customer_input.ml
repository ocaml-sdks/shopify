(** The input object [CustomerInput].

The input fields and values to use when creating or updating a customer. *)

open Graphql_select

type t = Types.customer_input

(** [make ()] is the input object with the fields given.

{ul
 {- [email]: The unique email address of the customer.}
 {- [first_name]: The customer's first name.}
 {- [id]: The ID of the customer to update.}
 {- [last_name]: The customer's last name.}
 {- [locale]: The customer's locale.}
 {- [metafields]: Additional metafields to associate to the customer.}
 {- [note]: A note about the customer.}
 {- [phone]: The unique phone number for the customer.}
 {- [tags]: A list of tags to associate with the customer. Can be an array or a comma-separated list. Example values: [["tag1", "tag2", "tag3"]], ["tag1, tag2, tag3"]

Updating [tags] overwrites any existing tags that were previously added to the customer. To add new tags without overwriting existing tags, use the {{:https://shopify.dev/api/admin-graphql/latest/mutations/tagsadd} tagsAdd} mutation.}
 {- [email_marketing_consent]: Information that describes when the customer consented to receiving marketing material by email. The [email] field is required when creating a customer with email marketing consent information.}
 {- [sms_marketing_consent]: The marketing consent information when the customer consented to receiving marketing material by SMS. The [phone] field is required when creating a customer with SMS marketing consent information.}
 {- [whats_app_marketing_consent]: The marketing consent information when the customer consented to receiving marketing material by WhatsApp. The [phone] field is required when creating a customer with WhatsApp marketing consent information.}
 {- [tax_exempt]: Whether the customer is exempt from paying taxes on their order.}
 {- [tax_exemptions]: The list of tax exemptions to apply to the customer.}
 {- [multipass_identifier]: A unique identifier for the customer that's used with Multipass login.}} *)
let make ?email ?first_name ?id ?last_name ?locale ?metafields ?note ?phone
    ?tags ?email_marketing_consent ?sms_marketing_consent
    ?whats_app_marketing_consent ?tax_exempt ?tax_exemptions
    ?multipass_identifier () : t =
  Input.make
    [
      Input.opt "email" Jsont.string email;
      Input.opt "firstName" Jsont.string first_name;
      Input.opt "id" Id.jsont id;
      Input.opt "lastName" Jsont.string last_name;
      Input.opt "locale" Jsont.string locale;
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields : Types.metafield_input list option);
      Input.opt "note" Jsont.string note;
      Input.opt "phone" Jsont.string phone;
      Input.opt "tags" (Jsont.list Jsont.string) tags;
      Input.opt "emailMarketingConsent" Input.jsont
        (email_marketing_consent
          : Types.customer_email_marketing_consent_input option);
      Input.opt "smsMarketingConsent" Input.jsont
        (sms_marketing_consent
          : Types.customer_sms_marketing_consent_input option);
      Input.opt "whatsAppMarketingConsent" Input.jsont
        (whats_app_marketing_consent
          : Types.customer_marketing_consent_input option);
      Input.opt "taxExempt" Jsont.bool tax_exempt;
      Input.opt "taxExemptions" (Jsont.list Tax_exemption.jsont) tax_exemptions;
      Input.opt "multipassIdentifier" Jsont.string multipass_identifier;
    ]

(** [clear_email t] is [t] with [email] set to [null]. *)
let clear_email (t : t) : t = Input.clear "email" t

(** [clear_first_name t] is [t] with [firstName] set to [null]. *)
let clear_first_name (t : t) : t = Input.clear "firstName" t

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_last_name t] is [t] with [lastName] set to [null]. *)
let clear_last_name (t : t) : t = Input.clear "lastName" t

(** [clear_locale t] is [t] with [locale] set to [null]. *)
let clear_locale (t : t) : t = Input.clear "locale" t

(** [clear_metafields t] is [t] with [metafields] set to [null]. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_note t] is [t] with [note] set to [null]. *)
let clear_note (t : t) : t = Input.clear "note" t

(** [clear_phone t] is [t] with [phone] set to [null]. *)
let clear_phone (t : t) : t = Input.clear "phone" t

(** [clear_tags t] is [t] with [tags] set to [null]. *)
let clear_tags (t : t) : t = Input.clear "tags" t

(** [clear_email_marketing_consent t] is [t] with [emailMarketingConsent] set to [null]. *)
let clear_email_marketing_consent (t : t) : t =
  Input.clear "emailMarketingConsent" t

(** [clear_sms_marketing_consent t] is [t] with [smsMarketingConsent] set to [null]. *)
let clear_sms_marketing_consent (t : t) : t =
  Input.clear "smsMarketingConsent" t

(** [clear_whats_app_marketing_consent t] is [t] with [whatsAppMarketingConsent] set to [null]. *)
let clear_whats_app_marketing_consent (t : t) : t =
  Input.clear "whatsAppMarketingConsent" t

(** [clear_tax_exempt t] is [t] with [taxExempt] set to [null]. *)
let clear_tax_exempt (t : t) : t = Input.clear "taxExempt" t

(** [clear_tax_exemptions t] is [t] with [taxExemptions] set to [null]. *)
let clear_tax_exemptions (t : t) : t = Input.clear "taxExemptions" t

(** [clear_multipass_identifier t] is [t] with [multipassIdentifier] set to [null]. *)
let clear_multipass_identifier (t : t) : t = Input.clear "multipassIdentifier" t
