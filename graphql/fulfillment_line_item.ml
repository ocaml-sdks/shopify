(** The object type [FulfillmentLineItem].

A line item from an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]} that's included in a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Fulfillment} [Fulfillment]}. Links the fulfillment to specific items from the original order, tracking how many units were fulfilled.

Note: The discounted total excludes order-level discounts, showing only line-item specific discount amounts. *)

open Graphql_select

type t = Types.fulfillment_line_item

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The associated order's line item. *)
let line_item (sel : ('a, Types.line_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "lineItem" "LineItem" Field.(non_null named) sel

(** Number of line items in the fulfillment. *)
let quantity : (int option, t) Selection.t =
  Field.scalar "quantity" "Int" Field.named Scalar.small_int

(** [lookup sel ids] is [sel] on the objects of type [FulfillmentLineItem] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"FulfillmentLineItem" sel ids
