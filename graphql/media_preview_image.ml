(** The object type [MediaPreviewImage].

Represents the preview image for a media. *)

open Graphql_select

type t = Types.media_preview_image

(** The preview image for the media. Returns [null] until [status] is [READY]. *)
let image (sel : ('a, Types.image) Selection.t) : ('a option, t) Selection.t =
  Field.obj "image" "Image" Field.named sel

(** Current status of the preview image. *)
let status : (Types.media_preview_image_status, t) Selection.t =
  Field.scalar "status" "MediaPreviewImageStatus"
    Field.(non_null named)
    Media_preview_image_status.jsont
