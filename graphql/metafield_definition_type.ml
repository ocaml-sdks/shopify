(** The object type [MetafieldDefinitionType].

A metafield definition type provides basic foundation and validation for a metafield. *)

open Graphql_select

type t = Types.metafield_definition_type

(** The category associated with the metafield definition type. *)
let category : (string, t) Selection.t =
  Field.scalar "category" "String" Field.(non_null named) Jsont.string

(** The name of the type for the metafield definition. See the list of {{:https://shopify.dev/apps/metafields/types} supported types}. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
