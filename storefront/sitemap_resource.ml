(** The object type [SitemapResource].

Represents a sitemap resource that is not a metaobject. *)

open Graphql_select

type t = Types.sitemap_resource

(** Resource's handle. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** Resource's image. *)
let image (sel : ('a, Types.sitemap_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "image" "SitemapImage" Field.named sel

(** Resource's title. *)
let title : (string option, t) Selection.t =
  Field.scalar "title" "String" Field.named Jsont.string

(** The date and time when the resource was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time
