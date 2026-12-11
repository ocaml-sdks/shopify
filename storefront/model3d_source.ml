(** The object type [Model3dSource].

Represents a source for a Shopify hosted 3d model. *)

open Graphql_select

type t = Types.model3d_source

(** The filesize of the 3d model. *)
let filesize : (int, t) Selection.t =
  Field.scalar "filesize" "Int" Field.(non_null named) Scalar.small_int

(** The format of the 3d model. *)
let format : (string, t) Selection.t =
  Field.scalar "format" "String" Field.(non_null named) Jsont.string

(** The MIME type of the 3d model. *)
let mime_type : (string, t) Selection.t =
  Field.scalar "mimeType" "String" Field.(non_null named) Jsont.string

(** The URL of the 3d model. *)
let url : (string, t) Selection.t =
  Field.scalar "url" "String" Field.(non_null named) Jsont.string
