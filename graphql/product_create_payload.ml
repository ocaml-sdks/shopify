(** The object type [ProductCreatePayload].

Return type for [productCreate] mutation. *)

open Graphql_select

type t = Types.product_create_payload

(** The product object. *)
let product (sel : ('a, Types.product) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "product" "Product" Field.named sel

(** The shop associated with the product. *)
let shop (sel : ('a, Types.shop) Selection.t) : ('a, t) Selection.t =
  Field.obj "shop" "Shop" Field.(non_null named) sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
