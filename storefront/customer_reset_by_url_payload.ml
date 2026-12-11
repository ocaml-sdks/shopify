(** The object type [CustomerResetByUrlPayload].

Return type for [customerResetByUrl] mutation. *)

open Graphql_select

type t = Types.customer_reset_by_url_payload

(** The customer object which was reset. *)
let customer (sel : ('a, Types.customer) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "customer" "Customer" Field.named sel

(** A newly created customer access token object for the customer. *)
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
