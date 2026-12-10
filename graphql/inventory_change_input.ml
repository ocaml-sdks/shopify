(** The input object [InventoryChangeInput].

The input fields for the change to be made to an inventory item at a location. *)

open Graphql_select

type t = Types.inventory_change_input

(** [make ()] is the input object with the fields given.

{ul
 {- [delta]: The amount by which the inventory quantity will be changed.}
 {- [change_from_quantity]: The quantity currently expected at this location, before the delta is applied.

This field enables a compare-and-swap (CAS) safety check. If the location’s current quantity doesn't match the value you provide, then the mutation fails with a [CHANGE_FROM_QUANTITY_STALE] error. This prevents unintended overwrites when the request is based on stale inventory data.

To skip the CAS check, pass [null]. Use this only when your system is the source of truth for this inventory and you don’t need to protect against concurrent updates. This field is mandatory: you must explicitly pass in a value, even if that value is [null], or the mutation returns an error.

For more information, refer to the {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states#compare-and-swap} compare and swap documentation}.}
 {- [inventory_item_id]: Specifies the inventory item to which the change will be applied.}
 {- [location_id]: Specifies the location at which the change will be applied.}
 {- [ledger_document_uri]: A non-Shopify URI that identifies what specific inventory transaction or ledger entry was changed. Represents the exact inventory movement being referenced, distinct from the business reason for the change.

Preferred format - Global ID (GID): gid://\[your-app-name\]/\[transaction-type\]/\[id\]

Examples:

{ul
{- gid://warehouse-app/InventoryTransaction/TXN-2024-001 (specific transaction)}
{- gid://3pl-system/StockMovement/SM-2024-0125 (stock movement record)}
{- gid://pos-app/InventoryUpdate/UPD-98765 (POS inventory update)}
{- gid://erp-connector/LedgerEntry/LE-2024-11-21-001 (ledger entry)}}

Requirements: Valid non-Shopify URI with scheme and content. Required for all quantity names except [available]. Cannot use gid://shopify/* format.}} *)
let make ~delta ?change_from_quantity ~inventory_item_id ~location_id
    ?ledger_document_uri () : t =
  Input.make
    [
      Input.field "delta" Scalar.small_int delta;
      Input.opt "changeFromQuantity" Scalar.small_int change_from_quantity;
      Input.field "inventoryItemId" Id.jsont inventory_item_id;
      Input.field "locationId" Id.jsont location_id;
      Input.opt "ledgerDocumentUri" Jsont.string ledger_document_uri;
    ]

(** [clear_change_from_quantity t] is [t] with [changeFromQuantity] set to [null]. *)
let clear_change_from_quantity (t : t) : t = Input.clear "changeFromQuantity" t

(** [clear_ledger_document_uri t] is [t] with [ledgerDocumentUri] set to [null]. *)
let clear_ledger_document_uri (t : t) : t = Input.clear "ledgerDocumentUri" t
