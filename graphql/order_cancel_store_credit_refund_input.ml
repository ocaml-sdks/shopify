(** The input object [OrderCancelStoreCreditRefundInput].

The input fields used to refund to store credit. *)

open Graphql_select

type t = Types.order_cancel_store_credit_refund_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_expires_at]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [expires_at]: The expiration date of the store credit.}} *)
let make ?expires_at () : t =
  Input.make [ Input.opt "expiresAt" Scalar.date_time expires_at ]

(** [clear_expires_at t] is [t] with the field [expiresAt] set to [null], whatever [make] gave it. This is not the same as leaving [~expires_at] out of [make]: see {!make}. *)
let clear_expires_at (t : t) : t = Input.clear "expiresAt" t
