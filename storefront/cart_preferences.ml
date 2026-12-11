(** The object type [CartPreferences].

A set of preferences tied to the buyer interacting with the cart. Preferences are used to prefill fields in at checkout to streamline information collection. Preferences are not synced back to the cart if they are overwritten. *)

open Graphql_select

type t = Types.cart_preferences

(** Delivery preferences can be used to prefill the delivery section in at checkout. *)
let delivery (sel : ('a, Types.cart_delivery_preference) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "delivery" "CartDeliveryPreference" Field.named sel

(** Wallet preferences are used to populate relevant payment fields in the checkout flow. Accepted value: [["shop_pay"]]. *)
let wallet : (string list option, t) Selection.t =
  Field.scalar "wallet" "String" Field.(list (non_null named)) Jsont.string
