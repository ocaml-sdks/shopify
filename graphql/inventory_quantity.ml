(** The object type [InventoryQuantity].

The [InventoryQuantity] object lets you manage and track inventory quantities for specific {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps#inventory-states} states}. Inventory quantities represent different states of items such as available for purchase, committed to orders, draft orders, transfers, or shipments, reserved by the merchant, incoming from suppliers, or set aside for quality control or safety stock.

You can use {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/inventorylevel} inventory levels} to manage where inventory items are stocked. You can also {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/inventoryAdjustQuantities} make inventory adjustments} to apply changes to inventory quantities.

Inventory quantities can be managed by a merchant or by {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/fulfillmentservice} fulfillment services} that handle inventory tracking. Learn more about working with {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps} Shopify's inventory management system}. *)

open Graphql_select

type t = Types.inventory_quantity

(** The inventory state {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps#inventory-states} name} that identifies the inventory quantity. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The quantity of an inventory item at a specific location, for a quantity {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps#inventory-states} name}. *)
let quantity : (int, t) Selection.t =
  Field.scalar "quantity" "Int" Field.(non_null named) Scalar.small_int

(** When the inventory quantity was last updated. *)
let updated_at : (Ptime.t option, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.named Scalar.date_time
