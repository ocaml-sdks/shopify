(** The input object [CollectionSourceInclusionConditionInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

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

(** [product_tag v] is the input object whose one field is [productTag], set to [v].

A condition based on product tags. *)
let product_tag
    (v : Types.collection_source_inclusion_condition_product_tag_input) : t =
  Input.make [ Input.field "productTag" Input.jsont v ]

(** [product_title v] is the input object whose one field is [productTitle], set to [v].

A condition based on product titles. *)
let product_title
    (v : Types.collection_source_inclusion_condition_product_title_input) : t =
  Input.make [ Input.field "productTitle" Input.jsont v ]

(** [product_category v] is the input object whose one field is [productCategory], set to [v].

A condition based on product categories. *)
let product_category
    (v : Types.collection_source_inclusion_condition_product_category_input) : t
    =
  Input.make [ Input.field "productCategory" Input.jsont v ]

(** [product_type v] is the input object whose one field is [productType], set to [v].

A condition based on product types. *)
let product_type
    (v : Types.collection_source_inclusion_condition_product_type_input) : t =
  Input.make [ Input.field "productType" Input.jsont v ]

(** [product_vendor v] is the input object whose one field is [productVendor], set to [v].

A condition based on product vendors. *)
let product_vendor
    (v : Types.collection_source_inclusion_condition_product_vendor_input) : t =
  Input.make [ Input.field "productVendor" Input.jsont v ]

(** [product_status v] is the input object whose one field is [productStatus], set to [v].

A condition based on product status. *)
let product_status
    (v : Types.collection_source_inclusion_condition_product_status_input) : t =
  Input.make [ Input.field "productStatus" Input.jsont v ]

(** [variant_title v] is the input object whose one field is [variantTitle], set to [v].

A condition based on variant titles. *)
let variant_title
    (v : Types.collection_source_inclusion_condition_variant_title_input) : t =
  Input.make [ Input.field "variantTitle" Input.jsont v ]

(** [variant_price v] is the input object whose one field is [variantPrice], set to [v].

A condition based on variant prices. *)
let variant_price
    (v : Types.collection_source_inclusion_condition_variant_price_input) : t =
  Input.make [ Input.field "variantPrice" Input.jsont v ]

(** [variant_compare_at_price v] is the input object whose one field is [variantCompareAtPrice], set to [v].

A condition based on variant compare at prices. *)
let variant_compare_at_price
    (v :
      Types.collection_source_inclusion_condition_variant_compare_at_price_input)
    : t =
  Input.make [ Input.field "variantCompareAtPrice" Input.jsont v ]

(** [variant_inventory v] is the input object whose one field is [variantInventory], set to [v].

A condition based on variant inventory quantities. *)
let variant_inventory
    (v : Types.collection_source_inclusion_condition_variant_inventory_input) :
    t =
  Input.make [ Input.field "variantInventory" Input.jsont v ]

(** [variant_weight v] is the input object whose one field is [variantWeight], set to [v].

A condition based on variant weights. *)
let variant_weight
    (v : Types.collection_source_inclusion_condition_variant_weight_input) : t =
  Input.make [ Input.field "variantWeight" Input.jsont v ]

(** [metafield_boolean v] is the input object whose one field is [metafieldBoolean], set to [v].

A condition based on boolean metafield values. *)
let metafield_boolean
    (v : Types.collection_source_inclusion_condition_metafield_boolean_input) :
    t =
  Input.make [ Input.field "metafieldBoolean" Input.jsont v ]

(** [metafield_int v] is the input object whose one field is [metafieldInt], set to [v].

A condition based on integer metafield values. *)
let metafield_int
    (v : Types.collection_source_inclusion_condition_metafield_int_input) : t =
  Input.make [ Input.field "metafieldInt" Input.jsont v ]

(** [metafield_decimal v] is the input object whose one field is [metafieldDecimal], set to [v].

A condition based on decimal metafield values. *)
let metafield_decimal
    (v : Types.collection_source_inclusion_condition_metafield_decimal_input) :
    t =
  Input.make [ Input.field "metafieldDecimal" Input.jsont v ]

(** [metafield_string v] is the input object whose one field is [metafieldString], set to [v].

A condition based on string metafield values. *)
let metafield_string
    (v : Types.collection_source_inclusion_condition_metafield_string_input) : t
    =
  Input.make [ Input.field "metafieldString" Input.jsont v ]

(** [metafield_string_list v] is the input object whose one field is [metafieldStringList], set to [v].

A condition based on string list metafield values. *)
let metafield_string_list
    (v :
      Types.collection_source_inclusion_condition_metafield_string_list_input) :
    t =
  Input.make [ Input.field "metafieldStringList" Input.jsont v ]

(** [metafield_metaobject v] is the input object whose one field is [metafieldMetaobject], set to [v].

A condition based on single metaobject reference metafield values. *)
let metafield_metaobject
    (v : Types.collection_source_inclusion_condition_metafield_metaobject_input)
    : t =
  Input.make [ Input.field "metafieldMetaobject" Input.jsont v ]

(** [metafield_metaobject_list v] is the input object whose one field is [metafieldMetaobjectList], set to [v].

A condition based on metaobject list reference metafield values. *)
let metafield_metaobject_list
    (v :
      Types
      .collection_source_inclusion_condition_metafield_metaobject_list_input) :
    t =
  Input.make [ Input.field "metafieldMetaobjectList" Input.jsont v ]
