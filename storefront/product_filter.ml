(** The input object [ProductFilter].

The input fields for a filter used to view a subset of products in a collection. By default, the [available] and [price] filters are enabled. Filters are customized with the Shopify Search & Discovery app. Learn more about {{:https://help.shopify.com/manual/online-store/themes/customizing-themes/storefront-filters} customizing storefront filtering}. *)

open Graphql_select

type t = Types.product_filter

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_available]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_available t] is [t] with the field [available] set to [null], whatever [make] gave it. This is not the same as leaving [~available] out of [make]: see {!make}. *)
let clear_available (t : t) : t = Input.clear "available" t

(** [clear_variant_option t] is [t] with the field [variantOption] set to [null], whatever [make] gave it. This is not the same as leaving [~variant_option] out of [make]: see {!make}. *)
let clear_variant_option (t : t) : t = Input.clear "variantOption" t

(** [clear_category t] is [t] with the field [category] set to [null], whatever [make] gave it. This is not the same as leaving [~category] out of [make]: see {!make}. *)
let clear_category (t : t) : t = Input.clear "category" t

(** [clear_taxonomy_metafield t] is [t] with the field [taxonomyMetafield] set to [null], whatever [make] gave it. This is not the same as leaving [~taxonomy_metafield] out of [make]: see {!make}. *)
let clear_taxonomy_metafield (t : t) : t = Input.clear "taxonomyMetafield" t

(** [clear_product_type t] is [t] with the field [productType] set to [null], whatever [make] gave it. This is not the same as leaving [~product_type] out of [make]: see {!make}. *)
let clear_product_type (t : t) : t = Input.clear "productType" t

(** [clear_product_vendor t] is [t] with the field [productVendor] set to [null], whatever [make] gave it. This is not the same as leaving [~product_vendor] out of [make]: see {!make}. *)
let clear_product_vendor (t : t) : t = Input.clear "productVendor" t

(** [clear_price t] is [t] with the field [price] set to [null], whatever [make] gave it. This is not the same as leaving [~price] out of [make]: see {!make}. *)
let clear_price (t : t) : t = Input.clear "price" t

(** [clear_product_metafield t] is [t] with the field [productMetafield] set to [null], whatever [make] gave it. This is not the same as leaving [~product_metafield] out of [make]: see {!make}. *)
let clear_product_metafield (t : t) : t = Input.clear "productMetafield" t

(** [clear_variant_metafield t] is [t] with the field [variantMetafield] set to [null], whatever [make] gave it. This is not the same as leaving [~variant_metafield] out of [make]: see {!make}. *)
let clear_variant_metafield (t : t) : t = Input.clear "variantMetafield" t

(** [clear_tag t] is [t] with the field [tag] set to [null], whatever [make] gave it. This is not the same as leaving [~tag] out of [make]: see {!make}. *)
let clear_tag (t : t) : t = Input.clear "tag" t
