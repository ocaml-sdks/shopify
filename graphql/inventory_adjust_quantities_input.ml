(** The input object [InventoryAdjustQuantitiesInput].

The input fields required to adjust inventory quantities. *)

open Graphql_select

type t = Types.inventory_adjust_quantities_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~reason ~name ~changes () |> clear_reference_document_uri]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [reason]: The reason for the quantity changes. The value must be one of the {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps/quantities-states#set-inventory-quantities-on-hand} possible reasons}.}
 {- [name]: The quantity {{:https://shopify.dev/docs/apps/fulfillment/inventory-management-apps#inventory-states} name} to be adjusted.}
 {- [reference_document_uri]: A URI that represents why the inventory change happened, identifying the source system and document that caused this adjustment. Enables complete audit trails and brand visibility in Shopify admin inventory history.

Preferred format - Global ID (GID): gid://\[your-app-name\]/\[entity-type\]/\[id\]

Examples:

{ul
{- gid://warehouse-app/PurchaseOrder/PO-2024-001 (stock received)}
{- gid://3pl-system/CycleCount/CC-2024-0125 (cycle count adjustment)}
{- gid://pos-app/Transaction/TXN-98765 (in-store sale)}
{- gid://erp-connector/SyncJob/SYNC-2024-11-21-001 (ERP sync)}
{- gid://shopify/Order/1234567890 (Shopify order reference)}}

Benefits: Your app name appears directly in merchant inventory history, reducing support tickets and providing clear audit trails for compliance.

Alternative formats (also supported): https://myapp.com/documents/12345, custom-scheme://identifier

Requirements: Valid URI with scheme and content. For GID format, all components (app, entity, id) must be present.}
 {- [changes]: The quantity changes of items at locations to be made.}} *)
let make ~reason ~name ?reference_document_uri
    ~(changes : Types.inventory_change_input list) () : t =
  Input.make
    [
      Input.field "reason" Jsont.string reason;
      Input.field "name" Jsont.string name;
      Input.opt "referenceDocumentUri" Jsont.string reference_document_uri;
      Input.field "changes" (Jsont.list Input.jsont) changes;
    ]

(** [clear_reference_document_uri t] is [t] with the field [referenceDocumentUri] set to [null], whatever [make] gave it. This is not the same as leaving [~reference_document_uri] out of [make]: see {!make}. *)
let clear_reference_document_uri (t : t) : t =
  Input.clear "referenceDocumentUri" t
