(** The input object [CartDeliveryInput].

The input fields for the cart's delivery properties. *)

open Graphql_select

type t = Types.cart_delivery_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_addresses]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [addresses]: Selectable addresses to present to the buyer on the cart.

The input must not contain more than [250] values.}} *)
let make ?addresses () : t =
  Input.make
    [
      Input.opt "addresses" (Jsont.list Input.jsont)
        (addresses : Types.cart_selectable_address_input list option);
    ]

(** [clear_addresses t] is [t] with the field [addresses] set to [null], whatever [make] gave it. This is not the same as leaving [~addresses] out of [make]: see {!make}. *)
let clear_addresses (t : t) : t = Input.clear "addresses" t
