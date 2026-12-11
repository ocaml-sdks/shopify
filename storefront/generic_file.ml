(** The object type [GenericFile].

Any file that doesn't fit into a designated type like image or video. For example, a PDF or JSON document. Use this object to manage files in a merchant's store.

Generic files are commonly referenced through {{:https://shopify.dev/docs/apps/build/metafields/list-of-data-types} file reference metafields} and returned as part of the {{:https://shopify.dev/docs/api/storefront/current/unions/MetafieldReference} [MetafieldReference]} union.

Includes the file's URL, MIME type, size in bytes, and an optional preview image. *)

open Graphql_select

type t = Types.generic_file

(** A word or phrase to indicate the contents of a file. *)
let alt : (string option, t) Selection.t =
  Field.scalar "alt" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The MIME type of the file. *)
let mime_type : (string option, t) Selection.t =
  Field.scalar "mimeType" "String" Field.named Jsont.string

(** The size of the original file in bytes. *)
let original_file_size : (int option, t) Selection.t =
  Field.scalar "originalFileSize" "Int" Field.named Scalar.small_int

(** The preview image for the file. *)
let preview_image (sel : ('a, Types.image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "previewImage" "Image" Field.named sel

(** The URL of the file. *)
let url : (Types.url option, t) Selection.t =
  Field.scalar "url" "URL" Field.named Url.jsont

(** [lookup sel ids] is [sel] on the objects of type [GenericFile] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"GenericFile" sel ids
