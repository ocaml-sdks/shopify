(** The object type [InventoryAdjustmentGroup].

Records a batch of inventory changes made together in a single operation. Tracks which {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/App} [App]} or {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/StaffMember} [StaffMember]} initiated the changes, when they occurred, and why they were made.

Provides an audit trail through its reason and reference document URI. The reference document URI links to the source that triggered the adjustment, such as an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryTransfer} [InventoryTransfer]}, or external system event. Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryAdjustmentGroup#field-InventoryAdjustmentGroup.fields.changes} [changes]} field to retrieve the specific quantity adjustments for each inventory state at affected {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} locations}. *)

open Graphql_select

type t = Types.inventory_adjustment_group

(** The set of inventory quantity changes that occurred in the inventory event.

{ul
 {- [inventory_item_ids]: The IDs of the inventory items to filter changes by.}
 {- [location_ids]: The IDs of the locations to filter changes by.}
 {- [quantity_names]: The {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps#inventory-states} names} of the requested inventory quantities.}} *)
let changes ?inventory_item_ids ?location_ids ?quantity_names
    (sel : ('a, Types.inventory_change) Selection.t) : ('a list, t) Selection.t
    =
  Field.obj "changes" "InventoryChange"
    Field.(non_null (list (non_null named)))
    ~args:
      [
        Field.opt "inventoryItemIds" "[ID!]" (Jsont.list Id.jsont)
          inventory_item_ids;
        Field.opt "locationIds" "[ID!]" (Jsont.list Id.jsont) location_ids;
        Field.opt "quantityNames" "[String!]" (Jsont.list Jsont.string)
          quantity_names;
      ]
    sel

(** The date and time the inventory adjustment group was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The reason for the group of adjustments. *)
let reason : (string, t) Selection.t =
  Field.scalar "reason" "String" Field.(non_null named) Jsont.string

(** A freeform URI that represents why the inventory change happened. This can be the entity adjusting inventory quantities or the Shopify resource that's associated with the inventory adjustment. For example, a unit in a draft order might have been previously committed, and a merchant later creates an order from the draft order. In this case, the [referenceDocumentUri] for the inventory adjustment is a URI referencing the order ID. *)
let reference_document_uri : (string option, t) Selection.t =
  Field.scalar "referenceDocumentUri" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [InventoryAdjustmentGroup] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"InventoryAdjustmentGroup" sel ids
