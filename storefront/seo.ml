(** The object type [SEO].

Search engine optimization metadata for a resource. The title and description appear in search engine results and browser tabs. *)

open Graphql_select

type t = Types.seo

(** The meta description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The SEO title. *)
let title : (string option, t) Selection.t =
  Field.scalar "title" "String" Field.named Jsont.string
