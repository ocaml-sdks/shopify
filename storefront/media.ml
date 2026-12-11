(** The interface [Media].

A common set of fields for media content associated with {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products}. Implementations include {{:https://shopify.dev/docs/api/storefront/current/objects/MediaImage} [MediaImage]} for Shopify-hosted images, {{:https://shopify.dev/docs/api/storefront/current/objects/Video} [Video]} for Shopify-hosted videos, {{:https://shopify.dev/docs/api/storefront/current/objects/ExternalVideo} [ExternalVideo]} for videos hosted on platforms like YouTube or Vimeo, and {{:https://shopify.dev/docs/api/storefront/current/objects/Model3d} [Model3d]} for 3D models.

Each implementation shares fields for alt text, content type, and preview images, while adding type-specific fields like embed URLs for external videos or source files for 3D models. *)

open Graphql_select

type t = Types.media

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

(** [on_external_video sel] is [sel] on the objects of type [ExternalVideo], and [None] on the others. *)
let on_external_video (sel : ('a, Types.external_video) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ExternalVideo" [ "ExternalVideo" ] sel

(** [on_media_image sel] is [sel] on the objects of type [MediaImage], and [None] on the others. *)
let on_media_image (sel : ('a, Types.media_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MediaImage" [ "MediaImage" ] sel

(** [on_model3d sel] is [sel] on the objects of type [Model3d], and [None] on the others. *)
let on_model3d (sel : ('a, Types.model3d) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Model3d" [ "Model3d" ] sel

(** [on_video sel] is [sel] on the objects of type [Video], and [None] on the others. *)
let on_video (sel : ('a, Types.video) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Video" [ "Video" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "ExternalVideo"; "MediaImage"; "Model3d"; "Video" ] sel
