(** The input object [SEOInput].

The input fields for SEO information. *)

open Graphql_select

type t = Types.seo_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_title]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [title]: SEO title of the product.}
 {- [description]: SEO description of the product.}} *)
let make ?title ?description () : t =
  Input.make
    [
      Input.opt "title" Jsont.string title;
      Input.opt "description" Jsont.string description;
    ]

(** [clear_title t] is [t] with the field [title] set to [null], whatever [make] gave it. This is not the same as leaving [~title] out of [make]: see {!make}. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_description t] is [t] with the field [description] set to [null], whatever [make] gave it. This is not the same as leaving [~description] out of [make]: see {!make}. *)
let clear_description (t : t) : t = Input.clear "description" t
