(** The object type [MetafieldIdentifier].

Identifies a metafield by its owner resource, namespace, and key. *)

open Graphql_select

type t = Types.metafield_identifier

(** The key of the metafield. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The namespace of the metafield. *)
let namespace : (string, t) Selection.t =
  Field.scalar "namespace" "String" Field.(non_null named) Jsont.string

(** GID of the owner resource that the metafield belongs to. *)
let owner_id : (Types.any Id.t, t) Selection.t =
  Field.scalar "ownerId" "ID" Field.(non_null named) Id.jsont
