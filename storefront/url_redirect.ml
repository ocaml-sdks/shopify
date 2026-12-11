(** The object type [UrlRedirect].

A redirect on the online store. *)

open Graphql_select

type t = Types.url_redirect

(** The date and time when the URL redirect was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The ID of the URL redirect. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The old path to be redirected from. When the user visits this path, they'll be redirected to the target location. *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

(** The target location where the user will be redirected to. *)
let target : (string, t) Selection.t =
  Field.scalar "target" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [UrlRedirect] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"UrlRedirect" sel ids
