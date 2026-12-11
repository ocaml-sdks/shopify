(** The object type [CartCompletionProcessing].

A cart checkout completion that's still processing. *)

open Graphql_select

type t = Types.cart_completion_processing

(** The ID of the cart completion attempt. *)
let id : (string, t) Selection.t =
  Field.scalar "id" "String" Field.(non_null named) Jsont.string

(** The number of milliseconds to wait before polling again. *)
let poll_delay : (int, t) Selection.t =
  Field.scalar "pollDelay" "Int" Field.(non_null named) Scalar.small_int
