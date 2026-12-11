(** The object type [CartCompletionFailed].

A failed completion to checkout a cart. *)

open Graphql_select

type t = Types.cart_completion_failed

(** The errors that caused the checkout to fail. *)
let errors (sel : ('a, Types.completion_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "errors" "CompletionError"
    Field.(non_null (list (non_null named)))
    sel

(** The ID of the cart completion attempt. *)
let id : (string, t) Selection.t =
  Field.scalar "id" "String" Field.(non_null named) Jsont.string
