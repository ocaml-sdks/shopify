(** The object type [SearchResultItemEdge].

An auto-generated type which holds one SearchResultItem and a cursor during pagination. *)

open Graphql_select

type t = Types.search_result_item_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of SearchResultItemEdge. *)
let node (sel : ('a, Types.search_result_item) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "SearchResultItem" Field.(non_null named) sel
