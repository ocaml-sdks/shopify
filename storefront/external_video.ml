(** The object type [ExternalVideo].

Represents a video hosted outside of Shopify. *)

open Graphql_select

type t = Types.external_video

(** A word or phrase to share the nature or contents of a media. *)
let alt : (string option, t) Selection.t =
  Field.scalar "alt" "String" Field.named Jsont.string

(** The date and time when the media was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The embed URL of the video for the respective host. *)
let embed_url : (Types.url, t) Selection.t =
  Field.scalar "embedUrl" "URL" Field.(non_null named) Url.jsont

include (
  struct
    let embedded_url : (Types.url, t) Selection.t =
      Field.scalar "embeddedUrl" "URL" Field.(non_null named) Url.jsont
  end :
    sig
      val embedded_url : (Types.url, t) Selection.t
      [@@ocaml.deprecated "Use `originUrl` instead."]
      (** The URL. *)
    end)

(** The host of the external video. *)
let host : (Types.media_host, t) Selection.t =
  Field.scalar "host" "MediaHost" Field.(non_null named) Media_host.jsont

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The media content type. *)
let media_content_type : (Types.media_content_type, t) Selection.t =
  Field.scalar "mediaContentType" "MediaContentType"
    Field.(non_null named)
    Media_content_type.jsont

(** The origin URL of the video on the respective host. *)
let origin_url : (Types.url, t) Selection.t =
  Field.scalar "originUrl" "URL" Field.(non_null named) Url.jsont

(** The presentation for a media. *)
let presentation (sel : ('a, Types.media_presentation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "presentation" "MediaPresentation" Field.named sel

(** The preview image for the media. *)
let preview_image (sel : ('a, Types.image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "previewImage" "Image" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [ExternalVideo] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ExternalVideo" sel ids
