(** The object type [CustomerEmailAddress].

A customer's email address with marketing consent. This includes the email address, marketing subscription status, and opt-in level according to {{:https://www.m3aawg.org/news/updated-m3aawg-best-practices-for-senders-urge-opt-in-only-mailings-address-sender-transparency} M3AAWG best practices guidelines}.

It also provides the timestamp of when customers last updated marketing consent and URLs for unsubscribing from marketing emails or opting in or out of email open tracking. The {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/CustomerEmailAddress#field-CustomerEmailAddress.fields.sourceLocation} [sourceLocation]} field indicates where the customer consented to receive marketing material. *)

open Graphql_select

type t = Types.customer_email_address

(** The customer's default email address. *)
let email_address : (string, t) Selection.t =
  Field.scalar "emailAddress" "String" Field.(non_null named) Jsont.string

(** Whether the customer has subscribed to email marketing. *)
let marketing_state :
    (Types.customer_email_address_marketing_state, t) Selection.t =
  Field.scalar "marketingState" "CustomerEmailAddressMarketingState"
    Field.(non_null named)
    Customer_email_address_marketing_state.jsont
