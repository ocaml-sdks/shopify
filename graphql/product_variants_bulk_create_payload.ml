(** The object type [ProductVariantsBulkCreatePayload].

Return type for [productVariantsBulkCreate] mutation. *)

open Graphql_select

type t = Types.product_variants_bulk_create_payload

(** The updated product object. *)
let product (sel : ('a, Types.product) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "product" "Product" Field.named sel

(** The newly created variants. *)
let product_variants (sel : ('a, Types.product_variant) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "productVariants" "ProductVariant" Field.(list (non_null named)) sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors
    (sel : ('a, Types.product_variants_bulk_create_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "ProductVariantsBulkCreateUserError"
    Field.(non_null (list (non_null named)))
    sel
