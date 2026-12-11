(** The object type [Fulfillment].

A shipment of one or more items from an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]}. Tracks which {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/LineItem} [LineItem]} objects ship, their quantities, and the shipment's tracking information.

Includes tracking details such as the carrier, tracking numbers, and URLs. The fulfillment connects to both the original order and any associated {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentOrder} [FulfillmentOrder]} objects. {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentEvent} [FulfillmentEvent]} objects record milestones throughout the shipment lifecycle, from creation through delivery.

Multiple fulfillments can exist for a single order when items either ship separately or from different locations. *)

open Graphql_select

type t = Types.fulfillment

(** The date and time when the fulfillment was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The date that this fulfillment was delivered. *)
let delivered_at : (Ptime.t option, t) Selection.t =
  Field.scalar "deliveredAt" "DateTime" Field.named Scalar.date_time

(** Human readable display status for this fulfillment. *)
let display_status : (Types.fulfillment_display_status option, t) Selection.t =
  Field.scalar "displayStatus" "FulfillmentDisplayStatus" Field.named
    Fulfillment_display_status.jsont

(** The estimated date that this fulfillment will arrive. *)
let estimated_delivery_at : (Ptime.t option, t) Selection.t =
  Field.scalar "estimatedDeliveryAt" "DateTime" Field.named Scalar.date_time

(** List of the fulfillment's line items.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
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

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The date and time when the fulfillment went into transit. *)
let in_transit_at : (Ptime.t option, t) Selection.t =
  Field.scalar "inTransitAt" "DateTime" Field.named Scalar.date_time

(** The location that the fulfillment was processed at. *)
let location (sel : ('a, Types.location) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "location" "Location" Field.named sel

(** Human readable reference identifier for this fulfillment. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The order for which the fulfillment was created. *)
let order (sel : ('a, Types.order) Selection.t) : ('a, t) Selection.t =
  Field.obj "order" "Order" Field.(non_null named) sel

(** The status of the fulfillment. *)
let status : (Types.fulfillment_status, t) Selection.t =
  Field.scalar "status" "FulfillmentStatus"
    Field.(non_null named)
    Fulfillment_status.jsont

(** Sum of all line item quantities for the fulfillment. *)
let total_quantity : (int, t) Selection.t =
  Field.scalar "totalQuantity" "Int" Field.(non_null named) Scalar.small_int

(** Tracking information associated with the fulfillment, such as the tracking company, tracking number, and tracking URL.

{ul
 {- [first]: Truncate the array result to this size.}} *)
let tracking_info ?first
    (sel : ('a, Types.fulfillment_tracking_info) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "trackingInfo" "FulfillmentTrackingInfo"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "first" "Int" Scalar.small_int first ]
    sel

(** The date and time when the fulfillment was last modified. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [fulfillment_line_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let fulfillment_line_items_paged ?first ?after ?reverse
    (sel : ('a, Types.fulfillment_line_item) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Fulfillment"
    (fun after ->
      fulfillment_line_items ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Fulfillment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Fulfillment" sel ids
