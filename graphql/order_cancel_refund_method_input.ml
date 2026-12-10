(** The input object [OrderCancelRefundMethodInput].

The input fields used to specify the refund method for an order cancellation. *)

open Graphql_select

type t = Types.order_cancel_refund_method_input

(** [make ()] is the input object with the fields given.

{ul
 {- [original_payment_methods_refund]: Whether to refund to the original payment method.}
 {- [store_credit_refund]: Whether to refund to store credit.}} *)
let make ?original_payment_methods_refund ?store_credit_refund () : t =
  Input.make
    [
      Input.opt "originalPaymentMethodsRefund" Jsont.bool
        original_payment_methods_refund;
      Input.opt "storeCreditRefund" Input.jsont
        (store_credit_refund
          : Types.order_cancel_store_credit_refund_input option);
    ]

(** [clear_original_payment_methods_refund t] is [t] with [originalPaymentMethodsRefund] set to [null]. *)
let clear_original_payment_methods_refund (t : t) : t =
  Input.clear "originalPaymentMethodsRefund" t

(** [clear_store_credit_refund t] is [t] with [storeCreditRefund] set to [null]. *)
let clear_store_credit_refund (t : t) : t = Input.clear "storeCreditRefund" t
