(** The object type [SubmitSuccess].

Cart submit for checkout completion is already accepted. *)

open Graphql_select

type t = Types.submit_success

(** The ID of the cart completion attempt that will be used for polling for the result. *)
let attempt_id : (string, t) Selection.t =
  Field.scalar "attemptId" "String" Field.(non_null named) Jsont.string

(** The url to which the buyer should be redirected after the cart is successfully submitted. *)
let redirect_url : (Types.url, t) Selection.t =
  Field.scalar "redirectUrl" "URL" Field.(non_null named) Url.jsont
