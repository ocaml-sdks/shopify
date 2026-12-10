(** The object type [StagedUploadsCreatePayload].

Return type for [stagedUploadsCreate] mutation. *)

open Graphql_select

type t = Types.staged_uploads_create_payload

(** The staged upload targets that were generated. *)
let staged_targets (sel : ('a, Types.staged_media_upload_target) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "stagedTargets" "StagedMediaUploadTarget"
    Field.(list (non_null named))
    sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
