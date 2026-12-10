(** The object type [CustomerCreatePayload].

Return type for [customerCreate] mutation. *)

open Graphql_select

type t = Types.customer_create_payload

(** The created customer. *)
let customer (sel : ('a, Types.customer) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "customer" "Customer" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
