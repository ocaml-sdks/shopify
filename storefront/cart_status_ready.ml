(** The object type [CartStatusReady].

Cart is ready for payment update and completion. *)

open Graphql_select

type t = Types.cart_status_ready

(** The result of cart preparation for completion. *)
let cart (sel : ('a, Types.cart) Selection.t) : ('a option, t) Selection.t =
  Field.obj "cart" "Cart" Field.named sel
