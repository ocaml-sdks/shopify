(** The object type [SubmissionError].

An error that occurred during cart submit for completion. *)

open Graphql_select

type t = Types.submission_error

(** The error code. *)
let code : (Types.submission_error_code, t) Selection.t =
  Field.scalar "code" "SubmissionErrorCode"
    Field.(non_null named)
    Submission_error_code.jsont

(** The error message. *)
let message : (string option, t) Selection.t =
  Field.scalar "message" "String" Field.named Jsont.string
