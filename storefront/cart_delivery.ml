(** The object type [CartDelivery].

The delivery properties of the cart. *)

open Graphql_select

type t = Types.cart_delivery

(** Selectable addresses to present to the buyer on the cart.

{ul
 {- [selected]: Filter the addresses by selected status.}} *)
let addresses ?selected (sel : ('a, Types.cart_selectable_address) Selection.t)
    : ('a list, t) Selection.t =
  Field.obj "addresses" "CartSelectableAddress"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "selected" "Boolean" Jsont.bool selected ]
    sel
