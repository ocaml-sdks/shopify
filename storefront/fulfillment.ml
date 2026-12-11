(** The object type [Fulfillment].

A shipment of one or more items in an order. Accessed through the {{:https://shopify.dev/docs/api/storefront/current/objects/Order} [Order]} object's {{:https://shopify.dev/docs/api/storefront/current/objects/Order#field-Order.fields.successfulFulfillments} [successfulFulfillments]} field.

Each fulfillment includes the line items that shipped, the tracking company name, and tracking details like numbers and URLs. An order can have multiple fulfillments when items ship separately or from different locations. *)

open Graphql_select

type t = Types.fulfillment

(** List of the fulfillment's line items.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let fulfillment_line_items ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.fulfillment_line_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "fulfillmentLineItems" "FulfillmentLineItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The name of the tracking company. *)
let tracking_company : (string option, t) Selection.t =
  Field.scalar "trackingCompany" "String" Field.named Jsont.string

(** Tracking information associated with the fulfillment, such as the tracking number and tracking URL.

{ul
 {- [first]: Truncate the array result to this size.}} *)
let tracking_info ?first
    (sel : ('a, Types.fulfillment_tracking_info) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "trackingInfo" "FulfillmentTrackingInfo"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "first" "Int" Scalar.small_int first ]
    sel
