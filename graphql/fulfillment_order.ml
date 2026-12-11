(** The object type [FulfillmentOrder].

The FulfillmentOrder object represents either an item or a group of items in an {{:https://shopify.dev/api/admin-graphql/latest/objects/Order} Order} that are expected to be fulfilled from the same location. There can be more than one fulfillment order for an {{:https://shopify.dev/api/admin-graphql/latest/objects/Order} order} at a given location.

\{\{ '/api/reference/fulfillment_order_relationships.png' | image \}\}

Fulfillment orders represent the work which is intended to be done in relation to an order. When fulfillment has started for one or more line items, a {{:https://shopify.dev/api/admin-graphql/latest/objects/Fulfillment} Fulfillment} is created by a merchant or third party to represent the ongoing or completed work of fulfillment.

{{:#the-lifecycle-of-a-fulfillment-order-at-a-location-which-is-managed-by-a-fulfillment-service} See below for more details on creating fulfillments}.

Note: Shopify creates fulfillment orders automatically when an order is created. It is not possible to manually create fulfillment orders.

{{:#the-lifecycle-of-a-fulfillment-order} See below for more details on the lifecycle of a fulfillment order}.

{b Retrieving fulfillment orders}

{b Fulfillment orders from an order}

All fulfillment orders related to a given order can be retrieved with the {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#connection-order-fulfillmentorders} Order.fulfillmentOrders} connection.

{{:#api-access-scopes} API access scopes} govern which fulfillments orders are returned to clients. An API client will only receive a subset of the fulfillment orders which belong to an order if they don't have the necessary access scopes to view all of the fulfillment orders.

{b Fulfillment orders assigned to the app for fulfillment}

Fulfillment service apps can retrieve the fulfillment orders which have been assigned to their locations with the {{:https://shopify.dev/api/admin-graphql/2024-07/objects/queryroot#connection-assignedfulfillmentorders} assignedFulfillmentOrders} connection. Use the [assignmentStatus] argument to control whether all assigned fulfillment orders should be returned or only those where a merchant has sent a {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentOrderMerchantRequest} fulfillment request} and it has yet to be responded to.

The API client must be granted the [read_assigned_fulfillment_orders] access scope to access the assigned fulfillment orders.

{b All fulfillment orders}

Apps can retrieve all fulfillment orders with the {{:https://shopify.dev/api/admin-graphql/latest/queries/fulfillmentOrders} fulfillmentOrders} query. This query returns all assigned, merchant-managed, and third-party fulfillment orders on the shop, which are accessible to the app according to the {{:#api-access-scopes} fulfillment order access scopes} it was granted with.

{b The lifecycle of a fulfillment order}

{b Fulfillment Order Creation}

After an order is created, a background worker performs the order routing process which determines which locations will be responsible for fulfilling the purchased items. Once the order routing process is complete, one or more fulfillment orders will be created and assigned to these locations. It is not possible to manually create fulfillment orders.

Once a fulfillment order has been created, it will have one of two different lifecycles depending on the type of location which the fulfillment order is assigned to.

{b The lifecycle of a fulfillment order at a merchant managed location}

Fulfillment orders are completed by creating {{:https://shopify.dev/api/admin-graphql/latest/objects/Fulfillment} fulfillments}. Fulfillments represents the work done.

For digital products a merchant or an order management app would create a fulfilment once the digital asset has been provisioned. For example, in the case of a digital gift card, a merchant would to do this once the gift card has been activated - before the email has been shipped.

On the other hand, for a traditional shipped order, a merchant or an order management app would create a fulfillment after picking and packing the items relating to a fulfillment order, but before the courier has collected the goods.

{{:https://shopify.dev/apps/fulfillment/order-management-apps/manage-fulfillments} Learn about managing fulfillment orders as an order management app}.

{b The lifecycle of a fulfillment order at a location which is managed by a fulfillment service}

For fulfillment orders which are assigned to a location that is managed by a fulfillment service, a merchant or an Order Management App can {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderSubmitFulfillmentRequest} send a fulfillment request} to the fulfillment service which operates the location to request that they fulfill the associated items. A fulfillment service has the option to {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderAcceptFulfillmentRequest} accept} or {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderRejectFulfillmentRequest} reject} this fulfillment request.

Once the fulfillment service has accepted the request, the request can no longer be cancelled by the merchant or order management app and instead a {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderSubmitCancellationRequest} cancellation request must be submitted} to the fulfillment service.

Once a fulfillment service accepts a fulfillment request, then after they are ready to pack items and send them for delivery, they create fulfillments with the {{:https://shopify.dev/api/admin-graphql/unstable/mutations/fulfillmentCreate} fulfillmentCreate} mutation. They can provide tracking information right away or create fulfillments without it and then update the tracking information for fulfillments with the {{:https://shopify.dev/api/admin-graphql/unstable/mutations/fulfillmentTrackingInfoUpdate} fulfillmentTrackingInfoUpdate} mutation.

{{:https://shopify.dev/apps/fulfillment/fulfillment-service-apps/manage-fulfillments} Learn about managing fulfillment orders as a fulfillment service}.

{b API access scopes}

Fulfillment orders are governed by the following API access scopes:

{ul
{- The [read_merchant_managed_fulfillment_orders] and [write_merchant_managed_fulfillment_orders] access scopes grant access to fulfillment orders assigned to merchant-managed locations.}
{- The [read_assigned_fulfillment_orders] and [write_assigned_fulfillment_orders] access scopes are intended for fulfillment services. These scopes grant access to fulfillment orders assigned to locations that are being managed by fulfillment services.}
{- The [read_third_party_fulfillment_orders] and [write_third_party_fulfillment_orders] access scopes grant access to fulfillment orders assigned to locations managed by other fulfillment services.}}

{b Fulfillment service app access scopes}

Usually, {b fulfillment services} have the [write_assigned_fulfillment_orders] access scope and don't have the [*_third_party_fulfillment_orders] or [*_merchant_managed_fulfillment_orders] access scopes. The app will only have access to the fulfillment orders assigned to their location (or multiple locations if the app registers multiple fulfillment services on the shop). The app will not have access to fulfillment orders assigned to merchant-managed locations or locations owned by other fulfillment service apps.

{b Order management app access scopes}

{b Order management apps} will usually request [write_merchant_managed_fulfillment_orders] and [write_third_party_fulfillment_orders] access scopes. This will allow them to manage all fulfillment orders on behalf of a merchant.

If an app combines the functions of an order management app and a fulfillment service, then the app should request all access scopes to manage all assigned and all unassigned fulfillment orders.

{b Notifications about fulfillment orders}

Fulfillment services are required to {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentService} register} a self-hosted callback URL which has a number of uses. One of these uses is that this callback URL will be notified whenever a merchant submits a fulfillment or cancellation request.

Both merchants and apps can {{:https://shopify.dev/apps/fulfillment/fulfillment-service-apps/manage-fulfillments#webhooks} subscribe} to the {{:https://shopify.dev/api/admin-graphql/latest/enums/WebhookSubscriptionTopic#value-fulfillmentorderscancellationrequestaccepted} fulfillment order webhooks} to be notified whenever fulfillment order related domain events occur.

{{:https://shopify.dev/apps/fulfillment} Learn about fulfillment workflows}. *)

open Graphql_select

type t = Types.fulfillment_order

(** The fulfillment order's assigned location. This is the location where the fulfillment is expected to happen.

The fulfillment order's assigned location might change in the following cases:

{ul
{- The fulfillment order has been entirely moved to a new location. For example, the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderMove} fulfillmentOrderMove} mutation has been called, and you see the original fulfillment order in the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderMove#field-fulfillmentordermovepayload-movedfulfillmentorder} movedFulfillmentOrder} field within the mutation's response.}
{- Work on the fulfillment order hasn't yet begun, which means that the fulfillment order has the {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-open} OPEN}, {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-scheduled} SCHEDULED}, or {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-onhold} ON_HOLD} status, and the shop's location properties might be undergoing edits (for example, in the Shopify admin).}} *)
let assigned_location
    (sel : ('a, Types.fulfillment_order_assigned_location) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "assignedLocation" "FulfillmentOrderAssignedLocation"
    Field.(non_null named)
    sel

(** Date and time when the fulfillment order was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The destination where the items should be sent. *)
let destination (sel : ('a, Types.fulfillment_order_destination) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "destination" "FulfillmentOrderDestination" Field.named sel

(** The date and time at which the fulfillment order will be fulfillable. When this date and time is reached, the scheduled fulfillment order is automatically transitioned to open. For example, the [fulfill_at] date for a subscription order might be the 1st of each month, a pre-order [fulfill_at] date would be [nil], and a standard order [fulfill_at] date would be the order creation date. *)
let fulfill_at : (Ptime.t option, t) Selection.t =
  Field.scalar "fulfillAt" "DateTime" Field.named Scalar.date_time

(** The latest date and time by which all items in the fulfillment order need to be fulfilled. *)
let fulfill_by : (Ptime.t option, t) Selection.t =
  Field.scalar "fulfillBy" "DateTime" Field.named Scalar.date_time

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of the fulfillment order's line items.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let line_items ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.fulfillment_order_line_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "lineItems" "FulfillmentOrderLineItemConnection"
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

(** The order that's associated with the fulfillment order. *)
let order (sel : ('a, Types.order) Selection.t) : ('a, t) Selection.t =
  Field.obj "order" "Order" Field.(non_null named) sel

(** ID of the order that's associated with the fulfillment order. *)
let order_id : (Types.any Id.t, t) Selection.t =
  Field.scalar "orderId" "ID" Field.(non_null named) Id.jsont

(** The unique identifier for the order that appears on the order page in the Shopify admin and the <b>Order status</b> page. For example, "#1001", "EN1001", or "1001-A". This value isn't unique across multiple stores. *)
let order_name : (string, t) Selection.t =
  Field.scalar "orderName" "String" Field.(non_null named) Jsont.string

(** The request status of the fulfillment order. *)
let request_status : (Types.fulfillment_order_request_status, t) Selection.t =
  Field.scalar "requestStatus" "FulfillmentOrderRequestStatus"
    Field.(non_null named)
    Fulfillment_order_request_status.jsont

(** The status of the fulfillment order. *)
let status : (Types.fulfillment_order_status, t) Selection.t =
  Field.scalar "status" "FulfillmentOrderStatus"
    Field.(non_null named)
    Fulfillment_order_status.jsont

(** The actions that can be performed on this fulfillment order. *)
let supported_actions
    (sel : ('a, Types.fulfillment_order_supported_action) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "supportedActions" "FulfillmentOrderSupportedAction"
    Field.(non_null (list (non_null named)))
    sel

(** The date and time when the fulfillment order was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [line_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let line_items_paged ?first ?after ?reverse
    (sel : ('a, Types.fulfillment_order_line_item) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"FulfillmentOrder"
    (fun after -> line_items ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [FulfillmentOrder] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"FulfillmentOrder" sel ids
