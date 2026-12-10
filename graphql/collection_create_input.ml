(** The input object [CollectionCreateInput].

The input fields required to create a collection. *)

open Graphql_select

type t = Types.collection_create_input

(** [make ()] is the input object with the fields given.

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

(** [clear_description_html t] is [t] with [descriptionHtml] set to [null]. *)
let clear_description_html (t : t) : t = Input.clear "descriptionHtml" t

(** [clear_handle t] is [t] with [handle] set to [null]. *)
let clear_handle (t : t) : t = Input.clear "handle" t

(** [clear_image t] is [t] with [image] set to [null]. *)
let clear_image (t : t) : t = Input.clear "image" t

(** [clear_template_suffix t] is [t] with [templateSuffix] set to [null]. *)
let clear_template_suffix (t : t) : t = Input.clear "templateSuffix" t

(** [clear_sort_order t] is [t] with [sortOrder] set to [null]. *)
let clear_sort_order (t : t) : t = Input.clear "sortOrder" t

(** [clear_metafields t] is [t] with [metafields] set to [null]. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_seo t] is [t] with [seo] set to [null]. *)
let clear_seo (t : t) : t = Input.clear "seo" t

(** [clear_sources t] is [t] with [sources] set to [null]. *)
let clear_sources (t : t) : t = Input.clear "sources" t
