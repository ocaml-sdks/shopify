(** The object type [CustomerAccessTokenCreateWithMultipassPayload].

Return type for [customerAccessTokenCreateWithMultipass] mutation. *)

open Graphql_select

type t = Types.customer_access_token_create_with_multipass_payload

(** An access token object associated with the customer. *)
let customer_access_token (sel : ('a, Types.customer_access_token) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "customerAccessToken" "CustomerAccessToken" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let customer_user_errors (sel : ('a, Types.customer_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "customerUserErrors" "CustomerUserError"
    Field.(non_null (list (non_null named)))
    sel
