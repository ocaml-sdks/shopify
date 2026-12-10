(** The object type [SEO].

SEO information. *)

open Graphql_select

type t = Types.seo

(** SEO Description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** SEO Title. *)
let title : (string option, t) Selection.t =
  Field.scalar "title" "String" Field.named Jsont.string
