(** The object type [ProductVariantsBulkDeletePayload].

Return type for [productVariantsBulkDelete] mutation. *)

open Graphql_select

type t = Types.product_variants_bulk_delete_payload

(** The updated product object. *)
let product (sel : ('a, Types.product) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "product" "Product" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors
    (sel : ('a, Types.product_variants_bulk_delete_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "ProductVariantsBulkDeleteUserError"
    Field.(non_null (list (non_null named)))
    sel
