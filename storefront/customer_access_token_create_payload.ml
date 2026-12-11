(** The object type [CustomerAccessTokenCreatePayload].

Return type for [customerAccessTokenCreate] mutation. *)

open Graphql_select

type t = Types.customer_access_token_create_payload

(** The newly created customer access token object. *)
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
