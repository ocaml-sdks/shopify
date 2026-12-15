(** The input object [CartPreferencesInput].

The input fields represent preferences for the buyer that is interacting with the cart. *)

open Graphql_select

type t = Types.cart_preferences_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_delivery]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_delivery t] is [t] with the field [delivery] set to [null], whatever [make] gave it. This is not the same as leaving [~delivery] out of [make]: see {!make}. *)
let clear_delivery (t : t) : t = Input.clear "delivery" t

(** [clear_wallet t] is [t] with the field [wallet] set to [null], whatever [make] gave it. This is not the same as leaving [~wallet] out of [make]: see {!make}. *)
let clear_wallet (t : t) : t = Input.clear "wallet" t
