(** The input object [CollectionSourceInclusionConditionInput].

A condition that determines which products are included in a collection.

Available condition types, grouped by what they filter on:

{ul
{- {b Product attributes}: [productTag], [productTitle], [productType], [productVendor], [productStatus], [productCategory].}
{- {b Variant attributes}: [variantTitle], [variantPrice], [variantCompareAtPrice], [variantInventory], [variantWeight].}
{- {b Pricing}: [isPriceReduced].}
{- {b Metafields}: [metafieldBoolean], [metafieldDecimal], [metafieldString], [metafieldStringList], [metafieldMetaobject], [metafieldMetaobjectList], and either [metafieldInteger] or [metafieldInt] for integer metafields. Use [metafieldInteger] before API version 2026-10 and [metafieldInt] from 2026-10 onward. [metafieldInteger] is deprecated as of 2026-10 and removed as of 2027-01.}}

Each condition type specifies its own [relation] (for example, [EQUALS], [CONTAINS], [TAGGED_WITH]) and value shape. Combine multiple conditions in a single source's [inclusion.conditions] list and use the source's [matchType] to require that products match [ANY] or [ALL] of them. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_input

(** [make ()] is the input object with the fields given.

{ul
 {- [product_tag]: A condition based on product tags.}
 {- [product_title]: A condition based on product titles.}
 {- [product_category]: A condition based on product categories.}
 {- [product_type]: A condition based on product types.}
 {- [product_vendor]: A condition based on product vendors.}
 {- [product_status]: A condition based on product status.}
 {- [variant_title]: A condition based on variant titles.}
 {- [variant_price]: A condition based on variant prices.}
 {- [variant_compare_at_price]: A condition based on variant compare at prices.}
 {- [variant_inventory]: A condition based on variant inventory quantities.}
 {- [variant_weight]: A condition based on variant weights.}
 {- [metafield_boolean]: A condition based on boolean metafield values.}
 {- [metafield_int]: A condition based on integer metafield values.}
 {- [metafield_decimal]: A condition based on decimal metafield values.}
 {- [metafield_string]: A condition based on string metafield values.}
 {- [metafield_string_list]: A condition based on string list metafield values.}
 {- [metafield_metaobject]: A condition based on single metaobject reference metafield values.}
 {- [metafield_metaobject_list]: A condition based on metaobject list reference metafield values.}} *)
let make ?product_tag ?product_title ?product_category ?product_type
    ?product_vendor ?product_status ?variant_title ?variant_price
    ?variant_compare_at_price ?variant_inventory ?variant_weight
    ?metafield_boolean ?metafield_int ?metafield_decimal ?metafield_string
    ?metafield_string_list ?metafield_metaobject ?metafield_metaobject_list () :
    t =
  Input.make
    [
      Input.opt "productTag" Input.jsont
        (product_tag
          : Types.collection_source_inclusion_condition_product_tag_input option);
      Input.opt "productTitle" Input.jsont
        (product_title
          : Types.collection_source_inclusion_condition_product_title_input
            option);
      Input.opt "productCategory" Input.jsont
        (product_category
          : Types.collection_source_inclusion_condition_product_category_input
            option);
      Input.opt "productType" Input.jsont
        (product_type
          : Types.collection_source_inclusion_condition_product_type_input
            option);
      Input.opt "productVendor" Input.jsont
        (product_vendor
          : Types.collection_source_inclusion_condition_product_vendor_input
            option);
      Input.opt "productStatus" Input.jsont
        (product_status
          : Types.collection_source_inclusion_condition_product_status_input
            option);
      Input.opt "variantTitle" Input.jsont
        (variant_title
          : Types.collection_source_inclusion_condition_variant_title_input
            option);
      Input.opt "variantPrice" Input.jsont
        (variant_price
          : Types.collection_source_inclusion_condition_variant_price_input
            option);
      Input.opt "variantCompareAtPrice" Input.jsont
        (variant_compare_at_price
          : Types
            .collection_source_inclusion_condition_variant_compare_at_price_input
            option);
      Input.opt "variantInventory" Input.jsont
        (variant_inventory
          : Types.collection_source_inclusion_condition_variant_inventory_input
            option);
      Input.opt "variantWeight" Input.jsont
        (variant_weight
          : Types.collection_source_inclusion_condition_variant_weight_input
            option);
      Input.opt "metafieldBoolean" Input.jsont
        (metafield_boolean
          : Types.collection_source_inclusion_condition_metafield_boolean_input
            option);
      Input.opt "metafieldInt" Input.jsont
        (metafield_int
          : Types.collection_source_inclusion_condition_metafield_int_input
            option);
      Input.opt "metafieldDecimal" Input.jsont
        (metafield_decimal
          : Types.collection_source_inclusion_condition_metafield_decimal_input
            option);
      Input.opt "metafieldString" Input.jsont
        (metafield_string
          : Types.collection_source_inclusion_condition_metafield_string_input
            option);
      Input.opt "metafieldStringList" Input.jsont
        (metafield_string_list
          : Types
            .collection_source_inclusion_condition_metafield_string_list_input
            option);
      Input.opt "metafieldMetaobject" Input.jsont
        (metafield_metaobject
          : Types
            .collection_source_inclusion_condition_metafield_metaobject_input
            option);
      Input.opt "metafieldMetaobjectList" Input.jsont
        (metafield_metaobject_list
          : Types
            .collection_source_inclusion_condition_metafield_metaobject_list_input
            option);
    ]

(** [clear_product_tag t] is [t] with [productTag] set to [null]. *)
let clear_product_tag (t : t) : t = Input.clear "productTag" t

(** [clear_product_title t] is [t] with [productTitle] set to [null]. *)
let clear_product_title (t : t) : t = Input.clear "productTitle" t

(** [clear_product_category t] is [t] with [productCategory] set to [null]. *)
let clear_product_category (t : t) : t = Input.clear "productCategory" t

(** [clear_product_type t] is [t] with [productType] set to [null]. *)
let clear_product_type (t : t) : t = Input.clear "productType" t

(** [clear_product_vendor t] is [t] with [productVendor] set to [null]. *)
let clear_product_vendor (t : t) : t = Input.clear "productVendor" t

(** [clear_product_status t] is [t] with [productStatus] set to [null]. *)
let clear_product_status (t : t) : t = Input.clear "productStatus" t

(** [clear_variant_title t] is [t] with [variantTitle] set to [null]. *)
let clear_variant_title (t : t) : t = Input.clear "variantTitle" t

(** [clear_variant_price t] is [t] with [variantPrice] set to [null]. *)
let clear_variant_price (t : t) : t = Input.clear "variantPrice" t

(** [clear_variant_compare_at_price t] is [t] with [variantCompareAtPrice] set to [null]. *)
let clear_variant_compare_at_price (t : t) : t =
  Input.clear "variantCompareAtPrice" t

(** [clear_variant_inventory t] is [t] with [variantInventory] set to [null]. *)
let clear_variant_inventory (t : t) : t = Input.clear "variantInventory" t

(** [clear_variant_weight t] is [t] with [variantWeight] set to [null]. *)
let clear_variant_weight (t : t) : t = Input.clear "variantWeight" t

(** [clear_metafield_boolean t] is [t] with [metafieldBoolean] set to [null]. *)
let clear_metafield_boolean (t : t) : t = Input.clear "metafieldBoolean" t

(** [clear_metafield_int t] is [t] with [metafieldInt] set to [null]. *)
let clear_metafield_int (t : t) : t = Input.clear "metafieldInt" t

(** [clear_metafield_decimal t] is [t] with [metafieldDecimal] set to [null]. *)
let clear_metafield_decimal (t : t) : t = Input.clear "metafieldDecimal" t

(** [clear_metafield_string t] is [t] with [metafieldString] set to [null]. *)
let clear_metafield_string (t : t) : t = Input.clear "metafieldString" t

(** [clear_metafield_string_list t] is [t] with [metafieldStringList] set to [null]. *)
let clear_metafield_string_list (t : t) : t =
  Input.clear "metafieldStringList" t

(** [clear_metafield_metaobject t] is [t] with [metafieldMetaobject] set to [null]. *)
let clear_metafield_metaobject (t : t) : t = Input.clear "metafieldMetaobject" t

(** [clear_metafield_metaobject_list t] is [t] with [metafieldMetaobjectList] set to [null]. *)
let clear_metafield_metaobject_list (t : t) : t =
  Input.clear "metafieldMetaobjectList" t
