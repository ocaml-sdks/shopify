(** The object type [MetafieldReferenceEdge].

An auto-generated type which holds one MetafieldReference and a cursor during pagination. *)

open Graphql_select

type t = Types.metafield_reference_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of MetafieldReferenceEdge. *)
let node (sel : ('a, Types.metafield_reference) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "MetafieldReference" Field.(non_null named) sel
