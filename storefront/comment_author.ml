(** The object type [CommentAuthor].

The author of a comment. *)

open Graphql_select

type t = Types.comment_author

(** The author's email. *)
let email : (string, t) Selection.t =
  Field.scalar "email" "String" Field.(non_null named) Jsont.string

(** The author’s name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
