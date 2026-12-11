(** The input object [CartFreePaymentMethodInput].

The input fields for submitting a billing address without a selected payment method. *)

open Graphql_select

type t = Types.cart_free_payment_method_input

(** [make ()] is the input object with the fields given.

{ul
 {- [billing_address]: The customer's billing address.}} *)
let make ~(billing_address : Types.mailing_address_input) () : t =
  Input.make [ Input.field "billingAddress" Input.jsont billing_address ]
