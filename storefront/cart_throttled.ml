(** The object type [CartThrottled].

Response signifying that the access to cart request is currently being throttled. The client can retry after [poll_after]. *)

open Graphql_select

type t = Types.cart_throttled

(** The result of cart preparation for completion. *)
let cart (sel : ('a, Types.cart) Selection.t) : ('a option, t) Selection.t =
  Field.obj "cart" "Cart" Field.named sel

(** The polling delay. *)
let poll_after : (Ptime.t, t) Selection.t =
  Field.scalar "pollAfter" "DateTime" Field.(non_null named) Scalar.date_time
