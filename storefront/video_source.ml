(** The object type [VideoSource].

Represents a source for a Shopify hosted video. *)

open Graphql_select

type t = Types.video_source

(** The format of the video source. *)
let format : (string, t) Selection.t =
  Field.scalar "format" "String" Field.(non_null named) Jsont.string

(** The height of the video. *)
let height : (int, t) Selection.t =
  Field.scalar "height" "Int" Field.(non_null named) Scalar.small_int

(** The video MIME type. *)
let mime_type : (string, t) Selection.t =
  Field.scalar "mimeType" "String" Field.(non_null named) Jsont.string

(** The URL of the video. *)
let url : (string, t) Selection.t =
  Field.scalar "url" "String" Field.(non_null named) Jsont.string

(** The width of the video. *)
let width : (int, t) Selection.t =
  Field.scalar "width" "Int" Field.(non_null named) Scalar.small_int
