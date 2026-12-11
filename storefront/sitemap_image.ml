(** The object type [SitemapImage].

Represents a sitemap's image. *)

open Graphql_select

type t = Types.sitemap_image

(** Image's alt text. *)
let alt : (string option, t) Selection.t =
  Field.scalar "alt" "String" Field.named Jsont.string

(** Path to the image. *)
let filepath : (string option, t) Selection.t =
  Field.scalar "filepath" "String" Field.named Jsont.string

(** The date and time when the image was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time
