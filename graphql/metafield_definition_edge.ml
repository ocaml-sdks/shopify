(** The object type [MetafieldDefinitionEdge].

An auto-generated type which holds one MetafieldDefinition and a cursor during pagination. *)

open Graphql_select

type t = Types.metafield_definition_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of MetafieldDefinitionEdge. *)
let node (sel : ('a, Types.metafield_definition) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "MetafieldDefinition" Field.(non_null named) sel
