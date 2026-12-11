(** The object type [SubmitAlreadyAccepted].

Cart submit for checkout completion is successful. *)

open Graphql_select

type t = Types.submit_already_accepted

(** The ID of the cart completion attempt that will be used for polling for the result. *)
let attempt_id : (string, t) Selection.t =
  Field.scalar "attemptId" "String" Field.(non_null named) Jsont.string
