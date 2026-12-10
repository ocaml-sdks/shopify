(** The input object [CollectionSourceExclusionConditionInput].

The input fields for a condition that determines which products are excluded from a collection. Exactly one condition type must be provided. *)

open Graphql_select

type t = Types.collection_source_exclusion_condition_input

(** [make ()] is the input object with the fields given.

{ul
 {- [product_tag]: A condition based on product tags.}
 {- [product_type]: A condition based on product types.}
 {- [product_vendor]: A condition based on product vendors.}
 {- [product_category]: A condition based on product categories.}
 {- [collection]: A condition based on collections.}} *)
let make ?product_tag ?product_type ?product_vendor ?product_category
    ?collection () : t =
  Input.make
    [
      Input.opt "productTag" Input.jsont
        (product_tag
          : Types.collection_source_exclusion_condition_product_tag_input option);
      Input.opt "productType" Input.jsont
        (product_type
          : Types.collection_source_exclusion_condition_product_type_input
            option);
      Input.opt "productVendor" Input.jsont
        (product_vendor
          : Types.collection_source_exclusion_condition_product_vendor_input
            option);
      Input.opt "productCategory" Input.jsont
        (product_category
          : Types.collection_source_exclusion_condition_product_category_input
            option);
      Input.opt "collection" Input.jsont
        (collection
          : Types.collection_source_exclusion_condition_collection_input option);
    ]

(** [clear_product_tag t] is [t] with [productTag] set to [null]. *)
let clear_product_tag (t : t) : t = Input.clear "productTag" t

(** [clear_product_type t] is [t] with [productType] set to [null]. *)
let clear_product_type (t : t) : t = Input.clear "productType" t

(** [clear_product_vendor t] is [t] with [productVendor] set to [null]. *)
let clear_product_vendor (t : t) : t = Input.clear "productVendor" t

(** [clear_product_category t] is [t] with [productCategory] set to [null]. *)
let clear_product_category (t : t) : t = Input.clear "productCategory" t

(** [clear_collection t] is [t] with [collection] set to [null]. *)
let clear_collection (t : t) : t = Input.clear "collection" t
