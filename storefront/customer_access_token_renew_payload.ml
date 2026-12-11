(** The object type [CustomerAccessTokenRenewPayload].

Return type for [customerAccessTokenRenew] mutation. *)

open Graphql_select

type t = Types.customer_access_token_renew_payload

(** The renewed customer access token object. *)
let customer_access_token (sel : ('a, Types.customer_access_token) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "customerAccessToken" "CustomerAccessToken" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
