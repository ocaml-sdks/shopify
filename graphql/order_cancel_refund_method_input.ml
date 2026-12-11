(** The input object [OrderCancelRefundMethodInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

The input fields used to specify the refund method for an order cancellation. *)

open Graphql_select

type t = Types.order_cancel_refund_method_input

(** [original_payment_methods_refund v] is the input object whose one field is [originalPaymentMethodsRefund], set to [v].

Whether to refund to the original payment method. *)
let original_payment_methods_refund (v : bool) : t =
  Input.make [ Input.field "originalPaymentMethodsRefund" Jsont.bool v ]

(** [store_credit_refund v] is the input object whose one field is [storeCreditRefund], set to [v].

Whether to refund to store credit. *)
let store_credit_refund (v : Types.order_cancel_store_credit_refund_input) : t =
  Input.make [ Input.field "storeCreditRefund" Input.jsont v ]
