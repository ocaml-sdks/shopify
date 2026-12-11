(** The input object [CollectionSourceExclusionConditionUpdateInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

The input fields for updating a condition that determines which products are excluded from a collection. Exactly one condition type must be provided. *)

open Graphql_select

type t = Types.collection_source_exclusion_condition_update_input

(** [product_tag v] is the input object whose one field is [productTag], set to [v].

An update to an exclusion condition based on product tags. *)
let product_tag
    (v : Types.collection_source_exclusion_condition_update_product_tag_input) :
    t =
  Input.make [ Input.field "productTag" Input.jsont v ]

(** [product_type v] is the input object whose one field is [productType], set to [v].

An update to an exclusion condition based on product types. *)
let product_type
    (v : Types.collection_source_exclusion_condition_update_product_type_input)
    : t =
  Input.make [ Input.field "productType" Input.jsont v ]

(** [product_vendor v] is the input object whose one field is [productVendor], set to [v].

An update to an exclusion condition based on product vendors. *)
let product_vendor
    (v :
      Types.collection_source_exclusion_condition_update_product_vendor_input) :
    t =
  Input.make [ Input.field "productVendor" Input.jsont v ]

(** [product_category v] is the input object whose one field is [productCategory], set to [v].

An update to an exclusion condition based on product categories. *)
let product_category
    (v :
      Types.collection_source_exclusion_condition_update_product_category_input)
    : t =
  Input.make [ Input.field "productCategory" Input.jsont v ]

(** [collection v] is the input object whose one field is [collection], set to [v].

An update to an exclusion condition based on collections. *)
let collection
    (v : Types.collection_source_exclusion_condition_update_collection_input) :
    t =
  Input.make [ Input.field "collection" Input.jsont v ]
