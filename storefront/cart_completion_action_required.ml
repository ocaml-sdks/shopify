(** The object type [CartCompletionActionRequired].

The required completion action to checkout a cart. *)

open Graphql_select

type t = Types.cart_completion_action_required

(** The action required to complete the cart completion attempt. *)
let action (sel : ('a, Types.cart_completion_action) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "action" "CartCompletionAction" Field.named sel

(** The ID of the cart completion attempt. *)
let id : (string, t) Selection.t =
  Field.scalar "id" "String" Field.(non_null named) Jsont.string
