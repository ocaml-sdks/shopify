(** The input object [CartPaymentInput].

The input fields for updating the payment method that will be used to checkout. *)

open Graphql_select

type t = Types.cart_payment_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~amount () |> clear_source_identifier]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [amount]: The amount that the customer will be charged at checkout.}
 {- [source_identifier]: An ID of the order placed on the originating platform. Note that this value doesn't correspond to the Shopify Order ID.}
 {- [free_payment_method]: The input fields to use to checkout a cart without providing a payment method. Use this payment method input if the total cost of the cart is 0.}
 {- [direct_payment_method]: The input fields to use when checking out a cart with a direct payment method (like a credit card).}
 {- [wallet_payment_method]: The input fields to use when checking out a cart with a wallet payment method (like Shop Pay or Apple Pay).}} *)
let make ~(amount : Types.money_input) ?source_identifier ?free_payment_method
    ?direct_payment_method ?wallet_payment_method () : t =
  Input.make
    [
      Input.field "amount" Input.jsont amount;
      Input.opt "sourceIdentifier" Jsont.string source_identifier;
      Input.opt "freePaymentMethod" Input.jsont
        (free_payment_method : Types.cart_free_payment_method_input option);
      Input.opt "directPaymentMethod" Input.jsont
        (direct_payment_method : Types.cart_direct_payment_method_input option);
      Input.opt "walletPaymentMethod" Input.jsont
        (wallet_payment_method : Types.cart_wallet_payment_method_input option);
    ]

(** [clear_source_identifier t] is [t] with the field [sourceIdentifier] set to [null], whatever [make] gave it. This is not the same as leaving [~source_identifier] out of [make]: see {!make}. *)
let clear_source_identifier (t : t) : t = Input.clear "sourceIdentifier" t

(** [clear_free_payment_method t] is [t] with the field [freePaymentMethod] set to [null], whatever [make] gave it. This is not the same as leaving [~free_payment_method] out of [make]: see {!make}. *)
let clear_free_payment_method (t : t) : t = Input.clear "freePaymentMethod" t

(** [clear_direct_payment_method t] is [t] with the field [directPaymentMethod] set to [null], whatever [make] gave it. This is not the same as leaving [~direct_payment_method] out of [make]: see {!make}. *)
let clear_direct_payment_method (t : t) : t =
  Input.clear "directPaymentMethod" t

(** [clear_wallet_payment_method t] is [t] with the field [walletPaymentMethod] set to [null], whatever [make] gave it. This is not the same as leaving [~wallet_payment_method] out of [make]: see {!make}. *)
let clear_wallet_payment_method (t : t) : t =
  Input.clear "walletPaymentMethod" t
