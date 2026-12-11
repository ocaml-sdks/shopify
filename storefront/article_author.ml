(** The object type [ArticleAuthor].

The author of an article. *)

open Graphql_select

type t = Types.article_author

(** The author's bio. *)
let bio : (string option, t) Selection.t =
  Field.scalar "bio" "String" Field.named Jsont.string

(** The author’s email. *)
let email : (string, t) Selection.t =
  Field.scalar "email" "String" Field.(non_null named) Jsont.string

(** The author's first name. *)
let first_name : (string, t) Selection.t =
  Field.scalar "firstName" "String" Field.(non_null named) Jsont.string

(** The author's last name. *)
let last_name : (string, t) Selection.t =
  Field.scalar "lastName" "String" Field.(non_null named) Jsont.string

(** The author's full name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
