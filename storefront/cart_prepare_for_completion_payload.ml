(** The object type [CartPrepareForCompletionPayload].

Return type for [cartPrepareForCompletion] mutation. *)

open Graphql_select

type t = Types.cart_prepare_for_completion_payload

(** The result of cart preparation for completion. *)
let result (sel : ('a, Types.cart_prepare_for_completion_result) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "result" "CartPrepareForCompletionResult" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.cart_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "CartUserError"
    Field.(non_null (list (non_null named)))
    sel
