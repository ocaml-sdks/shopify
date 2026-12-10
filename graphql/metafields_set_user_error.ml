(** The object type [MetafieldsSetUserError].

An error that occurs during the execution of [MetafieldsSet]. *)

open Graphql_select

type t = Types.metafields_set_user_error

(** The error code. *)
let code : (Types.metafields_set_user_error_code option, t) Selection.t =
  Field.scalar "code" "MetafieldsSetUserErrorCode" Field.named
    Metafields_set_user_error_code.jsont

(** The index of the array element that's causing the error. *)
let element_index : (int option, t) Selection.t =
  Field.scalar "elementIndex" "Int" Field.named Scalar.small_int

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string
