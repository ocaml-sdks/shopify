(** The object type [CollectionEdge].

An auto-generated type which holds one Collection and a cursor during pagination. *)

open Graphql_select

type t = Types.collection_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of CollectionEdge. *)
let node (sel : ('a, Types.collection) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Collection" Field.(non_null named) sel
