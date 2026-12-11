(** The object type [StoreAvailabilityEdge].

An auto-generated type which holds one StoreAvailability and a cursor during pagination. *)

open Graphql_select

type t = Types.store_availability_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of StoreAvailabilityEdge. *)
let node (sel : ('a, Types.store_availability) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "StoreAvailability" Field.(non_null named) sel
