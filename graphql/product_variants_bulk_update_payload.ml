(** The object type [ProductVariantsBulkUpdatePayload].

Return type for [productVariantsBulkUpdate] mutation. *)

open Graphql_select

type t = Types.product_variants_bulk_update_payload

(** The updated product object. *)
let product (sel : ('a, Types.product) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "product" "Product" Field.named sel

(** The updated variants. *)
let product_variants (sel : ('a, Types.product_variant) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "productVariants" "ProductVariant" Field.(list (non_null named)) sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors
    (sel : ('a, Types.product_variants_bulk_update_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "ProductVariantsBulkUpdateUserError"
    Field.(non_null (list (non_null named)))
    sel
