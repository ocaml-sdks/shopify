(** The object type [ProductDeleteOperation].

An entity that represents details of an asynchronous {{:https://shopify.dev/api/admin-graphql/current/mutations/productDelete} ProductDelete} mutation.

By querying this entity with the {{:https://shopify.dev/api/admin-graphql/current/queries/productOperation} productOperation} query using the ID that was returned when the product was deleted, this can be used to check the status of an operation.

The [status] field indicates whether the operation is [CREATED], [ACTIVE], or [COMPLETE].

The [deletedProductId] field provides the ID of the deleted product.

The [userErrors] field provides mutation errors that occurred during the operation. *)

open Graphql_select

type t = Types.product_delete_operation

(** The ID of the deleted product. *)
let deleted_product_id : (Types.any Id.t option, t) Selection.t =
  Field.scalar "deletedProductId" "ID" Field.named Id.jsont

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The product on which the operation is being performed. *)
let product (sel : ('a, Types.product) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "product" "Product" Field.named sel

(** The status of this operation. *)
let status : (Types.product_operation_status, t) Selection.t =
  Field.scalar "status" "ProductOperationStatus"
    Field.(non_null named)
    Product_operation_status.jsont

(** Returns mutation errors occurred during background mutation processing. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

(** [lookup sel ids] is [sel] on the objects of type [ProductDeleteOperation] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProductDeleteOperation" sel ids
