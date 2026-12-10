(** The object type [ProductVariantsBulkDeleteUserError].

Error codes for failed bulk variant delete mutations. *)

open Graphql_select

type t = Types.product_variants_bulk_delete_user_error

(** The error code. *)
let code :
    (Types.product_variants_bulk_delete_user_error_code option, t) Selection.t =
  Field.scalar "code" "ProductVariantsBulkDeleteUserErrorCode" Field.named
    Product_variants_bulk_delete_user_error_code.jsont

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string
