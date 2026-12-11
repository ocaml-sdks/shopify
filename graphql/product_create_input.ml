(** The input object [ProductCreateInput].

The input fields required to create a product. *)

open Graphql_select

type t = Types.product_create_input

(** [make ()] is the input object with the fields given.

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
 {- [gift_card]: Whether the product is a gift card.}
 {- [collections_to_join]: A list of collection IDs to associate with the product.}
 {- [combined_listing_role]: The role of the product in a {{:https://shopify.dev/apps/build/product-merchandising/combined-listings} combined listing}.}
 {- [metafields]: The {{:https://shopify.dev/docs/apps/build/custom-data} custom fields} to associate with the product for the purposes of adding and storing additional information.}
 {- [product_options]: A list of product options and option values. The limit on the number of options is defined by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Shop#field-resourcelimits} shop's resource limits for product options} ([Shop.resourceLimits.maxProductOptions]). There's no limit on the number of option values.}
 {- [status]: The {{:https://help.shopify.com/manual/products/details/product-details-page#product-status} product status}, which controls visibility across all sales channels.}
 {- [requires_selling_plan]: Whether the product can only be purchased with a {{:https://shopify.dev/docs/apps/build/purchase-options/subscriptions/selling-plans} selling plan}. Products that are sold on subscription ([requiresSellingPlan: true]) can be updated only for online stores. If you update a product to be subscription-only ([requiresSellingPlan: true]), then the product is unpublished from all channels except the online store.}
 {- [claim_ownership]: The input field to enable an app to provide additional product features. For example, you can specify {{:https://shopify.dev/docs/api/admin-graphql/latest/input-objects/ProductClaimOwnershipInput#field-bundles} [bundles: true]} in the [claimOwnership] field to let an app add a {{:https://shopify.dev/docs/apps/build/product-merchandising/bundles/product-configuration-extension/add-merchant-config-ui} product configuration extension}.}} *)
let make ?description_html ?handle ?seo ?product_type ?tags ?template_suffix
    ?gift_card_template_suffix ?title ?vendor ?category ?gift_card
    ?collections_to_join ?combined_listing_role ?metafields ?product_options
    ?status ?requires_selling_plan ?claim_ownership () : t =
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
      Input.opt "giftCard" Jsont.bool gift_card;
      Input.opt "collectionsToJoin" (Jsont.list Id.jsont) collections_to_join;
      Input.opt "combinedListingRole" Combined_listings_role.jsont
        combined_listing_role;
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields : Types.metafield_input list option);
      Input.opt "productOptions" (Jsont.list Input.jsont)
        (product_options : Types.option_create_input list option);
      Input.opt "status" Product_status.jsont status;
      Input.opt "requiresSellingPlan" Jsont.bool requires_selling_plan;
      Input.opt "claimOwnership" Input.jsont
        (claim_ownership : Types.product_claim_ownership_input option);
    ]

(** [clear_description_html t] is [t] with [descriptionHtml] set to [null]. *)
let clear_description_html (t : t) : t = Input.clear "descriptionHtml" t

(** [clear_handle t] is [t] with [handle] set to [null]. *)
let clear_handle (t : t) : t = Input.clear "handle" t

(** [clear_seo t] is [t] with [seo] set to [null]. *)
let clear_seo (t : t) : t = Input.clear "seo" t

(** [clear_product_type t] is [t] with [productType] set to [null]. *)
let clear_product_type (t : t) : t = Input.clear "productType" t

(** [clear_tags t] is [t] with [tags] set to [null]. *)
let clear_tags (t : t) : t = Input.clear "tags" t

(** [clear_template_suffix t] is [t] with [templateSuffix] set to [null]. *)
let clear_template_suffix (t : t) : t = Input.clear "templateSuffix" t

(** [clear_gift_card_template_suffix t] is [t] with [giftCardTemplateSuffix] set to [null]. *)
let clear_gift_card_template_suffix (t : t) : t =
  Input.clear "giftCardTemplateSuffix" t

(** [clear_title t] is [t] with [title] set to [null]. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_vendor t] is [t] with [vendor] set to [null]. *)
let clear_vendor (t : t) : t = Input.clear "vendor" t

(** [clear_category t] is [t] with [category] set to [null]. *)
let clear_category (t : t) : t = Input.clear "category" t

(** [clear_gift_card t] is [t] with [giftCard] set to [null]. *)
let clear_gift_card (t : t) : t = Input.clear "giftCard" t

(** [clear_collections_to_join t] is [t] with [collectionsToJoin] set to [null]. *)
let clear_collections_to_join (t : t) : t = Input.clear "collectionsToJoin" t

(** [clear_combined_listing_role t] is [t] with [combinedListingRole] set to [null]. *)
let clear_combined_listing_role (t : t) : t =
  Input.clear "combinedListingRole" t

(** [clear_metafields t] is [t] with [metafields] set to [null]. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_product_options t] is [t] with [productOptions] set to [null]. *)
let clear_product_options (t : t) : t = Input.clear "productOptions" t

(** [clear_status t] is [t] with [status] set to [null]. *)
let clear_status (t : t) : t = Input.clear "status" t

(** [clear_requires_selling_plan t] is [t] with [requiresSellingPlan] set to [null]. *)
let clear_requires_selling_plan (t : t) : t =
  Input.clear "requiresSellingPlan" t

(** [clear_claim_ownership t] is [t] with [claimOwnership] set to [null]. *)
let clear_claim_ownership (t : t) : t = Input.clear "claimOwnership" t
