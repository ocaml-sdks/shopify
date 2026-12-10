(** The object type [ProductDeletePayload].

Return type for [productDelete] mutation. *)

open Graphql_select

type t = Types.product_delete_payload

(** The ID of the deleted product. *)
let deleted_product_id : (Types.any Id.t option, t) Selection.t =
  Field.scalar "deletedProductId" "ID" Field.named Id.jsont

(** The product delete operation, returned when run in asynchronous mode. *)
let product_delete_operation
    (sel : ('a, Types.product_delete_operation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "productDeleteOperation" "ProductDeleteOperation" Field.named sel

(** The shop associated with the product. *)
let shop (sel : ('a, Types.shop) Selection.t) : ('a, t) Selection.t =
  Field.obj "shop" "Shop" Field.(non_null named) sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
