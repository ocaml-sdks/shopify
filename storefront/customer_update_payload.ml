(** The object type [CustomerUpdatePayload].

Return type for [customerUpdate] mutation. *)

open Graphql_select

type t = Types.customer_update_payload

(** The updated customer object. *)
let customer (sel : ('a, Types.customer) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "customer" "Customer" Field.named sel

(** The newly created customer access token. If the customer's password is updated, all previous access tokens (including the one used to perform this mutation) become invalid, and a new token is generated. *)
let customer_access_token (sel : ('a, Types.customer_access_token) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "customerAccessToken" "CustomerAccessToken" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let customer_user_errors (sel : ('a, Types.customer_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "customerUserErrors" "CustomerUserError"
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
      [@@ocaml.deprecated "Use `customerUserErrors` instead."]
      (** The list of errors that occurred from executing the mutation. *)
    end)
