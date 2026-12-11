(** The object type [CustomerAccessTokenDeletePayload].

Return type for [customerAccessTokenDelete] mutation. *)

open Graphql_select

type t = Types.customer_access_token_delete_payload

(** The destroyed access token. *)
let deleted_access_token : (string option, t) Selection.t =
  Field.scalar "deletedAccessToken" "String" Field.named Jsont.string

(** ID of the destroyed customer access token. *)
let deleted_customer_access_token_id : (string option, t) Selection.t =
  Field.scalar "deletedCustomerAccessTokenId" "String" Field.named Jsont.string

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
