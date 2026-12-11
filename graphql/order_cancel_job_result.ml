(** The object type [OrderCancelJobResult].

A job to determine the result of an order cancellation request. *)

open Graphql_select

type t = Types.order_cancel_job_result

(** This indicates if the job is still queued or has been run. *)
let done_ : (bool, t) Selection.t =
  Field.scalar "done" "Boolean" Field.(non_null named) Jsont.bool

(** Returns any error that occurred during order cancellation. *)
let errors (sel : ('a, Types.order_cancel_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "errors" "OrderCancelUserError"
    Field.(non_null (list (non_null named)))
    sel

(** A globally-unique ID that's returned when running an asynchronous mutation. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The order associated with the cancellation request. *)
let order (sel : ('a, Types.order) Selection.t) : ('a option, t) Selection.t =
  Field.obj "order" "Order" Field.named sel

(** The current status of the order cancellation request. *)
let status : (Types.order_cancel_status, t) Selection.t =
  Field.scalar "status" "OrderCancelStatus"
    Field.(non_null named)
    Order_cancel_status.jsont

(** [lookup sel ids] is [sel] on the objects of type [OrderCancelJobResult] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"OrderCancelJobResult" sel ids
