(** The object type [InContextAnnotation].

Provide details about the contexts influenced by the \@inContext directive on a field. *)

open Graphql_select

type t = Types.in_context_annotation

let description : (string, t) Selection.t =
  Field.scalar "description" "String" Field.(non_null named) Jsont.string

let type_ (sel : ('a, Types.in_context_annotation_type) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "type" "InContextAnnotationType" Field.(non_null named) sel
