(** The object type [CustomerDeletePayload].

Return type for [customerDelete] mutation. *)

open Graphql_select

type t = Types.customer_delete_payload

(** The ID of the deleted customer. *)
let deleted_customer_id : (Types.any Id.t option, t) Selection.t =
  Field.scalar "deletedCustomerId" "ID" Field.named Id.jsont

(** The shop of the deleted customer. *)
let shop (sel : ('a, Types.shop) Selection.t) : ('a, t) Selection.t =
  Field.obj "shop" "Shop" Field.(non_null named) sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
