(** The object type [UrlRedirectEdge].

An auto-generated type which holds one UrlRedirect and a cursor during pagination. *)

open Graphql_select

type t = Types.url_redirect_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of UrlRedirectEdge. *)
let node (sel : ('a, Types.url_redirect) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "UrlRedirect" Field.(non_null named) sel
