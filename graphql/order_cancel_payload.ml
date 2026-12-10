(** The object type [OrderCancelPayload].

Return type for [orderCancel] mutation. *)

open Graphql_select

type t = Types.order_cancel_payload

(** The job that asynchronously cancels the order. *)
let job (sel : ('a, Types.job) Selection.t) : ('a option, t) Selection.t =
  Field.obj "job" "Job" Field.named sel

(** The job result for tracking the order cancellation, including its [status], any [errors], and the affected [order]. Cancellation runs asynchronously, so query this result's [id] with the {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/node} [node]} query until [done] is [true]. *)
let job_result (sel : ('a, Types.order_cancel_job_result) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "jobResult" "OrderCancelJobResult" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let order_cancel_user_errors
    (sel : ('a, Types.order_cancel_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "orderCancelUserErrors" "OrderCancelUserError"
    Field.(non_null (list (non_null named)))
    sel

include (
  struct
    let user_errors (sel : ('a, Types.user_error) Selection.t) :
        ('a list, t) Selection.t =
      Field.obj "userErrors" "UserError"
        Field.(non_null (list (non_null named)))
        sel
  end :
    sig
      val user_errors :
        ('a, Types.user_error) Selection.t -> ('a list, t) Selection.t
      [@@ocaml.deprecated "Use `orderCancelUserErrors` instead."]
      (** The list of errors that occurred from executing the mutation. *)
    end)
