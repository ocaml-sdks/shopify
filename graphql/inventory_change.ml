(** The object type [InventoryChange].

A change in an inventory quantity of an inventory item at a location. Each change tracks how inventory moves between different states like available, committed, reserved, or damaged.

The change captures the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryChange#field-InventoryChange.fields.delta} amount changed}, the resulting {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryChange#field-InventoryChange.fields.quantityAfterChange} quantity}, and links to the associated {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem} [InventoryItem]} and {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} [Location]}.

The {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryChange#field-InventoryChange.fields.name} [name]} field indicates which inventory state changed, such as [available], [reserved], or [damaged]. The {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryChange#field-InventoryChange.fields.ledgerDocumentUri} [ledgerDocumentUri]} field provides an audit trail by referencing the source document or system that triggered the change. *)

open Graphql_select

type t = Types.inventory_change

(** The amount by which the inventory quantity was changed. *)
let delta : (int, t) Selection.t =
  Field.scalar "delta" "Int" Field.(non_null named) Scalar.small_int

(** The inventory item associated with this inventory change. *)
let item (sel : ('a, Types.inventory_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "item" "InventoryItem" Field.named sel

(** A URI that represents what the inventory quantity change was applied to. *)
let ledger_document_uri : (string option, t) Selection.t =
  Field.scalar "ledgerDocumentUri" "String" Field.named Jsont.string

(** The location associated with this inventory change. *)
let location (sel : ('a, Types.location) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "location" "Location" Field.named sel

(** The {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps#inventory-states} name} of the inventory quantity that was changed. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The quantity of named inventory after the change. *)
let quantity_after_change : (int option, t) Selection.t =
  Field.scalar "quantityAfterChange" "Int" Field.named Scalar.small_int
