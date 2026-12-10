(** The object type [Job].

A job corresponds to some long running task that the client should poll for status. *)

open Graphql_select

type t = Types.job

(** This indicates if the job is still queued or has been run. *)
let done_ : (bool, t) Selection.t =
  Field.scalar "done" "Boolean" Field.(non_null named) Jsont.bool

(** A globally-unique ID that's returned when running an asynchronous mutation. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** This field will only resolve once the job is done. Can be used to ask for object(s) that have been changed by the job. *)
let query (sel : ('a, Types.query) Selection.t) : ('a option, t) Selection.t =
  Field.obj "query" "QueryRoot" Field.named sel
