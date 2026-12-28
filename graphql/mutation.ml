(** The root of mutations, [Mutation].

The schema's entry point for all mutation operations. *)

open Graphql_select
include Graphql_select.Mutation

(** Starts the cancelation process of a running bulk operation.

There may be a short delay from when a cancelation starts until the operation is actually canceled.

{ul
 {- [id]: The ID of the bulk operation to cancel.}} *)
let bulk_operation_cancel ~id
    (sel : ('a, Types.bulk_operation_cancel_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "bulkOperationCancel" "BulkOperationCancelPayload" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Creates and runs a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/BulkOperation} bulk operation} to import data asynchronously. This mutation executes a specified GraphQL mutation multiple times using input data from a {{:http://jsonlines.org/} JSONL} file that you've uploaded to Shopify.

The operation processes each line in your JSONL file as a separate mutation execution. The operation delivers results in a JSONL file when it completes. Bulk mutation operations and {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/bulkoperationrunquery} [bulkOperationRunQuery]} operations can run at the same time per shop. The number of concurrent operations that an app can run depends on the API version. For the applicable concurrency limits, refer to the {{:https://shopify.dev/docs/api/usage/bulk-operations/imports} bulk operations guide}.

Learn more about {{:https://shopify.dev/docs/api/usage/bulk-operations/imports} bulk importing data}.

{ul
 {- [mutation]: The mutation to be executed in bulk.}
 {- [staged_upload_path]: The staged upload path of the file containing mutation variables.}
 {- [client_identifier]: An optional identifier for the bulk operation. Must be between 10 and 255 characters.}} *)
let bulk_operation_run_mutation ~mutation ~staged_upload_path ?client_identifier
    (sel : ('a, Types.bulk_operation_run_mutation_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "bulkOperationRunMutation" "BulkOperationRunMutationPayload"
    Field.named
    ~args:
      [
        Field.arg "mutation" "String!" Jsont.string mutation;
        Field.arg "stagedUploadPath" "String!" Jsont.string staged_upload_path;
        Field.opt "clientIdentifier" "String" Jsont.string client_identifier;
      ]
    sel

(** Creates and runs a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/BulkOperation} bulk operation} to fetch data asynchronously. The operation processes your GraphQL query in the background and returns results in a {{:http://jsonlines.org/} JSONL} file when complete.

Bulk query and bulk mutation operations can run at the same time per shop. The number of concurrent operations that an app can run depends on the API version. For the applicable concurrency limits, refer to the {{:https://shopify.dev/docs/api/usage/bulk-operations/queries} bulk operations guide}. The query must include at least one connection field and supports up to five connections with a maximum nesting depth of two levels.

Note: Results remain available for seven days after completion.

For more information, see the {{:https://shopify.dev/docs/api/usage/bulk-operations/queries} bulk operations guide}.

{ul
 {- [query]: The query to be executed in bulk.}
 {- [group_objects]: Enables grouping objects directly under their corresponding parent objects in the JSONL output. Enabling grouping slows down bulk operations and increases the likelihood of timeouts. Only enable grouping if you depend on the grouped format.}} *)
let bulk_operation_run_query ~query ?group_objects
    (sel : ('a, Types.bulk_operation_run_query_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "bulkOperationRunQuery" "BulkOperationRunQueryPayload" Field.named
    ~args:
      [
        Field.arg "query" "String!" Jsont.string query;
        Field.opt "groupObjects" "Boolean!" Jsont.bool group_objects;
      ]
    sel

(** Creates a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Collection} collection} to group {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} products} together in the {{:https://shopify.dev/docs/apps/build/online-store} online store} and other {{:https://shopify.dev/docs/apps/build/sales-channels} sales channels}. For example, an athletics store might create different collections for running attire, shoes, and accessories.

Use the [collectionCreate] mutation when you need to:

{ul
{- Create a new collection for a product launch or campaign}
{- Organize products by category, season, or promotion}
{- Automate product grouping using conditions (for example, by tag, type, or price)}}

Collections can include products manually and can also include products automatically based on rules, sources, or conditions.

{b Defining a collection's membership}

Define membership with [sources] on the [collection] argument ({{:https://shopify.dev/docs/api/admin-graphql/latest/input-objects/CollectionCreateInput} [CollectionCreateInput]}). Each source adds products through [conditions] (such as product tag, title, or metafield—see {{:https://shopify.dev/docs/api/admin-graphql/latest/input-objects/CollectionSourceInclusionConditionInput} [CollectionSourceInclusionConditionInput]} for the full list) and through manual [selections].

Note: The [input] argument and its [ruleSet] field are deprecated. Existing integrations should migrate to [collection] and [sources] — a [ruleSet] rule maps to an equivalent source [condition] (for example, a tag rule becomes a [productTag] condition). If both [collection] and [input] are provided, [collection] is used.

Note: The created collection is unpublished by default. To make it available to customers, use the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/publishablePublish} [publishablePublish]} mutation after creation.

Learn more about {{:https://shopify.dev/docs/apps/build/custom-data/metafields/use-metafield-capabilities} using metafields with collection conditions}.

{ul
 {- [collection]: The properties and sources to use when creating the collection. Define product membership with [sources] (conditions and manual selections) instead of the legacy [ruleSet].}} *)
let collection_create ?collection
    (sel : ('a, Types.collection_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "collectionCreate" "CollectionCreatePayload" Field.named
    ~args:
      [
        Field.opt "collection" "CollectionCreateInput" Input.jsont
          (collection : Types.collection_create_input option);
      ]
    sel

(** Deletes a collection and removes it permanently from the store. This operation cannot be undone and will remove the collection from all sales channels where it was published.

For example, when merchants discontinue seasonal promotions or reorganize their catalog structure, they can delete outdated collections like "Back to School 2023" to keep their store organized.

Use [CollectionDelete] to:

{ul
{- Remove outdated or unused collections from stores}
{- Clean up collection structures during catalog reorganization}
{- Implement collection management tools with deletion capabilities}}

Products within the deleted collection remain in the store but are no longer grouped under that collection.

Learn more about {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Collection} collection management}.

{ul
 {- [input]: The collection to delete.}} *)
let collection_delete ~(input : Types.collection_delete_input)
    (sel : ('a, Types.collection_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "collectionDelete" "CollectionDeletePayload" Field.named
    ~args:[ Field.arg "input" "CollectionDeleteInput!" Input.jsont input ]
    sel

(** Updates a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Collection} collection}, modifying its properties, products, or publication settings. Collections help organize {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} products} together in the {{:https://shopify.dev/docs/apps/build/online-store} online store} and other {{:https://shopify.dev/docs/apps/build/sales-channels} sales channels}.

Use the [collectionUpdate] mutation to programmatically modify collections in scenarios such as:

{ul
{- Updating collection details, like title, description, or image}
{- Modifying SEO metadata for better search visibility}
{- Changing which products are included in a collection by updating its rules, sources, or conditions}
{- Updating custom data using {{:https://shopify.dev/docs/apps/build/custom-data/metafields} metafields}}}

Collections can include products manually and can also include products automatically based on rules, sources, or conditions. When product membership is updated through rules, sources, or conditions, the operation might be processed asynchronously. In these cases, the mutation returns a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Job} [job]} object that you can use to track the progress of the update.

To publish or unpublish collections to specific sales channels, use the dedicated {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/publishablePublish} [publishablePublish]} and {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/publishableUnpublish} [publishableUnpublish]} mutations.

Learn more about {{:https://shopify.dev/docs/apps/build/custom-data/metafields/use-metafield-capabilities} using metafields with collection conditions}.

{ul
 {- [collection]: The properties and sources to use when updating the collection.}} *)
let collection_update ?collection
    (sel : ('a, Types.collection_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "collectionUpdate" "CollectionUpdatePayload" Field.named
    ~args:
      [
        Field.opt "collection" "CollectionUpdateInput" Input.jsont
          (collection : Types.collection_update_input option);
      ]
    sel

(** Creates a new {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer} [Customer]} in the store.

Accepts customer details including contact information, marketing consent preferences, and tax exemptions through the {{:https://shopify.dev/docs/api/admin-graphql/latest/input-objects/CustomerInput} [CustomerInput]} input object. You can also associate {{:https://shopify.dev/docs/api/admin-graphql/latest/input-objects/MetafieldInput} [metafields]} and tags to organize and extend customer data.

Apps using protected customer data must meet Shopify's {{:https://shopify.dev/docs/apps/launch/protected-customer-data#requirements} protected customer data requirements}.

{ul
 {- [input]: The input fields to create a customer.}} *)
let customer_create ~(input : Types.customer_input)
    (sel : ('a, Types.customer_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerCreate" "CustomerCreatePayload" Field.named
    ~args:[ Field.arg "input" "CustomerInput!" Input.jsont input ]
    sel

(** Deletes a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer} [Customer]} from the store. You can only delete customers who haven't placed any {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} orders}.

Apps using protected customer data must meet Shopify's {{:https://shopify.dev/docs/apps/launch/protected-customer-data#requirements} protected customer data requirements}.

{ul
 {- [input]: Specifies the customer to delete.}} *)
let customer_delete ~(input : Types.customer_delete_input)
    (sel : ('a, Types.customer_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerDelete" "CustomerDeletePayload" Field.named
    ~args:[ Field.arg "input" "CustomerDeleteInput!" Input.jsont input ]
    sel

(** Updates a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer} [Customer]}'s attributes including personal information and {{:https://shopify.dev/docs/api/admin-graphql/latest/enums/TaxExemption} [tax exemptions]}.

Apps using protected customer data must meet Shopify's {{:https://shopify.dev/docs/apps/launch/protected-customer-data#requirements} protected customer data requirements}.

{ul
 {- [input]: Provides updated fields for the customer. To set marketing consent, use the [customerEmailMarketingConsentUpdate] or [customerSmsMarketingConsentUpdate] mutations instead.}} *)
let customer_update ~(input : Types.customer_input)
    (sel : ('a, Types.customer_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerUpdate" "CustomerUpdatePayload" Field.named
    ~args:[ Field.arg "input" "CustomerInput!" Input.jsont input ]
    sel

(** Cancels an existing {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Fulfillment} [Fulfillment]} and reverses its effects on associated {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentOrder} [FulfillmentOrder]} objects. When you cancel a fulfillment, the system creates new fulfillment orders for the cancelled items so they can be fulfilled again.

The cancellation affects fulfillment orders differently based on their fulfillment status. If a fulfillment order was entirely fulfilled, then it automatically closes. If a fulfillment order is partially fulfilled, then the remaining quantities adjust to include the cancelled items. The system creates new fulfillment orders at the original {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} [Location]} when items are still stocked there, or at alternative locations based on the store's fulfillment priority settings.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/fulfillment-service-apps/build-for-fulfillment-services#step-7-cancel-a-fulfillment} canceling fulfillments}.

{ul
 {- [id]: The ID of the fulfillment to be canceled.}} *)
let fulfillment_cancel ~id
    (sel : ('a, Types.fulfillment_cancel_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "fulfillmentCancel" "FulfillmentCancelPayload" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Creates a fulfillment for one or more {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentOrder} [FulfillmentOrder]} objects. The fulfillment orders are associated with the same {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]} and are assigned to the same {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} [Location]}.

Use this mutation to mark items as fulfilled when they're ready to ship. You can specify tracking information, customer notification preferences, and which {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/fulfillmentorderlineitem} [FulfillmentOrderLineItem]} objects to fulfill from each fulfillment order. If you don't specify line items, then the mutation fulfills all items in the fulfillment order.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/order-management-apps/build-fulfillment-solutions#create-a-fulfillment} building fulfillment solutions}.

{ul
 {- [fulfillment]: The input fields used to create a fulfillment from fulfillment orders.}
 {- [message]: An optional message for the fulfillment request.}} *)
let fulfillment_create ~(fulfillment : Types.fulfillment_input) ?message
    (sel : ('a, Types.fulfillment_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "fulfillmentCreate" "FulfillmentCreatePayload" Field.named
    ~args:
      [
        Field.arg "fulfillment" "FulfillmentInput!" Input.jsont fulfillment;
        Field.opt "message" "String" Jsont.string message;
      ]
    sel

(** Updates tracking information for a fulfillment, including the carrier name, tracking numbers, and tracking URLs. You can provide either single or multiple tracking numbers for shipments with multiple packages.

The mutation accepts a {{:https://shopify.dev/docs/api/admin-graphql/latest/input-objects/FulfillmentTrackingInput} [FulfillmentTrackingInput]} that supports both single tracking (using {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/fulfillmentTrackingInfoUpdate#arguments-trackingInfoInput.fields.number} [number]} and {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/fulfillmentTrackingInfoUpdate#arguments-trackingInfoInput.fields.url} [url]} fields) and multi-package tracking (using {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/fulfillmentTrackingInfoUpdate#arguments-trackingInfoInput.fields.numbers} [numbers]} and {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/fulfillmentTrackingInfoUpdate#arguments-trackingInfoInput.fields.urls} [urls]} fields). When you specify a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentTrackingInfo#supported-tracking-companies} supported carrier name}, Shopify automatically generates tracking URLs for the provided tracking numbers.

You can optionally notify customers about tracking updates with the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/fulfillmentTrackingInfoUpdate#arguments-notifyCustomer} [notifyCustomer]} argument. When enabled, customers receive shipping update emails with tracking details and receive notifications about future updates to the fulfillment.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/fulfillment-service-apps/build-for-fulfillment-services#step-9-optional-enable-tracking-support} enabling tracking support} for fulfillment services.

{ul
 {- [fulfillment_id]: The ID of the fulfillment.}
 {- [tracking_info_input]: The tracking input for the mutation, including tracking URL, number, and company.}
 {- [notify_customer]: Whether the customer will be notified of this update and future updates for the fulfillment. If this field is left blank, then notifications won't be sent to the customer when the fulfillment is updated.}} *)
let fulfillment_tracking_info_update ~fulfillment_id
    ~(tracking_info_input : Types.fulfillment_tracking_input) ?notify_customer
    (sel : ('a, Types.fulfillment_tracking_info_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "fulfillmentTrackingInfoUpdate"
    "FulfillmentTrackingInfoUpdatePayload" Field.named
    ~args:
      [
        Field.arg "fulfillmentId" "ID!" Id.jsont fulfillment_id;
        Field.arg "trackingInfoInput" "FulfillmentTrackingInput!" Input.jsont
          tracking_info_input;
        Field.opt "notifyCustomer" "Boolean" Jsont.bool notify_customer;
      ]
    sel

(** Activates an inventory item at a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} [Location]} by creating an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryLevel} [InventoryLevel]} that tracks stock quantities. This enables you to manage inventory for a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} [ProductVariant]} at the specified location.

When you activate an inventory item, you can set its initial quantities. The {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/inventoryActivate#arguments-available} [available]} argument sets the quantity that's available for sale. {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/inventoryActivate#arguments-onHand} [onHand]} argument sets the total physical quantity at the location. If you don't specify quantities, then [available] and [onHand] default to zero.

Caution: As of version [2026-01], this mutation supports an optional idempotency key using the [@idempotent] directive. As of version [2026-04], the idempotency key is required and must be provided using the [@idempotent] directive. For more information, see the {{:https://shopify.dev/docs/api/usage/idempotent-requests} idempotency documentation}.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states} managing inventory quantities and states}.

{ul
 {- [inventory_item_id]: The ID of the inventory item to activate.}
 {- [location_id]: The ID of the location of the inventory item being activated.}
 {- [available]: The initial available quantity of the inventory item being activated at the location.}
 {- [on_hand]: The initial on_hand quantity of the inventory item being activated at the location.}} *)
let inventory_activate ~inventory_item_id ~location_id ?available ?on_hand
    (sel : ('a, Types.inventory_activate_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "inventoryActivate" "InventoryActivatePayload" Field.named
    ~args:
      [
        Field.arg "inventoryItemId" "ID!" Id.jsont inventory_item_id;
        Field.arg "locationId" "ID!" Id.jsont location_id;
        Field.opt "available" "Int" Scalar.small_int available;
        Field.opt "onHand" "Int" Scalar.small_int on_hand;
      ]
    sel

(** Adjusts quantities for inventory items by applying incremental changes at specific locations. Each adjustment modifies the quantity by a delta value rather than setting an absolute amount.

The mutation tracks adjustments with a reason code and optional reference URI for audit trails. Returns an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryAdjustmentGroup} [InventoryAdjustmentGroup]} that records all changes made in the operation.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states#adjust-inventory-quantities} managing inventory quantities and states}.

Caution: As of version [2026-01], this mutation supports an optional idempotency key using the [@idempotent] directive. As of version [2026-04], the idempotency key is required and must be provided using the [@idempotent] directive. For more information, see the {{:https://shopify.dev/docs/api/usage/idempotent-requests} idempotency documentation}.

{ul
 {- [input]: The information required to adjust inventory quantities.}} *)
let inventory_adjust_quantities
    ~(input : Types.inventory_adjust_quantities_input)
    (sel : ('a, Types.inventory_adjust_quantities_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "inventoryAdjustQuantities" "InventoryAdjustQuantitiesPayload"
    Field.named
    ~args:
      [ Field.arg "input" "InventoryAdjustQuantitiesInput!" Input.jsont input ]
    sel

(** Set quantities of specified name using absolute values. This mutation supports compare-and-swap (CAS) functionality to handle concurrent requests properly.

As of 2026-04, each quantity in [quantities] must include a [changeFromQuantity] value. The mutation only updates the quantity if the persisted quantity matches [changeFromQuantity], and otherwise returns a [CHANGE_FROM_QUANTITY_STALE] error. In order to opt out of the check for a quantity, explicitly pass [null] as its [changeFromQuantity]. Omitting [changeFromQuantity] returns an error.

Before 2026-04, if [ignoreCompareQuantity] is not set to true, the mutation will only update the quantity if the persisted quantity matches the [compareQuantity] value. If the [compareQuantity] value does not match the persisted value, the mutation will return an error. In order to opt out of the [compareQuantity] check, the [ignoreCompareQuantity] argument can be set to true.

Note: Only use this mutation if calling on behalf of a system that acts as the source of truth for inventory quantities, otherwise please consider using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/inventoryAdjustQuantities} inventoryAdjustQuantities} mutation.

Opting out of the compare-and-swap check can lead to inaccurate inventory quantities if multiple requests are made concurrently. It is recommended to always pass the expected current quantity as [changeFromQuantity] (or [compareQuantity] before 2026-04) to ensure the accuracy of the inventory quantities, and to opt out of the check (with a [null] [changeFromQuantity], or [ignoreCompareQuantity] before 2026-04) only when necessary. For more information, refer to the {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states#compare-and-swap} compare and swap documentation}.

Caution: As of 2026-01, this mutation supports an optional idempotency key using the [@idempotent] directive. As of 2026-04, the idempotency key is required and must be provided using the [@idempotent] directive. For more information, see the {{:https://shopify.dev/docs/api/usage/idempotent-requests} idempotency documentation}.

{ul
 {- [input]: The information required to set inventory quantities.}} *)
let inventory_set_quantities ~(input : Types.inventory_set_quantities_input)
    (sel : ('a, Types.inventory_set_quantities_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "inventorySetQuantities" "InventorySetQuantitiesPayload" Field.named
    ~args:[ Field.arg "input" "InventorySetQuantitiesInput!" Input.jsont input ]
    sel

(** Deletes {{:https://shopify.dev/docs/api/admin-graphql/current/objects/Metafield} [Metafield]} objects in bulk by specifying combinations of owner ID, namespace, and key.

Returns the identifiers of successfully deleted metafields. If a specified metafield doesn't exist, then the mutation still succeeds but returns [null] for that identifier in the response.

{ul
 {- [metafields]: A list of identifiers specifying metafields to delete. At least one identifier must be specified.}} *)
let metafields_delete ~(metafields : Types.metafield_identifier_input list)
    (sel : ('a, Types.metafields_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "metafieldsDelete" "MetafieldsDeletePayload" Field.named
    ~args:
      [
        Field.arg "metafields" "[MetafieldIdentifierInput!]!"
          (Jsont.list Input.jsont) metafields;
      ]
    sel

(** Sets metafield values. Metafield values will be set regardless if they were previously created or not.

Allows a maximum of 25 metafields to be set at a time, with a maximum total request payload size of 10MB.

This operation is atomic, meaning no changes are persisted if an error is encountered.

As of [2024-07], this operation supports compare-and-set functionality to better handle concurrent requests. If [compareDigest] is set for any metafield, the mutation will only set that metafield if the persisted metafield value matches the digest used on [compareDigest]. If the metafield doesn't exist yet, but you want to guarantee that the operation will run in a safe manner, set [compareDigest] to [null]. The [compareDigest] value can be acquired by querying the metafield object and selecting [compareDigest] as a field. If the [compareDigest] value does not match the digest for the persisted value, the mutation will return an error. You can opt out of write guarantees by not sending [compareDigest] in the request.

{ul
 {- [metafields]: The list of metafield values to set. Maximum of 25.}} *)
let metafields_set ~(metafields : Types.metafields_set_input list)
    (sel : ('a, Types.metafields_set_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "metafieldsSet" "MetafieldsSetPayload" Field.named
    ~args:
      [
        Field.arg "metafields" "[MetafieldsSetInput!]!" (Jsont.list Input.jsont)
          metafields;
      ]
    sel

(** Cancels an order, with options for refunding, restocking inventory, and customer notification.

Caution: Order cancellation is irreversible. An order that has been cancelled can't be restored to its original state.

Use the [orderCancel] mutation to programmatically cancel orders in scenarios such as:

{ul
{- Customer-requested cancellations due to size, color, or other preference changes}
{- Payment processing failures or declined transactions}
{- Fraud detection and prevention}
{- Insufficient inventory availability}
{- Staff errors in order processing}
{- Wholesale or B2B order management workflows}}

The [orderCancel] mutation provides flexible refund options including refunding to original payment methods or issuing store credit. If a payment was only authorized (temporarily held) but not yet charged, that hold will be automatically released when the order is cancelled, even if you choose not to refund other payments.

If the order has an existing {{:https://help.shopify.com/manual/fulfillment/managing-orders/payments/waive-balance} write-off}, calling this mutation can reduce the written-off amount automatically when the cancellation includes a refund that reduces the order total before write-offs below the remaining written-off amount.

The mutation supports different cancellation reasons: customer requests, payment declines, fraud, inventory issues, staff errors, or other unspecified reasons. Each cancellation can include optional staff notes for internal documentation (notes aren't visible to customers).

An order can only be cancelled if it meets the following criteria:

{ul
{- The order hasn't already been cancelled.}
{- The order has no pending payment authorizations.}
{- The order has no active returns in progress.}
{- The order has no outstanding fulfillments that can't be cancelled.}}

Orders might be assigned to locations that become {{:https://help.shopify.com/manual/fulfillment/setup/locations-management#deactivate-and-reactivate-locations} deactivated} after the order was created. When cancelling such orders, inventory behavior depends on payment status:

{ul
{- {b Paid orders}: Cancellation will fail with an error if restocking is enabled, since inventory can't be returned to deactivated locations.}
{- {b Unpaid orders}: Cancellation succeeds but inventory is not restocked anywhere, even when the restock option is enabled. The committed inventory effectively becomes unavailable rather than being returned to stock at the deactivated location.}}

After you cancel an order, you can still make limited updates to certain fields (like notes and tags) using the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/orderUpdate} [orderUpdate]}.

For partial refunds or more complex refund scenarios on active orders, such as refunding only specific line items while keeping the rest of the order fulfilled, consider using the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/refundCreate} [refundCreate]} mutation instead of full order cancellation.

Learn how to build apps that integrate with {{:https://shopify.dev/docs/apps/build/orders-fulfillment} order management and fulfillment processes}.

{ul
 {- [order_id]: The ID of the order to be canceled.}
 {- [refund_method]: Indicates how to refund the amount paid by the customer. Authorized payments will be voided regardless of this setting.}
 {- [restock]: Whether to restock the inventory committed to the order. For unpaid orders fulfilled from locations that have been deactivated, inventory will not be restocked to the deactivated locations even if this argument is set to true.}
 {- [reason]: The reason for canceling the order.}
 {- [notify_customer]: Whether to send a notification to the customer about the order cancellation.}
 {- [staff_note]: A staff-facing note about the order cancellation. This is not visible to the customer. Maximum length of 255 characters.}} *)
let order_cancel ~order_id ?refund_method ~restock ~reason ?notify_customer
    ?staff_note (sel : ('a, Types.order_cancel_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "orderCancel" "OrderCancelPayload" Field.named
    ~args:
      [
        Field.arg "orderId" "ID!" Id.jsont order_id;
        Field.opt "refundMethod" "OrderCancelRefundMethodInput" Input.jsont
          (refund_method : Types.order_cancel_refund_method_input option);
        Field.arg "restock" "Boolean!" Jsont.bool restock;
        Field.arg "reason" "OrderCancelReason!" Order_cancel_reason.jsont reason;
        Field.opt "notifyCustomer" "Boolean" Jsont.bool notify_customer;
        Field.opt "staffNote" "String" Jsont.string staff_note;
      ]
    sel

(** Marks an open {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]} as closed. A closed order is one where merchants fulfill or cancel all {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/LineItem} [LineItem]} objects and complete all financial transactions.

Once closed, the order indicates that no further work is required. The order's {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-closedAt} [closedAt]} timestamp is set when this mutation completes successfully.

{ul
 {- [input]: The input for the mutation.}} *)
let order_close ~(input : Types.order_close_input)
    (sel : ('a, Types.order_close_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "orderClose" "OrderClosePayload" Field.named
    ~args:[ Field.arg "input" "OrderCloseInput!" Input.jsont input ]
    sel

(** Marks an order as paid by recording a payment transaction for the outstanding amount.

Use the [orderMarkAsPaid] mutation to record payments received outside the standard checkout process. The [orderMarkAsPaid] mutation is particularly useful in scenarios where:

{ul
{- Orders were created with manual payment methods (cash on delivery, bank deposit, money order)}
{- Payments were received offline and need to be recorded in the system}
{- Previously authorized payments need to be captured manually}
{- Orders require manual payment reconciliation due to external payment processing}}

The mutation validates that the order can be marked as paid before processing. An order can be marked as paid only if it has a positive outstanding balance and its {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFinancialStatus} financial status} isn't already [PAID]. The mutation will either create a new sale transaction for the full outstanding amount or capture an existing authorized transaction, depending on the order's current payment state.

After successfully marking an order as paid, the order's financial status is updated to reflect the payment, and payment events are logged for tracking and analytics purposes.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/order-management-apps} managing orders} in apps.

{ul
 {- [input]: The input for the mutation.}} *)
let order_mark_as_paid ~(input : Types.order_mark_as_paid_input)
    (sel : ('a, Types.order_mark_as_paid_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "orderMarkAsPaid" "OrderMarkAsPaidPayload" Field.named
    ~args:[ Field.arg "input" "OrderMarkAsPaidInput!" Input.jsont input ]
    sel

(** Opens a closed order.

{ul
 {- [input]: The input for the mutation.}} *)
let order_open ~(input : Types.order_open_input)
    (sel : ('a, Types.order_open_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "orderOpen" "OrderOpenPayload" Field.named
    ~args:[ Field.arg "input" "OrderOpenInput!" Input.jsont input ]
    sel

(** Updates the attributes of an order, such as the customer's email, the shipping address for the order, tags, and {{:https://shopify.dev/docs/apps/build/custom-data} metafields} associated with the order.

In API version 2026-10 and later, if the order has an existing {{:https://help.shopify.com/manual/fulfillment/managing-orders/payments/waive-balance} write-off}, calling this mutation can reduce the written-off amount automatically when a shipping address change recalculates taxes and this reduces the order total before write-offs below the remaining written-off amount.

If you need to make significant updates to an order, such as adding or removing line items, changing quantities, or modifying discounts, then use the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/orderEditBegin} [orderEditBegin]} mutation instead. The [orderEditBegin] mutation initiates an order editing session, allowing you to make multiple changes before finalizing them. Learn more about using the [orderEditBegin] mutation to {{:https://shopify.dev/docs/apps/build/orders-fulfillment/order-management-apps/edit-orders} edit existing orders}.

If you need to remove a customer from an order, then use the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/orderCustomerRemove} [orderCustomerRemove]} mutation instead.

Learn how to build apps that integrate with {{:https://shopify.dev/docs/apps/build/orders-fulfillment} order management and fulfillment processes}.

{ul
 {- [input]: The attributes of the updated order.}} *)
let order_update ~(input : Types.order_input)
    (sel : ('a, Types.order_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "orderUpdate" "OrderUpdatePayload" Field.named
    ~args:[ Field.arg "input" "OrderInput!" Input.jsont input ]
    sel

(** Creates a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} product} with attributes such as title, description, vendor, and media.

The [productCreate] mutation helps you create many products at once, avoiding the tedious or time-consuming process of adding them one by one in the Shopify admin. Common examples include creating products for a new collection, launching a new product line, or adding seasonal products.

You can define product {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOption} options} and {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOptionValue} values}, allowing you to create products with different variations like sizes or colors. You can also associate media files to your products, including images and videos.

The [productCreate] mutation only supports creating a product with its initial {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variant}. To create multiple product variants for a single product and manage prices, use the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productVariantsBulkCreate} [productVariantsBulkCreate]} mutation.

Note: The [productCreate] mutation has a {{:https://shopify.dev/docs/api/usage/rate-limits#resource-based-rate-limits} throttle} that takes effect when a store has 50,000 product variants. After this threshold is reached, no more than 1,000 new product variants can be created per day.

After you create a product, you can make subsequent edits to the product using one of the following mutations:

{ul
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/publishablePublish} [publishablePublish]}: Used to publish the product and make it available to customers. The [productCreate] mutation creates products in an unpublished state by default, so you must perform a separate operation to publish the product.}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productUpdate} [productUpdate]}: Used to update a single product, such as changing the product's title, description, vendor, or associated media.}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productSet} [productSet]}: Used to perform multiple operations on products, such as creating or modifying product options and variants.}}

Learn more about the {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model} product model} and {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/add-data} adding product data}.

{ul
 {- [product]: The attributes of the new product.}
 {- [media]: The media to add to the product.}} *)
let product_create ?product ?media
    (sel : ('a, Types.product_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "productCreate" "ProductCreatePayload" Field.named
    ~args:
      [
        Field.opt "product" "ProductCreateInput" Input.jsont
          (product : Types.product_create_input option);
        Field.opt "media" "[CreateMediaInput!]" (Jsont.list Input.jsont)
          (media : Types.create_media_input list option);
      ]
    sel

(** Permanently deletes a product and all its associated data, including variants, media, publications, and inventory items.

Use the [productDelete] mutation to programmatically remove products from your store when they need to be permanently deleted from your catalog, such as when removing discontinued items, cleaning up test data, or synchronizing with external inventory management systems.

The [productDelete] mutation removes the product from all associated collections, and removes all associated data for the product, including:

{ul
{- All product variants and their inventory items}
{- Product media (images, videos) that are not referenced by other products}
{- {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductOption} Product options} and {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductOptionValue} option values}}
{- Product publications across all sales channels}
{- Product tags and metadata associations}}

The [productDelete] mutation also has the following effects on existing orders and transactions:

{ul
{- {b Draft orders}: Existing draft orders that reference this product will retain the product information as stored data, but the product reference will be removed. Draft orders can still be completed with the stored product details.}
{- {b Completed orders and refunds}: Previously completed orders that included this product aren't affected. The product information in completed orders is preserved for record-keeping, and existing refunds for this product remain valid and processable.}}

Caution: Product deletion is irreversible. After a product is deleted, it can't be recovered. Consider archiving or unpublishing products instead if you might need to restore them later.

If you need to delete a large product, such as one that has many {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant} variants} that are active at several {{:https://shopify.dev/api/admin-graphql/latest/objects/Location} locations}, you might encounter timeout errors. To avoid these timeout errors, you can set the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productDelete#arguments-synchronous} [synchronous]} parameter to [false] to run the deletion asynchronously, which returns a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductDeleteOperation} [ProductDeleteOperation]} that you can monitor for completion status.

If you need more granular control over product cleanup, consider using these alternative mutations:

{ul
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productUpdate} [productUpdate]}: Update the product status to archived or unpublished instead of deleting.}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productVariantsBulkDelete} [productVariantsBulkDelete]}: Delete specific variants while keeping the product.}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionsDelete} [productOptionsDelete]}: Delete the choices available for a product, such as size, color, or material.}}

Learn more about the {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model} product model}.

{ul
 {- [input]: Specifies the product to delete by its ID.}
 {- [synchronous]: Specifies whether or not to run the mutation synchronously.}} *)
let product_delete ~(input : Types.product_delete_input) ?synchronous
    (sel : ('a, Types.product_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "productDelete" "ProductDeletePayload" Field.named
    ~args:
      [
        Field.arg "input" "ProductDeleteInput!" Input.jsont input;
        Field.opt "synchronous" "Boolean" Jsont.bool synchronous;
      ]
    sel

(** Updates one {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} product}, including attributes such as its title, description, vendor, status, tags, and media. To update many products, run [productUpdate] in a {{:https://shopify.dev/docs/apps/build/apis/graphql-admin/bulk-operations/imports} bulk mutation operation}.

The [productUpdate] mutation doesn't support updating {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variants}. To update multiple product variants for a single product and manage prices, use the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productVariantsBulkUpdate} [productVariantsBulkUpdate]} mutation.

Note: The [productUpdate] mutation has a {{:https://shopify.dev/docs/api/usage/rate-limits#resource-based-rate-limits} throttle} that takes effect when a store has 50,000 product variants. After this threshold is reached, no more than 1,000 new product variants can be updated per day.

After updating a product, you can make additional changes using one of the following mutations:

{ul
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productSet} [productSet]}: Creates or updates a product's options, variants, and other data in one call.}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/publishablePublish} [publishablePublish]}: Used to publish the product and make it available to customers, if the product is currently unpublished.}}

Learn more about the {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model} product model} and {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/add-data} adding product data}.

{ul
 {- [product]: The updated properties for a product.}
 {- [media]: List of new media to be added to the product.}
 {- [identifier]: Specifies the identifier that will be used to lookup the resource.}} *)
let product_update ?product ?media ?identifier
    (sel : ('a, Types.product_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "productUpdate" "ProductUpdatePayload" Field.named
    ~args:
      [
        Field.opt "product" "ProductUpdateInput" Input.jsont
          (product : Types.product_update_input option);
        Field.opt "media" "[CreateMediaInput!]" (Jsont.list Input.jsont)
          (media : Types.create_media_input list option);
        Field.opt "identifier" "ProductUpdateIdentifiers" Input.jsont
          (identifier : Types.product_update_identifiers option);
      ]
    sel

(** Creates multiple {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variants} for a single {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} product} in one operation. You can run this mutation directly or as part of a {{:https://shopify.dev/docs/api/usage/bulk-operations/imports} bulk operation} for large-scale catalog updates.

Use the [productVariantsBulkCreate] mutation to efficiently add new product variants—such as different sizes, colors, or materials—to an existing product. The mutation is helpful if you need to add product variants in bulk, such as importing from an external system.

The mutation supports:

{ul
{- Creating variants with custom option values}
{- Associating media (for example, images, videos, and 3D models) with the product or its variants}
{- Handling complex product configurations}}

Note: By default, stores have a limit of 2048 product variants for each product.

After creating variants, you can make additional changes using one of the following mutations:

{ul
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productVariantsBulkUpdate} [productVariantsBulkUpdate]}: Updates multiple product variants for a single product in one operation.}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productSet} [productSet]}: Used to perform multiple operations on products, such as creating or modifying product options and variants.}}

You can also specifically manage product options through related mutations:

{ul
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionsCreate} [productOptionsCreate]}}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionUpdate} [productOptionUpdate]}}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionsReorder} [productOptionsReorder]}}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionsDelete} [productOptionsDelete]}}}

Learn more about the {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model} product model} and {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/add-data} adding product data}.

{ul
 {- [variants]: An array of product variants to be created.}
 {- [product_id]: The ID of the product on which to create the variants.}
 {- [media]: List of new media to be added to the product.}
 {- [strategy]: The strategy defines which behavior the mutation should observe, such as whether to keep or delete the standalone variant (when product has only a single or default variant) when creating new variants in bulk.}} *)
let product_variants_bulk_create
    ~(variants : Types.product_variants_bulk_input list) ~product_id ?media
    ?strategy
    (sel : ('a, Types.product_variants_bulk_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "productVariantsBulkCreate" "ProductVariantsBulkCreatePayload"
    Field.named
    ~args:
      [
        Field.arg "variants" "[ProductVariantsBulkInput!]!"
          (Jsont.list Input.jsont) variants;
        Field.arg "productId" "ID!" Id.jsont product_id;
        Field.opt "media" "[CreateMediaInput!]" (Jsont.list Input.jsont)
          (media : Types.create_media_input list option);
        Field.opt "strategy" "ProductVariantsBulkCreateStrategy"
          Product_variants_bulk_create_strategy.jsont strategy;
      ]
    sel

(** Deletes multiple variants in a single {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} [Product]}. Specify the product ID and an array of variant IDs to remove variants in bulk. You can call this mutation directly or through the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/bulkOperationRunMutation} [bulkOperationRunMutation]} mutation. Returns the updated product and any {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/UserError} [UserError]} objects.

{ul
 {- [variants_ids]: An array of product variants IDs to delete.}
 {- [product_id]: The ID of the product with the variants to update.}} *)
let product_variants_bulk_delete ~variants_ids ~product_id
    (sel : ('a, Types.product_variants_bulk_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "productVariantsBulkDelete" "ProductVariantsBulkDeletePayload"
    Field.named
    ~args:
      [
        Field.arg "variantsIds" "[ID!]!" (Jsont.list Id.jsont) variants_ids;
        Field.arg "productId" "ID!" Id.jsont product_id;
      ]
    sel

(** Updates multiple {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variants} for a single {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} product} in one operation. You can run this mutation directly or as part of a {{:https://shopify.dev/docs/api/usage/bulk-operations/imports} bulk operation} for large-scale catalog updates.

Use the [productVariantsBulkUpdate] mutation to efficiently modify product variants—such as different sizes, colors, or materials—associated with an existing product. The mutation is helpful if you need to update a product's variants in bulk, such as importing from an external system.

The mutation supports:

{ul
{- Updating variants with custom option values}
{- Associating media (for example, images, videos, and 3D models) with the product or its variants}
{- Handling complex product configurations}}

Note: By default, stores have a limit of 2048 product variants for each product.

After creating variants, you can make additional changes using the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productSet} [productSet]} mutation, which is used to perform multiple operations on products, such as creating or modifying product options and variants.

You can also specifically manage product options through related mutations:

{ul
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionsCreate} [productOptionsCreate]}}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionUpdate} [productOptionUpdate]}}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionsReorder} [productOptionsReorder]}}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productOptionsDelete} [productOptionsDelete]}}}

Learn more about the {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model} product model} and {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/add-data} adding product data}.

{ul
 {- [variants]: An array of product variants to update.}
 {- [product_id]: The ID of the product associated with the variants to update.}
 {- [media]: List of new media to be added to the product.}
 {- [allow_partial_updates]: When partial updates are allowed, valid variant changes may be persisted even if some of the variants updated have invalid data and cannot be persisted. When partial updates are not allowed, any error will prevent all variants from updating.}} *)
let product_variants_bulk_update
    ~(variants : Types.product_variants_bulk_input list) ~product_id ?media
    ?allow_partial_updates
    (sel : ('a, Types.product_variants_bulk_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "productVariantsBulkUpdate" "ProductVariantsBulkUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "variants" "[ProductVariantsBulkInput!]!"
          (Jsont.list Input.jsont) variants;
        Field.arg "productId" "ID!" Id.jsont product_id;
        Field.opt "media" "[CreateMediaInput!]" (Jsont.list Input.jsont)
          (media : Types.create_media_input list option);
        Field.opt "allowPartialUpdates" "Boolean" Jsont.bool
          allow_partial_updates;
      ]
    sel

(** Creates staged upload targets for file uploads such as images, videos, and 3D models.

Use the [stagedUploadsCreate] mutation instead of direct file creation mutations when:

{ul
{- {b Uploading large files}: Files over a few MB benefit from staged uploads for better reliability}
{- {b Uploading media files}: Videos, 3D models, and high-resolution images}
{- {b Bulk importing}: CSV files, product catalogs, or other bulk data}
{- {b Using external file sources}: When files are stored remotely and need to be transferred to Shopify}}

The [stagedUploadsCreate] mutation is the first step in Shopify's secure two-step upload process:

{b Step 1: Create staged upload targets} (this mutation)

{ul
{- Generate secure, temporary upload URLs for your files.}
{- Receive authentication parameters for the upload.}}

{b Step 2: Upload files and create assets}

{ul
{- Upload your files directly to the provided URLs using the authentication parameters.}
{- Use the returned [resourceUrl] as the [originalSource] in subsequent mutations like [fileCreate].}}

This approach provides better performance for large files, handles network interruptions gracefully, and ensures secure file transfers to Shopify's storage infrastructure.

Note: File size is required when uploading {{:https://shopify.dev/docs/api/admin-graphql/latest/enums/StagedUploadTargetGenerateUploadResource#enums-VIDEO} [VIDEO]} or {{:https://shopify.dev/docs/api/admin-graphql/latest/enums/StagedUploadTargetGenerateUploadResource#enums-MODEL_3D} [MODEL_3D]} resources.

After creating staged upload targets, complete the process by:

{ol
{- {b Uploading files}: Send your files to the returned {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/StagedMediaUploadTarget#field-StagedMediaUploadTarget.fields.url} [url]} using the provided {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/StagedMediaUploadTarget#field-StagedMediaUploadTarget.fields.parameters} [parameters]} for authentication}
{- {b Creating file assets}: Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/StagedMediaUploadTarget#field-StagedMediaUploadTarget.fields.resourceUrl} [resourceUrl]} as the [originalSource] in mutations such as:

{ul
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/fileCreate} [fileCreate]}: Creates file assets from staged uploads}
{- {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/productUpdate} [productUpdate]}: Updates products with new media from staged uploads}}}}

Learn more about {{:https://shopify.dev/apps/online-store/media/products} uploading media to Shopify}.

{ul
 {- [input]: The information required to generate staged upload targets.}} *)
let staged_uploads_create ~(input : Types.staged_upload_input list)
    (sel : ('a, Types.staged_uploads_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "stagedUploadsCreate" "StagedUploadsCreatePayload" Field.named
    ~args:
      [
        Field.arg "input" "[StagedUploadInput!]!" (Jsont.list Input.jsont) input;
      ]
    sel

(** Adds tags to a resource. If the resource type doesn't support tagging, the [id] argument returns a resource-not-found error.

Tags help merchants organize and filter resources. See the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/tagsAdd#arguments-tags} [tags]} argument for supported input formats.

Learn more about {{:https://shopify.dev/docs/apps/build/purchase-options/subscriptions/fulfillments/sync-orders-subscriptions#order-tagging} using tags to organize subscription orders}.

{ul
 {- [id]: The ID of a resource to add tags to. Supported resources: {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/DraftOrder} [DraftOrder]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer} [Customer]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} [Product]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Article} [Article]}, and {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/DiscountNode} [DiscountNode]}.}
 {- [tags]: A list of tags to add to the resource. Can be an array of strings or a single string composed of a comma-separated list of values. Example values: [["tag1", "tag2", "tag3"]], ["tag1, tag2, tag3"].}} *)
let tags_add ~id ~tags (sel : ('a, Types.tags_add_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "tagsAdd" "TagsAddPayload" Field.named
    ~args:
      [
        Field.arg "id" "ID!" Id.jsont id;
        Field.arg "tags" "[String!]!" (Jsont.list Jsont.string) tags;
      ]
    sel

(** Removes tags from a resource. If the resource type doesn't support tagging, the [id] argument returns a resource-not-found error.

Tags are searchable keywords that help organize and filter these resources.

{ul
 {- [id]: The ID of the resource to remove tags from. Supported resources: {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/DraftOrder} [DraftOrder]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer} [Customer]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} [Product]}, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Article} [Article]}, and {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/DiscountNode} [DiscountNode]}.}
 {- [tags]: A list of tags to remove from the resource in the form of an array of strings. Example value: [["tag1", "tag2", "tag3"]].}} *)
let tags_remove ~id ~tags (sel : ('a, Types.tags_remove_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "tagsRemove" "TagsRemovePayload" Field.named
    ~args:
      [
        Field.arg "id" "ID!" Id.jsont id;
        Field.arg "tags" "[String!]!" (Jsont.list Jsont.string) tags;
      ]
    sel

(** Creates a webhook subscription that notifies your {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/App} [App]} when specific events occur in a shop. Webhooks push event data to your endpoint immediately when changes happen, eliminating the need for polling.

The subscription configuration supports multiple endpoint types including HTTPS URLs, Google Pub/Sub topics, and AWS EventBridge event sources. You can filter events using {{:https://shopify.dev/docs/api/usage/search-syntax} Shopify API search syntax} to receive only relevant webhooks, control which data fields are included in webhook payloads, and specify metafield namespaces to include.

Note: The Webhooks API version {{:https://shopify.dev/docs/apps/build/webhooks/subscribe/use-newer-api-version} configured in your app} determines the API version for webhook events. You can't specify it per subscription.

Building an app? If you only use app-specific webhooks, you won't need this. App-specific webhook subscriptions specified in your [shopify.app.toml] may be easier. They are automatically kept up to date by Shopify & require less maintenance. Please read {{:https://shopify.dev/docs/apps/build/webhooks/subscribe} About managing webhook subscriptions}.

{ul
 {- [topic]: The type of event that triggers the webhook.}
 {- [webhook_subscription]: Specifies the input fields for a webhook subscription.}} *)
let webhook_subscription_create ~topic
    ~(webhook_subscription : Types.webhook_subscription_input)
    (sel : ('a, Types.webhook_subscription_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "webhookSubscriptionCreate" "WebhookSubscriptionCreatePayload"
    Field.named
    ~args:
      [
        Field.arg "topic" "WebhookSubscriptionTopic!"
          Webhook_subscription_topic.jsont topic;
        Field.arg "webhookSubscription" "WebhookSubscriptionInput!" Input.jsont
          webhook_subscription;
      ]
    sel

(** Deletes a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/WebhookSubscription} [WebhookSubscription]} and stops all future webhooks to its endpoint. Returns the deleted subscription's ID for confirmation.

Building an app? If you only use app-specific webhooks, you won't need this. App-specific webhook subscriptions specified in your [shopify.app.toml] may be easier. They are automatically kept up to date by Shopify & require less maintenance. Please read {{:https://shopify.dev/docs/apps/build/webhooks/subscribe} About managing webhook subscriptions}.

{ul
 {- [id]: The ID of the webhook subscription to delete.}} *)
let webhook_subscription_delete ~id
    (sel : ('a, Types.webhook_subscription_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "webhookSubscriptionDelete" "WebhookSubscriptionDeletePayload"
    Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Updates a webhook subscription's configuration. Modify the endpoint URL, event filters, included fields, or metafield namespaces without recreating the subscription.

The mutation accepts a {{:https://shopify.dev/docs/api/admin-graphql/latest/input-objects/WebhookSubscriptionInput} [WebhookSubscriptionInput]} that specifies the new configuration. You can switch between endpoint types (HTTP, Pub/Sub, EventBridge) by providing a different URI format. Updates apply atomically without interrupting webhook delivery.

Building an app? If you only use app-specific webhooks, you won't need this. App-specific webhook subscriptions specified in your [shopify.app.toml] may be easier. They are automatically kept up to date by Shopify & require less maintenance. Please read {{:https://shopify.dev/docs/apps/build/webhooks/subscribe} About managing webhook subscriptions}.

{ul
 {- [id]: The ID of the webhook subscription to update.}
 {- [webhook_subscription]: Specifies the input fields for a webhook subscription.}} *)
let webhook_subscription_update ~id
    ~(webhook_subscription : Types.webhook_subscription_input)
    (sel : ('a, Types.webhook_subscription_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "webhookSubscriptionUpdate" "WebhookSubscriptionUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "id" "ID!" Id.jsont id;
        Field.arg "webhookSubscription" "WebhookSubscriptionInput!" Input.jsont
          webhook_subscription;
      ]
    sel
