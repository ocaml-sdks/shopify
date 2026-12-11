(** The input object [CartPreferencesInput].

The input fields represent preferences for the buyer that is interacting with the cart. *)

open Graphql_select

type t = Types.cart_preferences_input

(** [make ()] is the input object with the fields given.

{ul
 {- [delivery]: Delivery preferences can be used to prefill the delivery section in at checkout.}
 {- [wallet]: Wallet preferences are used to populate relevant payment fields in the checkout flow. Accepted value: [["shop_pay"]].

The input must not contain more than [250] values.}} *)
let make ?delivery ?wallet () : t =
  Input.make
    [
      Input.opt "delivery" Input.jsont
        (delivery : Types.cart_delivery_preference_input option);
      Input.opt "wallet" (Jsont.list Jsont.string) wallet;
    ]

(** [clear_delivery t] is [t] with [delivery] set to [null]. *)
let clear_delivery (t : t) : t = Input.clear "delivery" t

(** [clear_wallet t] is [t] with [wallet] set to [null]. *)
let clear_wallet (t : t) : t = Input.clear "wallet" t
