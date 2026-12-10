(** The input object [OrderCancelStoreCreditRefundInput].

The input fields used to refund to store credit. *)

open Graphql_select

type t = Types.order_cancel_store_credit_refund_input

(** [make ()] is the input object with the fields given.

{ul
 {- [expires_at]: The expiration date of the store credit.}} *)
let make ?expires_at () : t =
  Input.make [ Input.opt "expiresAt" Scalar.date_time expires_at ]

(** [clear_expires_at t] is [t] with [expiresAt] set to [null]. *)
let clear_expires_at (t : t) : t = Input.clear "expiresAt" t
