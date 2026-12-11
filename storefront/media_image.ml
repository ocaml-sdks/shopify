(** The object type [MediaImage].

An image hosted on Shopify's content delivery network (CDN). Used for product images, brand logos, and other visual content across the storefront.

The {{:https://shopify.dev/docs/api/storefront/current/objects/MediaImage#field-MediaImage.fields.image} [image]} field provides the actual image data with transformation options. Implements the {{:https://shopify.dev/docs/api/storefront/current/interfaces/Media} [Media]} interface alongside other media types like {{:https://shopify.dev/docs/api/storefront/current/objects/Video} [Video]} and {{:https://shopify.dev/docs/api/storefront/current/objects/Model3d} [Model3d]}. *)

open Graphql_select

type t = Types.media_image

(** A word or phrase to share the nature or contents of a media. *)
let alt : (string option, t) Selection.t =
  Field.scalar "alt" "String" Field.named Jsont.string

(** The date and time when the media was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The image for the media. *)
let image (sel : ('a, Types.image) Selection.t) : ('a option, t) Selection.t =
  Field.obj "image" "Image" Field.named sel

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

(** [lookup sel ids] is [sel] on the objects of type [MediaImage] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MediaImage" sel ids
