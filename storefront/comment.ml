(** The object type [Comment].

A comment on an article. *)

open Graphql_select

type t = Types.comment

(** The comment’s author. *)
let author (sel : ('a, Types.comment_author) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "author" "CommentAuthor" Field.(non_null named) sel

(** Stripped content of the comment, single line with HTML tags removed.

{ul
 {- [truncate_at]: Truncates a string after the given length.}} *)
let content ?truncate_at () : (string, t) Selection.t =
  Field.scalar "content" "String"
    Field.(non_null named)
    ~args:[ Field.opt "truncateAt" "Int" Scalar.small_int truncate_at ]
    Jsont.string

(** The content of the comment, complete with HTML formatting. *)
let content_html : (Types.html, t) Selection.t =
  Field.scalar "contentHtml" "HTML" Field.(non_null named) Html.jsont

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** [lookup sel ids] is [sel] on the objects of type [Comment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Comment" sel ids
