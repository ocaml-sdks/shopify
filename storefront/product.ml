(** The object type [Product].

Represents an item listed in a shop's catalog.

Products support multiple {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} product variants}, representing different versions of the same product, and can include various {{:https://shopify.dev/docs/api/storefront/current/interfaces/Media} media} types. Use the {{:https://shopify.dev/docs/api/storefront/current/objects/Product#field-Product.fields.selectedOrFirstAvailableVariant} [selectedOrFirstAvailableVariant]} or {{:https://shopify.dev/docs/api/storefront/current/objects/Product#field-Product.fields.variantBySelectedOptions} [variantBySelectedOptions]} fields to help customers find the right variant based on their selections.

Products can be organized into {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} collections}, associated with {{:https://shopify.dev/docs/api/storefront/current/objects/SellingPlanGroup} selling plans} for subscriptions, and extended with custom data through {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} metafields}.

Learn more about working with {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections} products and collections}. *)

open Graphql_select

type t = Types.product

(** A list of variants whose selected options differ with the provided selected options by one, ordered by variant id. If selected options are not provided, adjacent variants to the first available variant is returned.

Note that this field returns an array of variants. In most cases, the number of variants in this array will be low. However, with a low number of options and a high number of values per option, the number of variants returned here can be high. In such cases, it recommended to avoid using this field.

This list of variants can be used in combination with the [options] field to build a rich variant picker that includes variant availability or other variant information.

{ul
 {- [selected_options]: The input fields used for a selected option.

The input must not contain more than [250] values.}
 {- [ignore_unknown_options]: Whether to ignore product options that are not present on the requested product.}
 {- [case_insensitive_match]: Whether to perform case insensitive match on option names and values.}} *)
let adjacent_variants ?selected_options ?ignore_unknown_options
    ?case_insensitive_match (sel : ('a, Types.product_variant) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "adjacentVariants" "ProductVariant"
    Field.(non_null (list (non_null named)))
    ~args:
      [
        Field.opt "selectedOptions" "[SelectedOptionInput!]"
          (Jsont.list Input.jsont)
          (selected_options : Types.selected_option_input list option);
        Field.opt "ignoreUnknownOptions" "Boolean" Jsont.bool
          ignore_unknown_options;
        Field.opt "caseInsensitiveMatch" "Boolean" Jsont.bool
          case_insensitive_match;
      ]
    sel

(** Indicates if at least one product variant is available for sale. *)
let available_for_sale : (bool, t) Selection.t =
  Field.scalar "availableForSale" "Boolean" Field.(non_null named) Jsont.bool

(** The category of a product from {{:https://shopify.github.io/product-taxonomy/releases/unstable/?categoryId=sg-4-17-2-17} Shopify's Standard Product Taxonomy}. *)
let category (sel : ('a, Types.taxonomy_category) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "category" "TaxonomyCategory" Field.named sel

(** A list of {{:/docs/api/storefront/latest/objects/Collection} collections} that include the product.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let collections ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.collection_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "collections" "CollectionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The {{:https://help.shopify.com/manual/products/details/product-pricing/sale-pricing} compare-at price range} of the product in the shop's default currency. *)
let compare_at_price_range (sel : ('a, Types.product_price_range) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "compareAtPriceRange" "ProductPriceRange" Field.(non_null named) sel

(** The date and time when the product was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A single-line description of the product, with {{:https://developer.mozilla.org/en-US/docs/Web/HTML} HTML tags} removed.

{ul
 {- [truncate_at]: Truncates a string after the given length.}} *)
let description ?truncate_at () : (string, t) Selection.t =
  Field.scalar "description" "String"
    Field.(non_null named)
    ~args:[ Field.opt "truncateAt" "Int" Scalar.small_int truncate_at ]
    Jsont.string

(** The description of the product, with HTML tags. For example, the description might include bold [<strong></strong>] and italic [<i></i>] text. *)
let description_html : (Types.html, t) Selection.t =
  Field.scalar "descriptionHtml" "HTML" Field.(non_null named) Html.jsont

(** An encoded string containing all option value combinations with a corresponding variant that is currently available for sale.

Integers represent option and values: \[0,1\] represents option_value at array index 0 for the option at array index 0

[:], [,], [ ] and [-] are control characters. [:] indicates a new option. ex: 0:1 indicates value 0 for the option in position 1, value 1 for the option in position 2. [,] indicates the end of a repeated prefix, multiple consecutive commas indicate the end of multiple repeated prefixes. [ ] indicates a gap in the sequence of option values. ex: 0 4 indicates option values in position 0 and 4 are present. [-] indicates a continuous range of option values. ex: 0 1-3 4

Decoding process:

Example options: \[Size, Color, Material\] Example values: \[\[Small, Medium, Large\], \[Red, Blue\], \[Cotton, Wool\]\] Example encoded string: "0:0:0,1:0-1,,1:0:0-1,1:1,,2:0:1,1:0,,"

Step 1: Expand ranges into the numbers they represent: "0:0:0,1:0 1,,1:0:0 1,1:1,,2:0:1,1:0,," Step 2: Expand repeated prefixes: "0:0:0,0:1:0 1,1:0:0 1,1:1:1,2:0:1,2:1:0," Step 3: Expand shared prefixes so data is encoded as a string: "0:0:0,0:1:0,0:1:1,1:0:0,1:0:1,1:1:1,2:0:1,2:1:0," Step 4: Map to options + option values to determine existing variants:

\[Small, Red, Cotton\] (0:0:0), \[Small, Blue, Cotton\] (0:1:0), \[Small, Blue, Wool\] (0:1:1), \[Medium, Red, Cotton\] (1:0:0), \[Medium, Red, Wool\] (1:0:1), \[Medium, Blue, Wool\] (1:1:1), \[Large, Red, Wool\] (2:0:1), \[Large, Blue, Cotton\] (2:1:0). *)
let encoded_variant_availability : (string option, t) Selection.t =
  Field.scalar "encodedVariantAvailability" "String" Field.named Jsont.string

(** An encoded string containing all option value combinations with a corresponding variant.

Integers represent option and values: \[0,1\] represents option_value at array index 0 for the option at array index 0

[:], [,], [ ] and [-] are control characters. [:] indicates a new option. ex: 0:1 indicates value 0 for the option in position 1, value 1 for the option in position 2. [,] indicates the end of a repeated prefix, multiple consecutive commas indicate the end of multiple repeated prefixes. [ ] indicates a gap in the sequence of option values. ex: 0 4 indicates option values in position 0 and 4 are present. [-] indicates a continuous range of option values. ex: 0 1-3 4

Decoding process:

Example options: \[Size, Color, Material\] Example values: \[\[Small, Medium, Large\], \[Red, Blue\], \[Cotton, Wool\]\] Example encoded string: "0:0:0,1:0-1,,1:0:0-1,1:1,,2:0:1,1:0,,"

Step 1: Expand ranges into the numbers they represent: "0:0:0,1:0 1,,1:0:0 1,1:1,,2:0:1,1:0,," Step 2: Expand repeated prefixes: "0:0:0,0:1:0 1,1:0:0 1,1:1:1,2:0:1,2:1:0," Step 3: Expand shared prefixes so data is encoded as a string: "0:0:0,0:1:0,0:1:1,1:0:0,1:0:1,1:1:1,2:0:1,2:1:0," Step 4: Map to options + option values to determine existing variants:

\[Small, Red, Cotton\] (0:0:0), \[Small, Blue, Cotton\] (0:1:0), \[Small, Blue, Wool\] (0:1:1), \[Medium, Red, Cotton\] (1:0:0), \[Medium, Red, Wool\] (1:0:1), \[Medium, Blue, Wool\] (1:1:1), \[Large, Red, Wool\] (2:0:1), \[Large, Blue, Cotton\] (2:1:0). *)
let encoded_variant_existence : (string option, t) Selection.t =
  Field.scalar "encodedVariantExistence" "String" Field.named Jsont.string

(** The featured image for the product.

This field is functionally equivalent to [images(first: 1)]. *)
let featured_image (sel : ('a, Types.image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "featuredImage" "Image" Field.named sel

(** A unique, human-readable string of the product's title. A handle can contain letters, hyphens ([-]), and numbers, but no spaces. The handle is used in the online store URL for the product. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** List of images associated with the product.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}} *)
let images ?first ?after ?last ?before ?reverse ?sort_key
    (sel : ('a, Types.image_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "images" "ImageConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ProductImageSortKeys" Product_image_sort_keys.jsont
          sort_key;
      ]
    sel

(** Whether the product is a gift card. *)
let is_gift_card : (bool, t) Selection.t =
  Field.scalar "isGiftCard" "Boolean" Field.(non_null named) Jsont.bool

(** The {{:/docs/apps/build/online-store/product-media} media} that are associated with the product. Valid media are images, 3D models, videos.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}} *)
let media ?first ?after ?last ?before ?reverse ?sort_key
    (sel : ('a, Types.media_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "media" "MediaConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ProductMediaSortKeys" Product_media_sort_keys.jsont
          sort_key;
      ]
    sel

(** A {{:https://shopify.dev/docs/apps/build/custom-data} custom field}, including its [namespace] and [key], that's associated with a Shopify resource for the purposes of adding and storing additional information.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The identifier for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [identifiers]: The list of metafields to retrieve by namespace and key.

The input must not contain more than [250] values.}} *)
let metafields ~(identifiers : Types.has_metafields_identifier list)
    (sel : ('a, Types.metafield) Selection.t) : ('a option list, t) Selection.t
    =
  Field.obj "metafields" "Metafield"
    Field.(non_null (list named))
    ~args:
      [
        Field.arg "identifiers" "[HasMetafieldsIdentifier!]!"
          (Jsont.list Input.jsont) identifiers;
      ]
    sel

(** The product's URL on the online store. If [null], then the product isn't published to the online store sales channel. *)
let online_store_url : (Types.url option, t) Selection.t =
  Field.scalar "onlineStoreUrl" "URL" Field.named Url.jsont

(** A list of product options. The limit is defined by the {{:/docs/api/admin-graphql/latest/objects/Shop#field-resourcelimits} shop's resource limits for product options} ([Shop.resourceLimits.maxProductOptions]).

{ul
 {- [first]: Truncate the array result to this size.}} *)
let options ?first (sel : ('a, Types.product_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "options" "ProductOption"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "first" "Int" Scalar.small_int first ]
    sel

(** The minimum and maximum prices of a product, expressed in decimal numbers. For example, if the product is priced between $10.00 and $50.00, then the price range is $10.00 - $50.00. *)
let price_range (sel : ('a, Types.product_price_range) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "priceRange" "ProductPriceRange" Field.(non_null named) sel

(** The {{:https://help.shopify.com/manual/products/details/product-type} product type} that merchants define. *)
let product_type : (string, t) Selection.t =
  Field.scalar "productType" "String" Field.(non_null named) Jsont.string

(** The date and time when the product was published to the channel. *)
let published_at : (Ptime.t, t) Selection.t =
  Field.scalar "publishedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Whether the product can only be purchased with a {{:/docs/apps/build/purchase-options/subscriptions/selling-plans} selling plan}. Products that are sold on subscription ([requiresSellingPlan: true]) can be updated only for online stores. If you update a product to be subscription-only ([requiresSellingPlan: true]), then the product is unpublished from all channels, except the online store. *)
let requires_selling_plan : (bool, t) Selection.t =
  Field.scalar "requiresSellingPlan" "Boolean" Field.(non_null named) Jsont.bool

(** Find an active product variant based on selected options, availability or the first variant.

All arguments are optional. If no selected options are provided, the first available variant is returned. If no variants are available, the first variant is returned.

{ul
 {- [selected_options]: The input fields used for a selected option.

The input must not contain more than [250] values.}
 {- [ignore_unknown_options]: Whether to ignore unknown product options.}
 {- [case_insensitive_match]: Whether to perform case insensitive match on option names and values.}} *)
let selected_or_first_available_variant ?selected_options
    ?ignore_unknown_options ?case_insensitive_match
    (sel : ('a, Types.product_variant) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "selectedOrFirstAvailableVariant" "ProductVariant" Field.named
    ~args:
      [
        Field.opt "selectedOptions" "[SelectedOptionInput!]"
          (Jsont.list Input.jsont)
          (selected_options : Types.selected_option_input list option);
        Field.opt "ignoreUnknownOptions" "Boolean" Jsont.bool
          ignore_unknown_options;
        Field.opt "caseInsensitiveMatch" "Boolean" Jsont.bool
          case_insensitive_match;
      ]
    sel

(** A list of all {{:/docs/apps/build/purchase-options/subscriptions/selling-plans/build-a-selling-plan} selling plan groups} that are associated with the product either directly, or through the product's variants.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let selling_plan_groups ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.selling_plan_group_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sellingPlanGroups" "SellingPlanGroupConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The {{:https://help.shopify.com/manual/promoting-marketing/seo/adding-keywords} SEO title and description} that are associated with a product. *)
let seo (sel : ('a, Types.seo) Selection.t) : ('a, t) Selection.t =
  Field.obj "seo" "SEO" Field.(non_null named) sel

(** A comma-separated list of searchable keywords that are associated with the product. For example, a merchant might apply the [sports] and [summer] tags to products that are associated with sportwear for summer. Updating [tags] overwrites any existing tags that were previously added to the product. To add new tags without overwriting existing tags, use the GraphQL Admin API's {{:/docs/api/admin-graphql/latest/mutations/tagsadd} [tagsAdd]} mutation. *)
let tags : (string list, t) Selection.t =
  Field.scalar "tags" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The name for the product that displays to customers. The title is used to construct the product's handle. For example, if a product is titled "Black Sunglasses", then the handle is [black-sunglasses]. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The quantity of inventory that's in stock. *)
let total_inventory : (int option, t) Selection.t =
  Field.scalar "totalInventory" "Int" Field.named Scalar.small_int

(** URL parameters to be added to a page URL to track the origin of on-site search traffic for {{:https://help.shopify.com/manual/reports-and-analytics/shopify-reports/report-types/default-reports/behaviour-reports} analytics reporting}. Returns a result when accessed through the {{:https://shopify.dev/docs/api/storefront/current/queries/search} search} or {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} predictiveSearch} queries, otherwise returns null. *)
let tracking_parameters : (string option, t) Selection.t =
  Field.scalar "trackingParameters" "String" Field.named Jsont.string

(** The date and time when the product was last modified. A product's [updatedAt] value can change for different reasons. For example, if an order is placed for a product that has inventory tracking set up, then the inventory adjustment is counted as an update. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Find a product’s variant based on its selected options. This is useful for converting a user’s selection of product options into a single matching variant. If there is not a variant for the selected options, [null] will be returned.

{ul
 {- [selected_options]: The input fields used for a selected option.

The input must not contain more than [250] values.}
 {- [ignore_unknown_options]: Whether to ignore unknown product options.}
 {- [case_insensitive_match]: Whether to perform case insensitive match on option names and values.}} *)
let variant_by_selected_options
    ~(selected_options : Types.selected_option_input list)
    ?ignore_unknown_options ?case_insensitive_match
    (sel : ('a, Types.product_variant) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "variantBySelectedOptions" "ProductVariant" Field.named
    ~args:
      [
        Field.arg "selectedOptions" "[SelectedOptionInput!]!"
          (Jsont.list Input.jsont) selected_options;
        Field.opt "ignoreUnknownOptions" "Boolean" Jsont.bool
          ignore_unknown_options;
        Field.opt "caseInsensitiveMatch" "Boolean" Jsont.bool
          case_insensitive_match;
      ]
    sel

(** A list of {{:/docs/api/storefront/latest/objects/ProductVariant} variants} that are associated with the product.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}} *)
let variants ?first ?after ?last ?before ?reverse ?sort_key
    (sel : ('a, Types.product_variant_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "variants" "ProductVariantConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ProductVariantSortKeys"
          Product_variant_sort_keys.jsont sort_key;
      ]
    sel

(** The number of {{:/docs/api/storefront/latest/objects/ProductVariant} variants} that are associated with the product. *)
let variants_count (sel : ('a, Types.count) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "variantsCount" "Count" Field.named sel

(** The name of the product's vendor. *)
let vendor : (string, t) Selection.t =
  Field.scalar "vendor" "String" Field.(non_null named) Jsont.string

(** [collections] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let collections_paged ?first ?after ?reverse
    (sel : ('a, Types.collection) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Product"
    (fun after -> collections ?first ?after ?reverse (Connection.page sel))
    after

(** [images] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}} *)
let images_paged ?first ?after ?reverse ?sort_key
    (sel : ('a, Types.image) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Product"
    (fun after -> images ?first ?after ?reverse ?sort_key (Connection.page sel))
    after

(** [media] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}} *)
let media_paged ?first ?after ?reverse ?sort_key
    (sel : ('a, Types.media) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Product"
    (fun after -> media ?first ?after ?reverse ?sort_key (Connection.page sel))
    after

(** [selling_plan_groups] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let selling_plan_groups_paged ?first ?after ?reverse
    (sel : ('a, Types.selling_plan_group) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Product"
    (fun after ->
      selling_plan_groups ?first ?after ?reverse (Connection.page sel))
    after

(** [variants] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}} *)
let variants_paged ?first ?after ?reverse ?sort_key
    (sel : ('a, Types.product_variant) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Product"
    (fun after ->
      variants ?first ?after ?reverse ?sort_key (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Product] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Product" sel ids
