(** The interface [Media].

Represents a media interface. *)

open Graphql_select

type t = Types.media

(** A word or phrase to share the nature or contents of a media. *)
let alt : (string option, t) Selection.t =
  Field.scalar "alt" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The media content type. *)
let media_content_type : (Types.media_content_type, t) Selection.t =
  Field.scalar "mediaContentType" "MediaContentType"
    Field.(non_null named)
    Media_content_type.jsont

(** The preview image for the media. *)
let preview (sel : ('a, Types.media_preview_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "preview" "MediaPreviewImage" Field.named sel

(** Current status of the media. *)
let status : (Types.media_status, t) Selection.t =
  Field.scalar "status" "MediaStatus" Field.(non_null named) Media_status.jsont

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "ExternalVideo"; "MediaImage"; "Model3d"; "Video" ] sel
