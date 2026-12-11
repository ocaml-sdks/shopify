(** The interface [SitemapResourceInterface].

Represents the common fields for all sitemap resource types. *)

open Graphql_select

type t = Types.sitemap_resource_interface

(** Resource's handle. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** The date and time when the resource was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [on_sitemap_resource sel] is [sel] on the objects of type [SitemapResource], and [None] on the others. *)
let on_sitemap_resource (sel : ('a, Types.sitemap_resource) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SitemapResource" [ "SitemapResource" ] sel

(** [on_sitemap_resource_metaobject sel] is [sel] on the objects of type [SitemapResourceMetaobject], and [None] on the others. *)
let on_sitemap_resource_metaobject
    (sel : ('a, Types.sitemap_resource_metaobject) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SitemapResourceMetaobject" [ "SitemapResourceMetaobject" ] sel
