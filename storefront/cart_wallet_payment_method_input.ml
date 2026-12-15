(** The input object [CartWalletPaymentMethodInput].

The input fields for submitting wallet payment method information for checkout. *)

open Graphql_select

type t = Types.cart_wallet_payment_method_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_apple_pay_wallet_content]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [apple_pay_wallet_content]: The payment method information for the Apple Pay wallet.}
 {- [shop_pay_wallet_content]: The payment method information for the Shop Pay wallet.}} *)
let make ?apple_pay_wallet_content ?shop_pay_wallet_content () : t =
  Input.make
    [
      Input.opt "applePayWalletContent" Input.jsont
        (apple_pay_wallet_content : Types.apple_pay_wallet_content_input option);
      Input.opt "shopPayWalletContent" Input.jsont
        (shop_pay_wallet_content : Types.shop_pay_wallet_content_input option);
    ]

(** [clear_apple_pay_wallet_content t] is [t] with the field [applePayWalletContent] set to [null], whatever [make] gave it. This is not the same as leaving [~apple_pay_wallet_content] out of [make]: see {!make}. *)
let clear_apple_pay_wallet_content (t : t) : t =
  Input.clear "applePayWalletContent" t

(** [clear_shop_pay_wallet_content t] is [t] with the field [shopPayWalletContent] set to [null], whatever [make] gave it. This is not the same as leaving [~shop_pay_wallet_content] out of [make]: see {!make}. *)
let clear_shop_pay_wallet_content (t : t) : t =
  Input.clear "shopPayWalletContent" t
