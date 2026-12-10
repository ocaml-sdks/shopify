(** The input object [SEOInput].

The input fields for SEO information. *)

open Graphql_select

type t = Types.seo_input

(** [make ()] is the input object with the fields given.

{ul
 {- [title]: SEO title of the product.}
 {- [description]: SEO description of the product.}} *)
let make ?title ?description () : t =
  Input.make
    [
      Input.opt "title" Jsont.string title;
      Input.opt "description" Jsont.string description;
    ]

(** [clear_title t] is [t] with [title] set to [null]. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_description t] is [t] with [description] set to [null]. *)
let clear_description (t : t) : t = Input.clear "description" t
