(** The input object [CollectionCreateInput].

The input fields required to create a collection. *)

open Graphql_select

type t = Types.collection_create_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~title () |> clear_description_html]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [description_html]: The description of the collection, in HTML format.}
 {- [handle]: A unique human-friendly string for the collection. Automatically generated from the collection's title.}
 {- [image]: The image associated with the collection.}
 {- [template_suffix]: The theme template used when viewing the collection in a store.}
 {- [sort_order]: The order in which the collection's products are sorted.}
 {- [title]: The title of the collection.}
 {- [metafields]: The metafields to associate with the collection.}
 {- [seo]: SEO information for the collection.}
 {- [sources]: The sources to create for the collection.}} *)
let make ?description_html ?handle ?image ?template_suffix ?sort_order ~title
    ?metafields ?seo ?sources () : t =
  Input.make
    [
      Input.opt "descriptionHtml" Jsont.string description_html;
      Input.opt "handle" Jsont.string handle;
      Input.opt "image" Input.jsont (image : Types.image_input option);
      Input.opt "templateSuffix" Jsont.string template_suffix;
      Input.opt "sortOrder" Collection_sort_order.jsont sort_order;
      Input.field "title" Jsont.string title;
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields : Types.metafield_input list option);
      Input.opt "seo" Input.jsont (seo : Types.seo_input option);
      Input.opt "sources" (Jsont.list Input.jsont)
        (sources : Types.collection_create_source_target_input list option);
    ]

(** [clear_description_html t] is [t] with the field [descriptionHtml] set to [null], whatever [make] gave it. This is not the same as leaving [~description_html] out of [make]: see {!make}. *)
let clear_description_html (t : t) : t = Input.clear "descriptionHtml" t

(** [clear_handle t] is [t] with the field [handle] set to [null], whatever [make] gave it. This is not the same as leaving [~handle] out of [make]: see {!make}. *)
let clear_handle (t : t) : t = Input.clear "handle" t

(** [clear_image t] is [t] with the field [image] set to [null], whatever [make] gave it. This is not the same as leaving [~image] out of [make]: see {!make}. *)
let clear_image (t : t) : t = Input.clear "image" t

(** [clear_template_suffix t] is [t] with the field [templateSuffix] set to [null], whatever [make] gave it. This is not the same as leaving [~template_suffix] out of [make]: see {!make}. *)
let clear_template_suffix (t : t) : t = Input.clear "templateSuffix" t

(** [clear_sort_order t] is [t] with the field [sortOrder] set to [null], whatever [make] gave it. This is not the same as leaving [~sort_order] out of [make]: see {!make}. *)
let clear_sort_order (t : t) : t = Input.clear "sortOrder" t

(** [clear_metafields t] is [t] with the field [metafields] set to [null], whatever [make] gave it. This is not the same as leaving [~metafields] out of [make]: see {!make}. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_seo t] is [t] with the field [seo] set to [null], whatever [make] gave it. This is not the same as leaving [~seo] out of [make]: see {!make}. *)
let clear_seo (t : t) : t = Input.clear "seo" t

(** [clear_sources t] is [t] with the field [sources] set to [null], whatever [make] gave it. This is not the same as leaving [~sources] out of [make]: see {!make}. *)
let clear_sources (t : t) : t = Input.clear "sources" t
