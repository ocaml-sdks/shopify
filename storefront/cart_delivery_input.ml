(** The input object [CartDeliveryInput].

The input fields for the cart's delivery properties. *)

open Graphql_select

type t = Types.cart_delivery_input

(** [make ()] is the input object with the fields given.

{ul
 {- [addresses]: Selectable addresses to present to the buyer on the cart.

The input must not contain more than [250] values.}} *)
let make ?addresses () : t =
  Input.make
    [
      Input.opt "addresses" (Jsont.list Input.jsont)
        (addresses : Types.cart_selectable_address_input list option);
    ]

(** [clear_addresses t] is [t] with [addresses] set to [null]. *)
let clear_addresses (t : t) : t = Input.clear "addresses" t
