(** The input object [CollectionSourceInclusionConditionUpdateInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

The input fields for updating a condition that determines which products are included in a collection. Exactly one condition type must be provided. *)

open Graphql_select

type t = Types.collection_source_inclusion_condition_update_input

(** [product_tag v] is the input object whose one field is [productTag], set to [v].

An update to a condition based on product tags. *)
let product_tag
    (v : Types.collection_source_inclusion_condition_update_product_tag_input) :
    t =
  Input.make [ Input.field "productTag" Input.jsont v ]

(** [product_title v] is the input object whose one field is [productTitle], set to [v].

An update to a condition based on product titles. *)
let product_title
    (v : Types.collection_source_inclusion_condition_update_product_title_input)
    : t =
  Input.make [ Input.field "productTitle" Input.jsont v ]

(** [product_category v] is the input object whose one field is [productCategory], set to [v].

An update to a condition based on product categories. *)
let product_category
    (v :
      Types.collection_source_inclusion_condition_update_product_category_input)
    : t =
  Input.make [ Input.field "productCategory" Input.jsont v ]

(** [product_type v] is the input object whose one field is [productType], set to [v].

An update to a condition based on product types. *)
let product_type
    (v : Types.collection_source_inclusion_condition_update_product_type_input)
    : t =
  Input.make [ Input.field "productType" Input.jsont v ]

(** [product_vendor v] is the input object whose one field is [productVendor], set to [v].

An update to a condition based on product vendors. *)
let product_vendor
    (v :
      Types.collection_source_inclusion_condition_update_product_vendor_input) :
    t =
  Input.make [ Input.field "productVendor" Input.jsont v ]

(** [product_status v] is the input object whose one field is [productStatus], set to [v].

An update to a condition based on product status. *)
let product_status
    (v :
      Types.collection_source_inclusion_condition_update_product_status_input) :
    t =
  Input.make [ Input.field "productStatus" Input.jsont v ]

(** [variant_title v] is the input object whose one field is [variantTitle], set to [v].

An update to a condition based on variant titles. *)
let variant_title
    (v : Types.collection_source_inclusion_condition_update_variant_title_input)
    : t =
  Input.make [ Input.field "variantTitle" Input.jsont v ]

(** [variant_price v] is the input object whose one field is [variantPrice], set to [v].

An update to a condition based on variant prices. *)
let variant_price
    (v : Types.collection_source_inclusion_condition_update_variant_price_input)
    : t =
  Input.make [ Input.field "variantPrice" Input.jsont v ]

(** [variant_compare_at_price v] is the input object whose one field is [variantCompareAtPrice], set to [v].

An update to a condition based on variant compare at prices. *)
let variant_compare_at_price
    (v :
      Types
      .collection_source_inclusion_condition_update_variant_compare_at_price_input)
    : t =
  Input.make [ Input.field "variantCompareAtPrice" Input.jsont v ]

(** [variant_inventory v] is the input object whose one field is [variantInventory], set to [v].

An update to a condition based on variant inventory quantities. *)
let variant_inventory
    (v :
      Types.collection_source_inclusion_condition_update_variant_inventory_input)
    : t =
  Input.make [ Input.field "variantInventory" Input.jsont v ]

(** [variant_weight v] is the input object whose one field is [variantWeight], set to [v].

An update to a condition based on variant weights. *)
let variant_weight
    (v :
      Types.collection_source_inclusion_condition_update_variant_weight_input) :
    t =
  Input.make [ Input.field "variantWeight" Input.jsont v ]

(** [metafield_boolean v] is the input object whose one field is [metafieldBoolean], set to [v].

An update to a condition based on boolean metafield values. *)
let metafield_boolean
    (v :
      Types.collection_source_inclusion_condition_update_metafield_boolean_input)
    : t =
  Input.make [ Input.field "metafieldBoolean" Input.jsont v ]

(** [metafield_int v] is the input object whose one field is [metafieldInt], set to [v].

An update to a condition based on integer metafield values. *)
let metafield_int
    (v : Types.collection_source_inclusion_condition_update_metafield_int_input)
    : t =
  Input.make [ Input.field "metafieldInt" Input.jsont v ]

(** [metafield_decimal v] is the input object whose one field is [metafieldDecimal], set to [v].

An update to a condition based on decimal metafield values. *)
let metafield_decimal
    (v :
      Types.collection_source_inclusion_condition_update_metafield_decimal_input)
    : t =
  Input.make [ Input.field "metafieldDecimal" Input.jsont v ]

(** [metafield_string v] is the input object whose one field is [metafieldString], set to [v].

An update to a condition based on string metafield values. *)
let metafield_string
    (v :
      Types.collection_source_inclusion_condition_update_metafield_string_input)
    : t =
  Input.make [ Input.field "metafieldString" Input.jsont v ]

(** [metafield_string_list v] is the input object whose one field is [metafieldStringList], set to [v].

An update to a condition based on string list metafield values. *)
let metafield_string_list
    (v :
      Types
      .collection_source_inclusion_condition_update_metafield_string_list_input)
    : t =
  Input.make [ Input.field "metafieldStringList" Input.jsont v ]

(** [metafield_metaobject v] is the input object whose one field is [metafieldMetaobject], set to [v].

An update to a condition based on single metaobject reference metafield values. *)
let metafield_metaobject
    (v :
      Types
      .collection_source_inclusion_condition_update_metafield_metaobject_input)
    : t =
  Input.make [ Input.field "metafieldMetaobject" Input.jsont v ]

(** [metafield_metaobject_list v] is the input object whose one field is [metafieldMetaobjectList], set to [v].

An update to a condition based on metaobject list reference metafield values. *)
let metafield_metaobject_list
    (v :
      Types
      .collection_source_inclusion_condition_update_metafield_metaobject_list_input)
    : t =
  Input.make [ Input.field "metafieldMetaobjectList" Input.jsont v ]
