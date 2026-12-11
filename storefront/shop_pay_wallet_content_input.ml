(** The input object [ShopPayWalletContentInput].

The input fields for submitting Shop Pay payment method information for checkout. *)

open Graphql_select

type t = Types.shop_pay_wallet_content_input

(** [make ()] is the input object with the fields given.

{ul
 {- [billing_address]: The customer's billing address.}
 {- [session_token]: Session token for transaction.}} *)
let make ~(billing_address : Types.mailing_address_input) ~session_token () : t
    =
  Input.make
    [
      Input.field "billingAddress" Input.jsont billing_address;
      Input.field "sessionToken" Jsont.string session_token;
    ]
