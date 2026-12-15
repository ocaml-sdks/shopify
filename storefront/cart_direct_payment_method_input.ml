(** The input object [CartDirectPaymentMethodInput].

The input fields for submitting direct payment method information for checkout. *)

open Graphql_select

type t = Types.cart_direct_payment_method_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~billing_address ~session_id () |> clear_card_source]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [billing_address]: The customer's billing address.}
 {- [session_id]: The session ID for the direct payment method used to create the payment.}
 {- [card_source]: The source of the credit card payment.}
 {- [accepted_subscription_terms]: Indicates if the customer has accepted the subscription terms. Defaults to false.}} *)
let make ~(billing_address : Types.mailing_address_input) ~session_id
    ?card_source ?accepted_subscription_terms () : t =
  Input.make
    [
      Input.field "billingAddress" Input.jsont billing_address;
      Input.field "sessionId" Jsont.string session_id;
      Input.opt "cardSource" Cart_card_source.jsont card_source;
      Input.opt "acceptedSubscriptionTerms" Jsont.bool
        accepted_subscription_terms;
    ]

(** [clear_card_source t] is [t] with the field [cardSource] set to [null], whatever [make] gave it. This is not the same as leaving [~card_source] out of [make]: see {!make}. *)
let clear_card_source (t : t) : t = Input.clear "cardSource" t

(** [clear_accepted_subscription_terms t] is [t] with the field [acceptedSubscriptionTerms] set to [null], whatever [make] gave it. This is not the same as leaving [~accepted_subscription_terms] out of [make]: see {!make}. *)
let clear_accepted_subscription_terms (t : t) : t =
  Input.clear "acceptedSubscriptionTerms" t
