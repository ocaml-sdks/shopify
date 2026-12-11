(** The input object [ProductFilter].

The input fields for a filter used to view a subset of products in a collection. By default, the [available] and [price] filters are enabled. Filters are customized with the Shopify Search & Discovery app. Learn more about {{:https://help.shopify.com/manual/online-store/themes/customizing-themes/storefront-filters} customizing storefront filtering}. *)

open Graphql_select

type t = Types.product_filter

(** [make ()] is the input object with the fields given.

{ul
 {- [available]: Filter on if the product is available for sale.}
 {- [variant_option]: A variant option to filter on.}
 {- [category]: A product category to filter on.}
 {- [taxonomy_metafield]: A standard product attribute metafield to filter on.}
 {- [product_type]: The product type to filter on.}
 {- [product_vendor]: The product vendor to filter on.}
 {- [price]: A range of prices to filter with-in.}
 {- [product_metafield]: A product metafield to filter on.}
 {- [variant_metafield]: A variant metafield to filter on.}
 {- [tag]: A product tag to filter on.}} *)
let make ?available ?variant_option ?category ?taxonomy_metafield ?product_type
    ?product_vendor ?price ?product_metafield ?variant_metafield ?tag () : t =
  Input.make
    [
      Input.opt "available" Jsont.bool available;
      Input.opt "variantOption" Input.jsont
        (variant_option : Types.variant_option_filter option);
      Input.opt "category" Input.jsont (category : Types.category_filter option);
      Input.opt "taxonomyMetafield" Input.jsont
        (taxonomy_metafield : Types.taxonomy_metafield_filter option);
      Input.opt "productType" Jsont.string product_type;
      Input.opt "productVendor" Jsont.string product_vendor;
      Input.opt "price" Input.jsont (price : Types.price_range_filter option);
      Input.opt "productMetafield" Input.jsont
        (product_metafield : Types.metafield_filter option);
      Input.opt "variantMetafield" Input.jsont
        (variant_metafield : Types.metafield_filter option);
      Input.opt "tag" Jsont.string tag;
    ]

(** [clear_available t] is [t] with [available] set to [null]. *)
let clear_available (t : t) : t = Input.clear "available" t

(** [clear_variant_option t] is [t] with [variantOption] set to [null]. *)
let clear_variant_option (t : t) : t = Input.clear "variantOption" t

(** [clear_category t] is [t] with [category] set to [null]. *)
let clear_category (t : t) : t = Input.clear "category" t

(** [clear_taxonomy_metafield t] is [t] with [taxonomyMetafield] set to [null]. *)
let clear_taxonomy_metafield (t : t) : t = Input.clear "taxonomyMetafield" t

(** [clear_product_type t] is [t] with [productType] set to [null]. *)
let clear_product_type (t : t) : t = Input.clear "productType" t

(** [clear_product_vendor t] is [t] with [productVendor] set to [null]. *)
let clear_product_vendor (t : t) : t = Input.clear "productVendor" t

(** [clear_price t] is [t] with [price] set to [null]. *)
let clear_price (t : t) : t = Input.clear "price" t

(** [clear_product_metafield t] is [t] with [productMetafield] set to [null]. *)
let clear_product_metafield (t : t) : t = Input.clear "productMetafield" t

(** [clear_variant_metafield t] is [t] with [variantMetafield] set to [null]. *)
let clear_variant_metafield (t : t) : t = Input.clear "variantMetafield" t

(** [clear_tag t] is [t] with [tag] set to [null]. *)
let clear_tag (t : t) : t = Input.clear "tag" t
