(** The input object [CollectionUpdateInput].

The input fields required to update a collection. *)

open Graphql_select

type t = Types.collection_update_input

(** [make ()] is the input object with the fields given.

{ul
 {- [description_html]: The description of the collection, in HTML format.}
 {- [handle]: A unique human-friendly string for the collection. Automatically generated from the collection's title.}
 {- [id]: Specifies the collection to update.}
 {- [image]: The image associated with the collection.}
 {- [template_suffix]: The theme template used when viewing the collection in a store.}
 {- [sort_order]: The order in which the collection's products are sorted.}
 {- [title]: The title of the collection.}
 {- [metafields]: The metafields to associate with the collection.}
 {- [seo]: SEO information for the collection.}
 {- [redirect_new_handle]: Indicates whether a redirect is required after a new handle has been provided. If true, then the old handle is redirected to the new one automatically.}
 {- [sources_to_delete]: The IDs of the sources to delete from the collection.}
 {- [sources_to_create]: The sources to create for the collection.}
 {- [sources_to_update]: The sources to update for the collection.}} *)
let make ?description_html ?handle ?id ?image ?template_suffix ?sort_order
    ?title ?metafields ?seo ?redirect_new_handle ?sources_to_delete
    ?sources_to_create ?sources_to_update () : t =
  Input.make
    [
      Input.opt "descriptionHtml" Jsont.string description_html;
      Input.opt "handle" Jsont.string handle;
      Input.opt "id" Id.jsont id;
      Input.opt "image" Input.jsont (image : Types.image_input option);
      Input.opt "templateSuffix" Jsont.string template_suffix;
      Input.opt "sortOrder" Collection_sort_order.jsont sort_order;
      Input.opt "title" Jsont.string title;
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields : Types.metafield_input list option);
      Input.opt "seo" Input.jsont (seo : Types.seo_input option);
      Input.opt "redirectNewHandle" Jsont.bool redirect_new_handle;
      Input.opt "sourcesToDelete" (Jsont.list Id.jsont) sources_to_delete;
      Input.opt "sourcesToCreate" (Jsont.list Input.jsont)
        (sources_to_create
          : Types.collection_create_source_target_input list option);
      Input.opt "sourcesToUpdate" (Jsont.list Input.jsont)
        (sources_to_update
          : Types.collection_update_source_target_input list option);
    ]

(** [clear_description_html t] is [t] with [descriptionHtml] set to [null]. *)
let clear_description_html (t : t) : t = Input.clear "descriptionHtml" t

(** [clear_handle t] is [t] with [handle] set to [null]. *)
let clear_handle (t : t) : t = Input.clear "handle" t

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_image t] is [t] with [image] set to [null]. *)
let clear_image (t : t) : t = Input.clear "image" t

(** [clear_template_suffix t] is [t] with [templateSuffix] set to [null]. *)
let clear_template_suffix (t : t) : t = Input.clear "templateSuffix" t

(** [clear_sort_order t] is [t] with [sortOrder] set to [null]. *)
let clear_sort_order (t : t) : t = Input.clear "sortOrder" t

(** [clear_title t] is [t] with [title] set to [null]. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_metafields t] is [t] with [metafields] set to [null]. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_seo t] is [t] with [seo] set to [null]. *)
let clear_seo (t : t) : t = Input.clear "seo" t

(** [clear_redirect_new_handle t] is [t] with [redirectNewHandle] set to [null]. *)
let clear_redirect_new_handle (t : t) : t = Input.clear "redirectNewHandle" t

(** [clear_sources_to_delete t] is [t] with [sourcesToDelete] set to [null]. *)
let clear_sources_to_delete (t : t) : t = Input.clear "sourcesToDelete" t

(** [clear_sources_to_create t] is [t] with [sourcesToCreate] set to [null]. *)
let clear_sources_to_create (t : t) : t = Input.clear "sourcesToCreate" t

(** [clear_sources_to_update t] is [t] with [sourcesToUpdate] set to [null]. *)
let clear_sources_to_update (t : t) : t = Input.clear "sourcesToUpdate" t
