(** The input object [ProductUpdateInput].

The input fields for updating a product. *)

open Graphql_select

type t = Types.product_update_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_description_html]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [description_html]: The description of the product, with HTML tags. For example, the description might include bold [<strong></strong>] and italic [<i></i>] text.}
 {- [handle]: A unique, human-readable string that's used to identify the product in URLs. A handle can contain letters, hyphens ([-]), and numbers, but no spaces. If no handle is explicitly provided, then the title is used to construct the product's handle. For example, if a product is titled "Black Sunglasses" and no handle is provided, then the handle [black-sunglasses] is generated (unless that handle is already taken, in which case a suffix is added to make the handle unique).}
 {- [seo]: The {{:https://help.shopify.com/manual/promoting-marketing/seo/adding-keywords} SEO title and description} that are associated with a product.}
 {- [product_type]: The {{:https://help.shopify.com/manual/products/details/product-type} product type} that merchants define.}
 {- [tags]: A list of searchable keywords that are associated with the product. For example, a merchant might apply the [sports] and [summer] tags to products that are associated with sportwear for summer.

Updating [tags] overwrites any existing tags that were previously added to the product. To add new tags without overwriting existing tags, use the {{:https://shopify.dev/api/admin-graphql/latest/mutations/tagsadd} [tagsAdd]} mutation.}
 {- [template_suffix]: The {{:https://shopify.dev/docs/storefronts/themes/architecture/templates} theme template} that's used when customers view a product in a store.}
 {- [gift_card_template_suffix]: The {{:https://shopify.dev/docs/storefronts/themes/architecture/templates} theme template} that's used when customers view a gift card in a store.}
 {- [title]: The name for the product that displays to customers. If no handle is explicitly provided, then the title is used to construct the product's handle. For example, if a product is titled "Black Sunglasses" and no handle is provided, then the handle [black-sunglasses] is generated.}
 {- [vendor]: The name of the product's vendor.}
 {- [category]: The ID of the {{:https://shopify.github.io/product-taxonomy/releases/unstable/?categoryId=sg-4-17-2-17} category} that's associated with the product.}
 {- [redirect_new_handle]: Whether a redirect is required after a new handle has been provided. If [true], then the old handle is redirected to the new one automatically.}
 {- [id]: The product's ID.}
 {- [collections_to_join]: A list of collection IDs to associate with the product.}
 {- [collections_to_leave]: The collection IDs to disassociate from the product.}
 {- [delete_conflicting_constrained_metafields]: Whether to delete metafields whose constraints don't match the product's category. Can only be used when updating the product's category.}
 {- [metafields]: The {{:https://shopify.dev/docs/apps/build/custom-data} custom fields} to associate with the product for the purposes of adding and storing additional information.}
 {- [status]: The {{:https://help.shopify.com/manual/products/details/product-details-page#product-status} product status}, which controls visibility across all sales channels.}
 {- [requires_selling_plan]: Whether the product can only be purchased with a {{:https://shopify.dev/docs/apps/build/purchase-options/subscriptions/selling-plans} selling plan}. Products that are sold on subscription ([requiresSellingPlan: true]) can be updated only for online stores. If you update a product to be subscription-only ([requiresSellingPlan: true]), then the product is unpublished from all channels except the online store.}} *)
let make ?description_html ?handle ?seo ?product_type ?tags ?template_suffix
    ?gift_card_template_suffix ?title ?vendor ?category ?redirect_new_handle ?id
    ?collections_to_join ?collections_to_leave
    ?delete_conflicting_constrained_metafields ?metafields ?status
    ?requires_selling_plan () : t =
  Input.make
    [
      Input.opt "descriptionHtml" Jsont.string description_html;
      Input.opt "handle" Jsont.string handle;
      Input.opt "seo" Input.jsont (seo : Types.seo_input option);
      Input.opt "productType" Jsont.string product_type;
      Input.opt "tags" (Jsont.list Jsont.string) tags;
      Input.opt "templateSuffix" Jsont.string template_suffix;
      Input.opt "giftCardTemplateSuffix" Jsont.string gift_card_template_suffix;
      Input.opt "title" Jsont.string title;
      Input.opt "vendor" Jsont.string vendor;
      Input.opt "category" Id.jsont category;
      Input.opt "redirectNewHandle" Jsont.bool redirect_new_handle;
      Input.opt "id" Id.jsont id;
      Input.opt "collectionsToJoin" (Jsont.list Id.jsont) collections_to_join;
      Input.opt "collectionsToLeave" (Jsont.list Id.jsont) collections_to_leave;
      Input.opt "deleteConflictingConstrainedMetafields" Jsont.bool
        delete_conflicting_constrained_metafields;
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields : Types.metafield_input list option);
      Input.opt "status" Product_status.jsont status;
      Input.opt "requiresSellingPlan" Jsont.bool requires_selling_plan;
    ]

(** [clear_description_html t] is [t] with the field [descriptionHtml] set to [null], whatever [make] gave it. This is not the same as leaving [~description_html] out of [make]: see {!make}. *)
let clear_description_html (t : t) : t = Input.clear "descriptionHtml" t

(** [clear_handle t] is [t] with the field [handle] set to [null], whatever [make] gave it. This is not the same as leaving [~handle] out of [make]: see {!make}. *)
let clear_handle (t : t) : t = Input.clear "handle" t

(** [clear_seo t] is [t] with the field [seo] set to [null], whatever [make] gave it. This is not the same as leaving [~seo] out of [make]: see {!make}. *)
let clear_seo (t : t) : t = Input.clear "seo" t

(** [clear_product_type t] is [t] with the field [productType] set to [null], whatever [make] gave it. This is not the same as leaving [~product_type] out of [make]: see {!make}. *)
let clear_product_type (t : t) : t = Input.clear "productType" t

(** [clear_tags t] is [t] with the field [tags] set to [null], whatever [make] gave it. This is not the same as leaving [~tags] out of [make]: see {!make}. *)
let clear_tags (t : t) : t = Input.clear "tags" t

(** [clear_template_suffix t] is [t] with the field [templateSuffix] set to [null], whatever [make] gave it. This is not the same as leaving [~template_suffix] out of [make]: see {!make}. *)
let clear_template_suffix (t : t) : t = Input.clear "templateSuffix" t

(** [clear_gift_card_template_suffix t] is [t] with the field [giftCardTemplateSuffix] set to [null], whatever [make] gave it. This is not the same as leaving [~gift_card_template_suffix] out of [make]: see {!make}. *)
let clear_gift_card_template_suffix (t : t) : t =
  Input.clear "giftCardTemplateSuffix" t

(** [clear_title t] is [t] with the field [title] set to [null], whatever [make] gave it. This is not the same as leaving [~title] out of [make]: see {!make}. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_vendor t] is [t] with the field [vendor] set to [null], whatever [make] gave it. This is not the same as leaving [~vendor] out of [make]: see {!make}. *)
let clear_vendor (t : t) : t = Input.clear "vendor" t

(** [clear_category t] is [t] with the field [category] set to [null], whatever [make] gave it. This is not the same as leaving [~category] out of [make]: see {!make}. *)
let clear_category (t : t) : t = Input.clear "category" t

(** [clear_redirect_new_handle t] is [t] with the field [redirectNewHandle] set to [null], whatever [make] gave it. This is not the same as leaving [~redirect_new_handle] out of [make]: see {!make}. *)
let clear_redirect_new_handle (t : t) : t = Input.clear "redirectNewHandle" t

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_collections_to_join t] is [t] with the field [collectionsToJoin] set to [null], whatever [make] gave it. This is not the same as leaving [~collections_to_join] out of [make]: see {!make}. *)
let clear_collections_to_join (t : t) : t = Input.clear "collectionsToJoin" t

(** [clear_collections_to_leave t] is [t] with the field [collectionsToLeave] set to [null], whatever [make] gave it. This is not the same as leaving [~collections_to_leave] out of [make]: see {!make}. *)
let clear_collections_to_leave (t : t) : t = Input.clear "collectionsToLeave" t

(** [clear_delete_conflicting_constrained_metafields t] is [t] with the field [deleteConflictingConstrainedMetafields] set to [null], whatever [make] gave it. This is not the same as leaving [~delete_conflicting_constrained_metafields] out of [make]: see {!make}. *)
let clear_delete_conflicting_constrained_metafields (t : t) : t =
  Input.clear "deleteConflictingConstrainedMetafields" t

(** [clear_metafields t] is [t] with the field [metafields] set to [null], whatever [make] gave it. This is not the same as leaving [~metafields] out of [make]: see {!make}. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_status t] is [t] with the field [status] set to [null], whatever [make] gave it. This is not the same as leaving [~status] out of [make]: see {!make}. *)
let clear_status (t : t) : t = Input.clear "status" t

(** [clear_requires_selling_plan t] is [t] with the field [requiresSellingPlan] set to [null], whatever [make] gave it. This is not the same as leaving [~requires_selling_plan] out of [make]: see {!make}. *)
let clear_requires_selling_plan (t : t) : t =
  Input.clear "requiresSellingPlan" t
