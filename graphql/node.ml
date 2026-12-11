(** The interface [Node].

An object with an ID field to support global identification, in accordance with the {{:https://relay.dev/graphql/objectidentification.htm#sec-Node-Interface} Relay specification}. This interface is used by the {{:https://shopify.dev/api/admin-graphql/unstable/queries/node} node} and {{:https://shopify.dev/api/admin-graphql/unstable/queries/nodes} nodes} queries. *)

open Graphql_select

type t = Types.node

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** [on_bulk_operation sel] is [sel] on the objects of type [BulkOperation], and [None] on the others. *)
let on_bulk_operation (sel : ('a, Types.bulk_operation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BulkOperation" [ "BulkOperation" ] sel

(** [on_collection sel] is [sel] on the objects of type [Collection], and [None] on the others. *)
let on_collection (sel : ('a, Types.collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Collection" [ "Collection" ] sel

(** [on_customer sel] is [sel] on the objects of type [Customer], and [None] on the others. *)
let on_customer (sel : ('a, Types.customer) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Customer" [ "Customer" ] sel

(** [on_domain sel] is [sel] on the objects of type [Domain], and [None] on the others. *)
let on_domain (sel : ('a, Types.domain) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Domain" [ "Domain" ] sel

(** [on_fulfillment sel] is [sel] on the objects of type [Fulfillment], and [None] on the others. *)
let on_fulfillment (sel : ('a, Types.fulfillment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Fulfillment" [ "Fulfillment" ] sel

(** [on_fulfillment_line_item sel] is [sel] on the objects of type [FulfillmentLineItem], and [None] on the others. *)
let on_fulfillment_line_item
    (sel : ('a, Types.fulfillment_line_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "FulfillmentLineItem" [ "FulfillmentLineItem" ] sel

(** [on_fulfillment_order sel] is [sel] on the objects of type [FulfillmentOrder], and [None] on the others. *)
let on_fulfillment_order (sel : ('a, Types.fulfillment_order) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "FulfillmentOrder" [ "FulfillmentOrder" ] sel

(** [on_fulfillment_order_destination sel] is [sel] on the objects of type [FulfillmentOrderDestination], and [None] on the others. *)
let on_fulfillment_order_destination
    (sel : ('a, Types.fulfillment_order_destination) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "FulfillmentOrderDestination" [ "FulfillmentOrderDestination" ] sel

(** [on_fulfillment_order_line_item sel] is [sel] on the objects of type [FulfillmentOrderLineItem], and [None] on the others. *)
let on_fulfillment_order_line_item
    (sel : ('a, Types.fulfillment_order_line_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "FulfillmentOrderLineItem" [ "FulfillmentOrderLineItem" ] sel

(** [on_inventory_adjustment_group sel] is [sel] on the objects of type [InventoryAdjustmentGroup], and [None] on the others. *)
let on_inventory_adjustment_group
    (sel : ('a, Types.inventory_adjustment_group) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "InventoryAdjustmentGroup" [ "InventoryAdjustmentGroup" ] sel

(** [on_inventory_item sel] is [sel] on the objects of type [InventoryItem], and [None] on the others. *)
let on_inventory_item (sel : ('a, Types.inventory_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "InventoryItem" [ "InventoryItem" ] sel

(** [on_inventory_level sel] is [sel] on the objects of type [InventoryLevel], and [None] on the others. *)
let on_inventory_level (sel : ('a, Types.inventory_level) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "InventoryLevel" [ "InventoryLevel" ] sel

(** [on_inventory_quantity sel] is [sel] on the objects of type [InventoryQuantity], and [None] on the others. *)
let on_inventory_quantity (sel : ('a, Types.inventory_quantity) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "InventoryQuantity" [ "InventoryQuantity" ] sel

(** [on_line_item sel] is [sel] on the objects of type [LineItem], and [None] on the others. *)
let on_line_item (sel : ('a, Types.line_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "LineItem" [ "LineItem" ] sel

(** [on_location sel] is [sel] on the objects of type [Location], and [None] on the others. *)
let on_location (sel : ('a, Types.location) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Location" [ "Location" ] sel

(** [on_mailing_address sel] is [sel] on the objects of type [MailingAddress], and [None] on the others. *)
let on_mailing_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MailingAddress" [ "MailingAddress" ] sel

(** [on_metafield sel] is [sel] on the objects of type [Metafield], and [None] on the others. *)
let on_metafield (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Metafield" [ "Metafield" ] sel

(** [on_metafield_definition sel] is [sel] on the objects of type [MetafieldDefinition], and [None] on the others. *)
let on_metafield_definition (sel : ('a, Types.metafield_definition) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "MetafieldDefinition" [ "MetafieldDefinition" ] sel

(** [on_order sel] is [sel] on the objects of type [Order], and [None] on the others. *)
let on_order (sel : ('a, Types.order) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Order" [ "Order" ] sel

(** [on_order_cancel_job_result sel] is [sel] on the objects of type [OrderCancelJobResult], and [None] on the others. *)
let on_order_cancel_job_result
    (sel : ('a, Types.order_cancel_job_result) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrderCancelJobResult" [ "OrderCancelJobResult" ] sel

(** [on_product sel] is [sel] on the objects of type [Product], and [None] on the others. *)
let on_product (sel : ('a, Types.product) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Product" [ "Product" ] sel

(** [on_product_delete_operation sel] is [sel] on the objects of type [ProductDeleteOperation], and [None] on the others. *)
let on_product_delete_operation
    (sel : ('a, Types.product_delete_operation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProductDeleteOperation" [ "ProductDeleteOperation" ] sel

(** [on_product_option sel] is [sel] on the objects of type [ProductOption], and [None] on the others. *)
let on_product_option (sel : ('a, Types.product_option) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProductOption" [ "ProductOption" ] sel

(** [on_product_option_value sel] is [sel] on the objects of type [ProductOptionValue], and [None] on the others. *)
let on_product_option_value (sel : ('a, Types.product_option_value) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "ProductOptionValue" [ "ProductOptionValue" ] sel

(** [on_product_variant sel] is [sel] on the objects of type [ProductVariant], and [None] on the others. *)
let on_product_variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProductVariant" [ "ProductVariant" ] sel

(** [on_shop sel] is [sel] on the objects of type [Shop], and [None] on the others. *)
let on_shop (sel : ('a, Types.shop) Selection.t) : ('a option, t) Selection.t =
  Field.on "Shop" [ "Shop" ] sel

(** [on_webhook_subscription sel] is [sel] on the objects of type [WebhookSubscription], and [None] on the others. *)
let on_webhook_subscription (sel : ('a, Types.webhook_subscription) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "WebhookSubscription" [ "WebhookSubscription" ] sel

(** [on_media sel] is [sel] on the objects that implement [Media], and [None] on the others. *)
let on_media (sel : ('a, Types.media) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Media" [ "ExternalVideo"; "MediaImage"; "Model3d"; "Video" ] sel
