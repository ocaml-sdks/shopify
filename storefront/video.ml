(** The object type [Video].

A video hosted on Shopify's servers. Implements the {{:https://shopify.dev/docs/api/storefront/current/interfaces/Media} [Media]} interface and provides multiple video sources through the {{:https://shopify.dev/docs/api/storefront/current/objects/Video#field-Video.fields.sources} [sources]} field, each with {{:https://shopify.dev/docs/api/storefront/current/objects/Video#field-Video.fields.sources.format} format}, dimensions, and {{:https://shopify.dev/docs/api/storefront/current/objects/Video#field-Video.fields.sources.url} URL information} for adaptive playback.

For videos hosted on external platforms like YouTube or Vimeo, use {{:https://shopify.dev/docs/api/storefront/current/objects/ExternalVideo} [ExternalVideo]} instead. *)

open Graphql_select

type t = Types.video

(** A word or phrase to share the nature or contents of a media. *)
let alt : (string option, t) Selection.t =
  Field.scalar "alt" "String" Field.named Jsont.string

(** The date and time when the media was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The media content type. *)
let media_content_type : (Types.media_content_type, t) Selection.t =
  Field.scalar "mediaContentType" "MediaContentType"
    Field.(non_null named)
    Media_content_type.jsont

(** The presentation for a media. *)
let presentation (sel : ('a, Types.media_presentation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "presentation" "MediaPresentation" Field.named sel

(** The preview image for the media. *)
let preview_image (sel : ('a, Types.image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "previewImage" "Image" Field.named sel

(** The sources for a video. *)
let sources (sel : ('a, Types.video_source) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "sources" "VideoSource" Field.(non_null (list (non_null named))) sel

(** [lookup sel ids] is [sel] on the objects of type [Video] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Video" sel ids
