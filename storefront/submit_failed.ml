(** The object type [SubmitFailed].

Cart submit for checkout completion failed. *)

open Graphql_select

type t = Types.submit_failed

(** The URL of the checkout for the cart. *)
let checkout_url : (Types.url option, t) Selection.t =
  Field.scalar "checkoutUrl" "URL" Field.named Url.jsont

(** The list of errors that occurred from executing the mutation. *)
let errors (sel : ('a, Types.submission_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "errors" "SubmissionError"
    Field.(non_null (list (non_null named)))
    sel
