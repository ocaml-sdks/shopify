(** The object type [SitemapResourceMetaobject].

A SitemapResourceMetaobject represents a metaobject with {{:https://shopify.dev/docs/apps/build/custom-data/metaobjects/use-metaobject-capabilities#render-metaobjects-as-web-pages} the [renderable] capability}. *)

open Graphql_select

type t = Types.sitemap_resource_metaobject

(** Resource's handle. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** The URL handle for accessing pages of this metaobject type in the Online Store. *)
let online_store_url_handle : (string option, t) Selection.t =
  Field.scalar "onlineStoreUrlHandle" "String" Field.named Jsont.string

(** The type of the metaobject. *)
let type_ : (string, t) Selection.t =
  Field.scalar "type" "String" Field.(non_null named) Jsont.string

(** The date and time when the resource was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time
