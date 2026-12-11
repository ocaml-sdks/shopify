(** The object type [MetaobjectSEO].

SEO information for a metaobject. *)

open Graphql_select

type t = Types.metaobject_seo

(** The meta description. *)
let description (sel : ('a, Types.metaobject_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "description" "MetaobjectField" Field.named sel

(** The SEO title. *)
let title (sel : ('a, Types.metaobject_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "title" "MetaobjectField" Field.named sel
