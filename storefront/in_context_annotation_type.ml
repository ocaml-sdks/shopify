(** The object type [InContextAnnotationType].

This gives information about the type of context that impacts a field. For example, for a query with \@inContext(language: "EN"), the type would point to the name: LanguageCode and kind: ENUM. *)

open Graphql_select

type t = Types.in_context_annotation_type

let kind : (string, t) Selection.t =
  Field.scalar "kind" "String" Field.(non_null named) Jsont.string

let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
