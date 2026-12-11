(** The object type [InventoryLevel].

The quantities of an inventory item at a specific location. Each inventory level connects one {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem} [InventoryItem]} to one {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} [Location]}, tracking multiple quantity states like available, on-hand, incoming, and committed.

The {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryLevel#field-InventoryLevel.fields.quantities} [quantities]} field provides access to different inventory states. Learn {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states#inventory-object-relationships} more about inventory states and relationships}. *)

open Graphql_select

type t = Types.inventory_level

(** The date and time when the inventory level was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether the inventory level is active. *)
let is_active : (bool, t) Selection.t =
  Field.scalar "isActive" "Boolean" Field.(non_null named) Jsont.bool

(** Inventory item associated with the inventory level. *)
let item (sel : ('a, Types.inventory_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "item" "InventoryItem" Field.(non_null named) sel

(** The location associated with the inventory level. *)
let location (sel : ('a, Types.location) Selection.t) : ('a, t) Selection.t =
  Field.obj "location" "Location" Field.(non_null named) sel

(** The quantity of an inventory item at a specific location, for a quantity {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps#inventory-states} name}.

{ul
 {- [names]: The {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps#inventory-states} names} of the requested inventory quantities.}} *)
let quantities ~names (sel : ('a, Types.inventory_quantity) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "quantities" "InventoryQuantity"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.arg "names" "[String!]!" (Jsont.list Jsont.string) names ]
    sel

(** The date and time when the inventory level was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [InventoryLevel] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"InventoryLevel" sel ids
