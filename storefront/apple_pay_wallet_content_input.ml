(** The input object [ApplePayWalletContentInput].

The input fields for submitting Apple Pay payment method information for checkout. *)

open Graphql_select

type t = Types.apple_pay_wallet_content_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~billing_address ~data ~header ~signature ~version () |> clear_last_digits]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [billing_address]: The customer's billing address.}
 {- [data]: The data for the Apple Pay wallet.}
 {- [header]: The header data for the Apple Pay wallet.}
 {- [last_digits]: The last digits of the card used to create the payment.}
 {- [signature]: The signature for the Apple Pay wallet.}
 {- [version]: The version for the Apple Pay wallet.}} *)
let make ~(billing_address : Types.mailing_address_input) ~data
    ~(header : Types.apple_pay_wallet_header_input) ?last_digits ~signature
    ~version () : t =
  Input.make
    [
      Input.field "billingAddress" Input.jsont billing_address;
      Input.field "data" Jsont.string data;
      Input.field "header" Input.jsont header;
      Input.opt "lastDigits" Jsont.string last_digits;
      Input.field "signature" Jsont.string signature;
      Input.field "version" Jsont.string version;
    ]

(** [clear_last_digits t] is [t] with the field [lastDigits] set to [null], whatever [make] gave it. This is not the same as leaving [~last_digits] out of [make]: see {!make}. *)
let clear_last_digits (t : t) : t = Input.clear "lastDigits" t
