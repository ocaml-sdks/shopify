(** The root of queries, [QueryRoot].

The schema's entry-point for queries. This acts as the public, top-level API from which all queries must start. *)

open Graphql_select
include Graphql_select.Query

(** Returns a [BulkOperation] resource by ID.

{ul
 {- [id]: The ID of the [BulkOperation] to return.}} *)
let bulk_operation ~id (sel : ('a, Types.bulk_operation) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "bulkOperation" "BulkOperation" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Retrieves a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Collection} collection} by its ID. A collection represents a grouping of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} products} that merchants can display and sell as a group in their {{:https://shopify.dev/docs/apps/build/online-store} online store} and other {{:https://shopify.dev/docs/apps/build/sales-channels} sales channels}.

Use the [collection] query when you need to:

{ul
{- Manage collection publishing across sales channels}
{- Access collection metadata and SEO information}
{- Work with collection conditions and product relationships}}

A collection determines which products it includes through conditions that automatically include products that match, and through manual selections of individual products. Each collection has associated metadata including title, description, handle, image, and {{:https://shopify.dev/docs/apps/build/custom-data/metafields} metafields}.

{ul
 {- [id]: The ID of the [Collection] to return.}} *)
let collection ~id (sel : ('a, Types.collection) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "collection" "Collection" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Retrieves a list of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Collection} collections} in a store. Collections are groups of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} products} that merchants can organize for display in their {{:https://shopify.dev/docs/apps/build/online-store} online store} and other {{:https://shopify.dev/docs/apps/build/sales-channels} sales channels}. For example, an athletics store might create different collections for running attire, shoes, and accessories.

Use the [collections] query when you need to:

{ul
{- Build a browsing interface for a store's product groupings.}
{- Create collection searching, sorting, and filtering experiences (for example, by title, type, or published status).}
{- Sync collection data with external systems.}}

The [collections] query supports {{:https://shopify.dev/docs/api/usage/pagination-graphql} pagination} for large catalogs and {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/collections#arguments-savedSearchId} saved searches} for frequently used collection queries.

The [collections] query returns collections with their associated metadata, including:

{ul
{- Basic collection information (title, description, handle, and type)}
{- Collection image and SEO metadata}
{- Product count and product relationships}
{- Collection rules or conditions}
{- Publishing status and publication details}
{- Metafields and custom attributes}}

Learn more about {{:https://shopify.dev/docs/apps/build/custom-data/metafields/use-metafield-capabilities} using metafields with collection conditions}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | collection_type | string | | - [custom]<br/> - [smart] | | created_at | time | Filter by creation date and time. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | handle | string | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | product_id | id | Filter by collections containing a product by its ID. | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_at | time | Filter by the date and time when the collection was published to the Online Store. | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | title | string | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of a {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch#field-id} saved search}. The search’s query string is used as the query argument.}} *)
let collections ?first ?after ?last ?before ?reverse ?sort_key ?query
    ?saved_search_id (sel : ('a, Types.collection_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "collections" "CollectionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "CollectionSortKeys" Collection_sort_keys.jsont
          sort_key;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "savedSearchId" "ID" Id.jsont saved_search_id;
      ]
    sel

(** Returns a [Customer] resource by ID.

{ul
 {- [id]: The ID of the [Customer] to return.}} *)
let customer ~id (sel : ('a, Types.customer) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "customer" "Customer" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Returns a list of {{:https://shopify.dev/api/admin-graphql/latest/objects/Customer} customers} in your Shopify store, including key information such as name, email, location, and purchase history. Use this query to segment your audience, personalize marketing campaigns, or analyze customer behavior by applying filters based on location, order history, marketing preferences and tags. The [customers] query supports {{:https://shopify.dev/api/usage/pagination-graphql} pagination} and {{:https://shopify.dev/api/admin-graphql/latest/enums/CustomerSortKeys} sorting}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | accepts_marketing | boolean | Filter by whether a customer has consented to receive marketing material. | | | - [accepts_marketing:true] | | country | string | Filter by the country associated with the customer's address. Use either the country name or the two-letter country code. | | | - [country:Canada]<br/> - [country:JP] | | customer_date | time | Filter by the date and time when the customer record was created. This query parameter filters by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer#field-createdAt} [createdAt]} field. | | | - [customer_date:'2024-03-15T14:30:00Z']<br/> - [customer_date: >='2024-01-01'] | | email | string | The customer's email address, used to communicate information about orders and for the purposes of email marketing campaigns. You can use a wildcard value to filter the query by customers who have an email address specified. Please note that {e email} is a tokenized field: To retrieve exact matches, quote the email address ({e phrase query}) as described in {{:https://shopify.dev/docs/api/usage/search-syntax} Shopify API search syntax}. | | | - [email:gmail.com]<br/> - [email:"bo.wang@example.com"]<br/> - [email:*] | | first_name | string | Filter by the customer's first name. | | | - [first_name:Jane] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | last_abandoned_order_date | time | Filter by the date and time of the customer's most recent abandoned checkout. An abandoned checkout occurs when a customer adds items to their cart, begins the checkout process, but leaves the site without completing their purchase. | | | - [last_abandoned_order_date:'2024-04-01T10:00:00Z']<br/> - [last_abandoned_order_date: >='2024-01-01'] | | last_name | string | Filter by the customer's last name. | | | - [last_name:Reeves] | | order_date | time | Filter by the date and time that the order was placed by the customer. Use this query filter to check if a customer has placed at least one order within a specified date range. | | | - [order_date:'2024-02-20T00:00:00Z']<br/> - [order_date: >='2024-01-01']<br/> - [order_date:'2024-01-01..2024-03-31'] | | orders_count | integer | Filter by the total number of orders a customer has placed. | | | - [orders_count:5] | | phone | string | The phone number of the customer, used to communicate information about orders and for the purposes of SMS marketing campaigns. You can use a wildcard value to filter the query by customers who have a phone number specified. | | | - [phone:+18005550100]<br/> - [phone:*] | | state | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer#field-state} state} of the customer's account with the shop. | | | - [state:ENABLED]<br/> - [state:INVITED]<br/> - [state:DISABLED]<br/> - [state:DECLINED] | | tag | string | Filter by the tags that are associated with the customer. This query parameter accepts multiple tags separated by commas. | | | - [tag:'VIP']<br/> - [tag:'Wholesale,Repeat'] | | tag_not | string | Filter by the tags that aren't associated with the customer. This query parameter accepts multiple tags separated by commas. | | | - [tag_not:'Prospect']<br/> - [tag_not:'Test,Internal'] | | total_spent | float | Filter by the total amount of money a customer has spent across all orders. | | | - [total_spent:100.50]<br/> - [total_spent:50.00]<br/> - [total_spent:>100.50]<br/> - [total_spent:>50.00] | | updated_at | time | The date and time, matching a whole day, when the customer's information was last updated. | | | - [updated_at:'2024-01-01T00:00:00Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let customers ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.customer_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "customers" "CustomerConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "CustomerSortKeys" Customer_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** The number of customers. Limited to a maximum of 10000 by default.

{ul
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | created_at | time | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [limit]: The upper bound on count value before returning a result. Use [null] to have no limit.}} *)
let customers_count ?query ?limit (sel : ('a, Types.count) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "customersCount" "Count" Field.named
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "limit" "Int" Scalar.small_int limit;
      ]
    sel

(** Retrieves a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Fulfillment} [Fulfillment]} by its ID. A fulfillment is a record that the merchant has completed their work required for one or more line items in an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]}. It includes tracking information, {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/LineItem} [LineItem]} objects, and the status of the fulfillment.

Use this query to track the progress of shipped items, view tracking details, or check {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentEvent} fulfillment events} for example when a package is out for delivery or delivered.

{ul
 {- [id]: The ID of the Fulfillment to return.}} *)
let fulfillment ~id (sel : ('a, Types.fulfillment) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "fulfillment" "Fulfillment" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Returns a [FulfillmentOrder] resource by ID.

{ul
 {- [id]: The ID of the [FulfillmentOrder] to return.}} *)
let fulfillment_order ~id (sel : ('a, Types.fulfillment_order) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "fulfillmentOrder" "FulfillmentOrder" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** The paginated list of all fulfillment orders. The returned fulfillment orders are filtered according to the {{:https://shopify.dev/api/admin-graphql/latest/objects/fulfillmentorder#api-access-scopes} fulfillment order access scopes} granted to the app.

Use this query to retrieve fulfillment orders assigned to merchant-managed locations, third-party fulfillment service locations, or all kinds of locations together.

For fetching only the fulfillment orders assigned to the app's locations, use the {{:https://shopify.dev/api/admin-graphql/2024-07/objects/queryroot#connection-assignedfulfillmentorders} assignedFulfillmentOrders} connection.

{ul
 {- [include_closed]: Whether to include closed fulfillment orders.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | assigned_location_id | id | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | status | string | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let fulfillment_orders ?include_closed ?first ?after ?last ?before ?reverse
    ?sort_key ?query
    (sel : ('a, Types.fulfillment_order_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "fulfillmentOrders" "FulfillmentOrderConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "includeClosed" "Boolean" Jsont.bool include_closed;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "FulfillmentOrderSortKeys"
          Fulfillment_order_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Retrieves an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem} inventory item} by its ID. An inventory item represents the inventory for a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variant}, and holds the stock keeping unit (SKU), whether quantities are tracked, shipping requirements, and customs information.

Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem#field-InventoryItem.fields.inventoryLevels} [inventoryLevels]} field to get the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryLevel} inventory level} for each location that stocks the item, and the level's {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryLevel#field-InventoryLevel.fields.quantities} [quantities]} field to read its inventory quantities by name.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states#inventory-object-relationships} inventory object relationships}.

{ul
 {- [id]: The ID of the [InventoryItem] to return.}} *)
let inventory_item ~id (sel : ('a, Types.inventory_item) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "inventoryItem" "InventoryItem" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Returns a list of inventory items.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | created_at | time | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | sku | string | Filter by the inventory item {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem#field-sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:XYZ-12345] | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let inventory_items ?first ?after ?last ?before ?reverse ?query
    (sel : ('a, Types.inventory_item_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "inventoryItems" "InventoryItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Retrieves an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryLevel} inventory level} by its ID. An inventory level exists for an inventory item at each location that stocks it. Each inventory level has a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryLevel#field-InventoryLevel.fields.quantities} [quantities]} field to read the inventory quantity by name. Quantity names represent the {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps#inventory-states} inventory states} that merchants use to track inventory.

The {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem} [InventoryItem]} and {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} [Location]} objects each have an [inventoryLevels] field. Use it to find the ID of an inventory level.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states#inventory-object-relationships} inventory object relationships}.

{ul
 {- [id]: The ID of the [InventoryLevel] to return.}} *)
let inventory_level ~id (sel : ('a, Types.inventory_level) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "inventoryLevel" "InventoryLevel" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Retrieves a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location} [Location]} by its ID. Locations are physical places where merchants store inventory, such as warehouses, retail stores, or fulfillment centers.

Each location tracks inventory levels, fulfillment capabilities, and address information. Active locations can stock products and fulfill orders based on their configuration settings.

{ul
 {- [id]: The ID of the location to return. If no ID is provided, the primary location of the Shop is returned.}} *)
let location ?id (sel : ('a, Types.location) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "location" "Location" Field.named
    ~args:[ Field.opt "id" "ID" Id.jsont id ]
    sel

(** A paginated list of inventory locations where merchants can stock {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} [Product]} items and fulfill {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]} items.

Returns only active locations by default. Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/locations#arguments-includeInactive} [includeInactive]} argument to retrieve deactivated locations that can no longer stock inventory or fulfill orders. Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/locations#arguments-includeLegacy} [includeLegacy]} argument to include locations that {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentService} [FulfillmentService]} apps manage. Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/locations#arguments-query} [query]} argument to filter by location attributes like name, address, and whether local pickup is enabled.

{ul
 {- [include_legacy]: Whether to include the legacy locations of fulfillment services.}
 {- [include_inactive]: Whether to include the locations that are deactivated.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | active | string | | address1 | string | | address2 | string | | city | string | | country | string | | created_at | time | | geolocated | boolean | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | legacy | boolean | | location_id | id | | name | string | | pickup_in_store | string | | - [enabled]<br/> - [disabled] | | province | string | | zip | string | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let locations ?include_legacy ?include_inactive ?first ?after ?last ?before
    ?reverse ?sort_key ?query
    (sel : ('a, Types.location_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "locations" "LocationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "includeLegacy" "Boolean" Jsont.bool include_legacy;
        Field.opt "includeInactive" "Boolean" Jsont.bool include_inactive;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "LocationSortKeys" Location_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Returns a list of metafield definitions.

{ul
 {- [key]: Filter metafield definition by key.}
 {- [namespace]: Filter metafield definition by namespace.}
 {- [owner_type]: Filter the metafield definition by the specific owner type.}
 {- [pinned_status]: Filter the metafield definition by the pinned status.}
 {- [constraint_subtype]: Filter metafield definitions based on whether they apply to a given resource subtype.}
 {- [constraint_status]: Filter metafield definitions based on whether they are constrained.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | created_at | time | Filter by the date and time when the metafield definition was created. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | key | string | Filter by the metafield definition {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MetafieldDefinition#field-key} [key]} field. | | | - [key:some-key] | | namespace | string | Filter by the metafield definition {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MetafieldDefinition#field-namespace} [namespace]} field. | | | - [namespace:some-namespace] | | owner_type | string | Filter by the metafield definition {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MetafieldDefinition#field-ownertype} [ownerType]} field. | | | - [owner_type:PRODUCT] | | type | string | Filter by the metafield definition {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MetafieldDefinition#field-type} [type]} field. | | | - [type:single_line_text_field] | | updated_at | time | Filter by the date and time when the metafield definition was last updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let metafield_definitions ?key ?namespace ~owner_type ?pinned_status
    ?constraint_subtype ?constraint_status ?first ?after ?last ?before ?reverse
    ?sort_key ?query
    (sel : ('a, Types.metafield_definition_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "metafieldDefinitions" "MetafieldDefinitionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "key" "String" Jsont.string key;
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "ownerType" "MetafieldOwnerType!" Metafield_owner_type.jsont
          owner_type;
        Field.opt "pinnedStatus" "MetafieldDefinitionPinnedStatus"
          Metafield_definition_pinned_status.jsont pinned_status;
        Field.opt "constraintSubtype"
          "MetafieldDefinitionConstraintSubtypeIdentifier" Input.jsont
          (constraint_subtype
            : Types.metafield_definition_constraint_subtype_identifier option);
        Field.opt "constraintStatus" "MetafieldDefinitionConstraintStatus"
          Metafield_definition_constraint_status.jsont constraint_status;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "MetafieldDefinitionSortKeys"
          Metafield_definition_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Returns a specific node (any object that implements the {{:https://shopify.dev/api/admin-graphql/latest/interfaces/Node} Node} interface) by ID, in accordance with the {{:https://relay.dev/docs/guides/graphql-server-specification/#object-identification} Relay specification}. This field is commonly used for refetching an object.

{ul
 {- [id]: The ID of the [Node] to return.}} *)
let node ~id (sel : ('a, Types.node) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "node" "Node" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Returns the list of nodes (any objects that implement the {{:https://shopify.dev/api/admin-graphql/latest/interfaces/Node} Node} interface) with the given IDs, in accordance with the {{:https://relay.dev/docs/guides/graphql-server-specification/#object-identification} Relay specification}.

{ul
 {- [ids]: The IDs of the Nodes to return.}} *)
let nodes ~ids (sel : ('a, Types.node) Selection.t) :
    ('a option list, Types.query) Selection.t =
  Field.obj "nodes" "Node"
    Field.(non_null (list named))
    ~args:[ Field.arg "ids" "[ID!]!" (Jsont.list Id.jsont) ids ]
    sel

(** The [order] query retrieves an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/order} order} by its ID. This query provides access to comprehensive order information such as customer details, line items, financial data, and fulfillment status.

Use the [order] query to retrieve information associated with the following processes:

{ul
{- {{:https://shopify.dev/docs/apps/build/orders-fulfillment/order-management-apps} Order management and fulfillment}}
{- {{:https://help.shopify.com/manual/finance} Financial reporting}}
{- {{:https://help.shopify.com/manual/reports-and-analytics/shopify-reports/report-types/default-reports/customers-reports} Customer purchase history} and {{:https://shopify.dev/docs/apps/launch/billing/view-charges-earnings#transaction-data-through-the-graphql-admin-api} transaction analysis}}
{- {{:https://shopify.dev/docs/apps/build/checkout/delivery-shipping} Shipping} and {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps} inventory management}}}

You can only retrieve the last 60 days worth of orders from a store by default. If you want to access older orders, then you need to {{:https://shopify.dev/docs/api/usage/access-scopes#orders-permissions} request access to all orders}.

For large order datasets, consider using {{:https://shopify.dev/docs/api/usage/bulk-operations/queries} bulk operations}. Bulk operations handle pagination automatically and allow you to retrieve data asynchronously without being constrained by API rate limits. Learn more about {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/ordercreate} creating orders} and {{:https://shopify.dev/docs/apps/build/orders-fulfillment} building order management apps}.

{ul
 {- [id]: The ID of the [Order] to return.}} *)
let order ~id (sel : ('a, Types.order) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "order" "Order" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Returns a list of {{:https://shopify.dev/api/admin-graphql/latest/objects/Order} orders} placed in the store, including data such as order status, customer, and line item details. Use the [orders] query to build reports, analyze sales performance, or automate fulfillment workflows. The [orders] query supports {{:https://shopify.dev/docs/api/usage/pagination-graphql} pagination}, {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/orders#arguments-sortKey} sorting}, and {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/orders#arguments-query} filtering}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | cart_token | string | Filter by the cart token's unique value to track abandoned cart conversions or troubleshoot checkout issues. The token references the cart that's associated with an order. | | | - [cart_token:abc123] | | channel | string | Filter by the order attribution {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderAttribution#field-OrderAttribution.fields.handle} [handle]} ([Order.attribution.handle]) field. The legacy channel information {{:https://shopify.dev/api/admin-graphql/latest/objects/ChannelInformation#field-ChannelInformation.fields.channelDefinition.handle} [handle]} ([ChannelInformation.channelDefinition.handle]) field is deprecated but remains supported during the deprecation period. | | | - [channel:web]<br/> - [channel:web,pos] | | channel_id | id | Filter by the channel {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.id} [id]} field. | | | - [channel_id:123] | | chargeback_status | string | Filter by the order's chargeback status. A chargeback occurs when a customer questions the legitimacy of a charge with their financial institution. | - [accepted]<br/> - [charge_refunded]<br/> - [lost]<br/> - [needs_response]<br/> - [prevented]<br/> - [under_review]<br/> - [won] | | - [chargeback_status:accepted] | | checkout_token | string | Filter by the checkout token's unique value to analyze conversion funnels or resolve payment issues. The checkout token's value references the checkout that's associated with an order. | | | - [checkout_token:abc123] | | confirmation_number | string | Filter by the randomly generated alpha-numeric identifier for an order that can be displayed to the customer instead of the sequential order name. This value isn't guaranteed to be unique. | | | - [confirmation_number:ABC123] | | created_at | time | Filter by the date and time when the order was created in Shopify's system. | | | - [created_at:'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | credit_card_last4 | string | Filter by the last four digits of the payment card that was used to pay for the order. This filter matches only the last four digits of the card for heightened security. | | | - [credit_card_last4:1234] | | current_total_price | float | Filter by the current total price of the order in the shop currency, including any returns/refunds/removals. This filter supports both exact values and ranges. | | | - [current_total_price:10]<br/> - [current_total_price:>=5.00 current_total_price:<=20.99] | | customer_id | id | Filter orders by the customer {{:https://shopify.dev/api/admin-graphql/latest/objects/Customer#field-Customer.fields.id} [id]} field. | | | - [customer_id:123] | | delivery_method | string | Filter by the delivery {{:https://shopify.dev/api/admin-graphql/2024-07/objects/DeliveryMethod#field-DeliveryMethod.fields.methodType} [methodType]} field. | - [shipping]<br/> - [pick-up]<br/> - [retail]<br/> - [local]<br/> - [pickup-point]<br/> - [none] | | - [delivery_method:shipping] | | discount_code | string | Filter by the case-insensitive discount code that was applied to the order at checkout. Limited to the first discount code used on an order. Maximum characters: 255. | | | - [discount_code:ABC123] | | email | string | Filter by the email address that's associated with the order to provide customer support or analyze purchasing patterns. | | | - [email:example@shopify.com] | | financial_status | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFinancialStatus} [displayFinancialStatus]} field. | - [paid]<br/> - [pending]<br/> - [authorized]<br/> - [partially_paid]<br/> - [partially_refunded]<br/> - [refunded]<br/> - [voided]<br/> - [expired] | | - [financial_status:authorized] | | fraud_protection_level | string | Filter by the level of fraud protection that's applied to the order. Use this filter to manage risk or handle disputes. | - [fully_protected]<br/> - [partially_protected]<br/> - [not_protected]<br/> - [pending]<br/> - [not_eligible]<br/> - [not_available] | | - [fraud_protection_level:fully_protected] | | fulfillment_location_id | id | Filter by the fulfillment location {{:https://shopify.dev/api/admin-graphql/latest/objects/Fulfillment#field-Fulfillment.fields.location.id} [id]} ([Fulfillment.location.id]) field. | | | - [fulfillment_location_id:123] | | fulfillment_status | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFulfillmentStatus} [displayFulfillmentStatus]} field to prioritize shipments or monitor order processing. | - [unshipped]<br/> - [shipped]<br/> - [fulfilled]<br/> - [partial]<br/> - [scheduled]<br/> - [on_hold]<br/> - [unfulfilled]<br/> - [request_declined] | | - [fulfillment_status:fulfilled] | | gateway | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.paymentGatewayNames} [paymentGatewayNames]} field. Use this filter to find orders that were processed through specific payment providers like Shopify Payments, PayPal, or other custom payment gateways. | | | - [gateway:shopify_payments] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | location_id | id | Filter by the location {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location#field-Location.fields.id} [id]} that's associated with the order to view and manage orders for specific locations. For POS orders, locations must be defined in the Shopify admin under {b Settings} > {b Locations}. If no ID is provided, then the primary location of the shop is returned. | | | - [location_id:123] | | metafields.\{namespace\}.\{key\} | mixed | Filters resources by metafield value. Format: [metafields.{namespace}.{key}:{value}]. Learn more about {{:https://shopify.dev/apps/build/custom-data/metafields/query-by-metafield-value} querying by metafield value}. | | | - [metafields.custom.on_sale:true]<br/> - [metafields.product.material:"gid://shopify/Metaobject/43458085"] | | name | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-name} [name]} field. | | | - [name:1001-A] | | payment_id | string | Filter by the payment ID that's associated with the order to reconcile financial records or troubleshoot payment issues. | | | - [payment_id:abc123] | | payment_provider_id | id | Filter by the ID of the payment provider that's associated with the order to manage payment methods or troubleshoot transactions. | | | - [payment_provider_id:123] | | po_number | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.poNumber} [poNumber]} field. | | | - [po_number:P01001] | | processed_at | time | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.processedAt} [processedAt]} field. | | | - [processed_at:'2021-01-01T00:00:00Z'] | | reference_location_id | id | Filter by the ID of a location that's associated with the order, such as locations from fulfillments, refunds, or the shop's primary location. | | | - [reference_location_id:123] | | requested_order_edit_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayRequestedEditStatus} [displayRequestedEditStatus]} to track which orders have buyer-initiated requested order edits pending merchant action. | - [none]<br/> - [requested]<br/> - [resolved]<br/> - [declined] | | - [requested_order_edit_status:requested] | | return_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.returnStatus} [returnStatus]} to monitor returns processing and track which orders have active returns. | - [return_requested]<br/> - [in_progress]<br/> - [inspection_complete]<br/> - [returned]<br/> - [return_failed]<br/> - [no_return] | | - [return_status:in_progress] | | risk_level | string | Filter by the order risk assessment {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderRiskAssessment#field-OrderRiskAssessment.fields.riskLevel} [riskLevel]} field. | - [high]<br/> - [medium]<br/> - [low]<br/> - [none]<br/> - [pending] | | - [risk_level:high] | | sales_channel | string | Filter by the {{:https://shopify.dev/docs/apps/build/sales-channels} sales channel} where the order was made to analyze performance or manage fulfillment processes. | | | - [sales_channel: some_sales_channel] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-ProductVariant.fields.sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:ABC123] | | source_identifier | string | Filter by the ID of the order placed on the originating platform, such as a unique POS or third-party identifier. This value doesn't correspond to the Shopify ID that's generated from a completed draft order. | | | - [source_identifier:1234-12-1000] | | source_name | string | Filter by the platform where the order was placed to distinguish between web orders, POS sales, draft orders, or third-party channels. Use this filter to analyze sales performance across different ordering methods. | | | - [source_name:web]<br/> - [source_name:shopify_draft_order] | | status | string | Filter by the order's status to manage workflows or analyze the order lifecycle. | - [open]<br/> - [closed]<br/> - [cancelled]<br/> - [not_closed] | | - [status:open] | | subtotal_line_items_quantity | string | Filter by the total number of items across all line items in an order. This filter supports both exact values and ranges, and is useful for identifying bulk orders or analyzing purchase volume patterns. | | | - [subtotal_line_items_quantity:10]<br/> - [subtotal_line_items_quantity:5..20] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | test | boolean | Filter by test orders. Test orders are made using the {{:https://help.shopify.com/manual/checkout-settings/test-orders/payments-test-mode#bogus-gateway} Shopify Bogus Gateway} or a payment provider with test mode enabled. | | | - [test:true] | | total_weight | string | Filter by the order weight. This filter supports both exact values and ranges, and is to be used to filter orders by the total weight of all items (excluding packaging). It takes a unit of measurement as a suffix. It accepts the following units: g, kg, lb, oz. | | | - [total_weight:10.5kg]<br/> - [total_weight:>=5g total_weight:<=20g]<br/> - [total_weight:.5 lb] | | updated_at | time | Filter by the date and time when the order was last updated in Shopify's system. | | | - [updated_at:'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of a {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch#field-id} saved search}. The search’s query string is used as the query argument.}} *)
let orders ?first ?after ?last ?before ?reverse ?sort_key ?query
    ?saved_search_id (sel : ('a, Types.order_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "orders" "OrderConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "OrderSortKeys" Order_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "savedSearchId" "ID" Id.jsont saved_search_id;
      ]
    sel

(** Returns the number of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} orders} in the shop. You can filter orders using {{:https://shopify.dev/docs/api/usage/search-syntax} search syntax} or a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/SavedSearch} [SavedSearch]}, and set a maximum count limit to control query performance.

Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/ordersCount#arguments-query} [query]} argument to filter the count by criteria like order status, financial state, or fulfillment status. The response includes both the count value and its precision, indicating whether the count is exact or an estimate.

Note: The count is limited to 10,000 orders by default. Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/ordersCount#arguments-limit} [limit]} argument to adjust this value, or pass [null] for no limit. Limited to a maximum of 10000 by default.

{ul
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | cart_token | string | Filter by the cart token's unique value to track abandoned cart conversions or troubleshoot checkout issues. The token references the cart that's associated with an order. | | | - [cart_token:abc123] | | channel | string | Filter by the order attribution {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderAttribution#field-OrderAttribution.fields.handle} [handle]} ([Order.attribution.handle]) field. The legacy channel information {{:https://shopify.dev/api/admin-graphql/latest/objects/ChannelInformation#field-ChannelInformation.fields.channelDefinition.handle} [handle]} ([ChannelInformation.channelDefinition.handle]) field is deprecated but remains supported during the deprecation period. | | | - [channel:web]<br/> - [channel:web,pos] | | channel_id | id | Filter by the channel {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.id} [id]} field. | | | - [channel_id:123] | | chargeback_status | string | Filter by the order's chargeback status. A chargeback occurs when a customer questions the legitimacy of a charge with their financial institution. | - [accepted]<br/> - [charge_refunded]<br/> - [lost]<br/> - [needs_response]<br/> - [prevented]<br/> - [under_review]<br/> - [won] | | - [chargeback_status:accepted] | | checkout_token | string | Filter by the checkout token's unique value to analyze conversion funnels or resolve payment issues. The checkout token's value references the checkout that's associated with an order. | | | - [checkout_token:abc123] | | confirmation_number | string | Filter by the randomly generated alpha-numeric identifier for an order that can be displayed to the customer instead of the sequential order name. This value isn't guaranteed to be unique. | | | - [confirmation_number:ABC123] | | created_at | time | Filter by the date and time when the order was created in Shopify's system. | | | - [created_at:'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | credit_card_last4 | string | Filter by the last four digits of the payment card that was used to pay for the order. This filter matches only the last four digits of the card for heightened security. | | | - [credit_card_last4:1234] | | current_total_price | float | Filter by the current total price of the order in the shop currency, including any returns/refunds/removals. This filter supports both exact values and ranges. | | | - [current_total_price:10]<br/> - [current_total_price:>=5.00 current_total_price:<=20.99] | | customer_id | id | Filter orders by the customer {{:https://shopify.dev/api/admin-graphql/latest/objects/Customer#field-Customer.fields.id} [id]} field. | | | - [customer_id:123] | | delivery_method | string | Filter by the delivery {{:https://shopify.dev/api/admin-graphql/2024-07/objects/DeliveryMethod#field-DeliveryMethod.fields.methodType} [methodType]} field. | - [shipping]<br/> - [pick-up]<br/> - [retail]<br/> - [local]<br/> - [pickup-point]<br/> - [none] | | - [delivery_method:shipping] | | discount_code | string | Filter by the case-insensitive discount code that was applied to the order at checkout. Limited to the first discount code used on an order. Maximum characters: 255. | | | - [discount_code:ABC123] | | email | string | Filter by the email address that's associated with the order to provide customer support or analyze purchasing patterns. | | | - [email:example@shopify.com] | | financial_status | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFinancialStatus} [displayFinancialStatus]} field. | - [paid]<br/> - [pending]<br/> - [authorized]<br/> - [partially_paid]<br/> - [partially_refunded]<br/> - [refunded]<br/> - [voided]<br/> - [expired] | | - [financial_status:authorized] | | fraud_protection_level | string | Filter by the level of fraud protection that's applied to the order. Use this filter to manage risk or handle disputes. | - [fully_protected]<br/> - [partially_protected]<br/> - [not_protected]<br/> - [pending]<br/> - [not_eligible]<br/> - [not_available] | | - [fraud_protection_level:fully_protected] | | fulfillment_location_id | id | Filter by the fulfillment location {{:https://shopify.dev/api/admin-graphql/latest/objects/Fulfillment#field-Fulfillment.fields.location.id} [id]} ([Fulfillment.location.id]) field. | | | - [fulfillment_location_id:123] | | fulfillment_status | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFulfillmentStatus} [displayFulfillmentStatus]} field to prioritize shipments or monitor order processing. | - [unshipped]<br/> - [shipped]<br/> - [fulfilled]<br/> - [partial]<br/> - [scheduled]<br/> - [on_hold]<br/> - [unfulfilled]<br/> - [request_declined] | | - [fulfillment_status:fulfilled] | | gateway | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.paymentGatewayNames} [paymentGatewayNames]} field. Use this filter to find orders that were processed through specific payment providers like Shopify Payments, PayPal, or other custom payment gateways. | | | - [gateway:shopify_payments] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | location_id | id | Filter by the location {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location#field-Location.fields.id} [id]} that's associated with the order to view and manage orders for specific locations. For POS orders, locations must be defined in the Shopify admin under {b Settings} > {b Locations}. If no ID is provided, then the primary location of the shop is returned. | | | - [location_id:123] | | metafields.\{namespace\}.\{key\} | mixed | Filters resources by metafield value. Format: [metafields.{namespace}.{key}:{value}]. Learn more about {{:https://shopify.dev/apps/build/custom-data/metafields/query-by-metafield-value} querying by metafield value}. | | | - [metafields.custom.on_sale:true]<br/> - [metafields.product.material:"gid://shopify/Metaobject/43458085"] | | name | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-name} [name]} field. | | | - [name:1001-A] | | payment_id | string | Filter by the payment ID that's associated with the order to reconcile financial records or troubleshoot payment issues. | | | - [payment_id:abc123] | | payment_provider_id | id | Filter by the ID of the payment provider that's associated with the order to manage payment methods or troubleshoot transactions. | | | - [payment_provider_id:123] | | po_number | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.poNumber} [poNumber]} field. | | | - [po_number:P01001] | | processed_at | time | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.processedAt} [processedAt]} field. | | | - [processed_at:'2021-01-01T00:00:00Z'] | | reference_location_id | id | Filter by the ID of a location that's associated with the order, such as locations from fulfillments, refunds, or the shop's primary location. | | | - [reference_location_id:123] | | requested_order_edit_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayRequestedEditStatus} [displayRequestedEditStatus]} to track which orders have buyer-initiated requested order edits pending merchant action. | - [none]<br/> - [requested]<br/> - [resolved]<br/> - [declined] | | - [requested_order_edit_status:requested] | | return_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.returnStatus} [returnStatus]} to monitor returns processing and track which orders have active returns. | - [return_requested]<br/> - [in_progress]<br/> - [inspection_complete]<br/> - [returned]<br/> - [return_failed]<br/> - [no_return] | | - [return_status:in_progress] | | risk_level | string | Filter by the order risk assessment {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderRiskAssessment#field-OrderRiskAssessment.fields.riskLevel} [riskLevel]} field. | - [high]<br/> - [medium]<br/> - [low]<br/> - [none]<br/> - [pending] | | - [risk_level:high] | | sales_channel | string | Filter by the {{:https://shopify.dev/docs/apps/build/sales-channels} sales channel} where the order was made to analyze performance or manage fulfillment processes. | | | - [sales_channel: some_sales_channel] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-ProductVariant.fields.sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:ABC123] | | source_identifier | string | Filter by the ID of the order placed on the originating platform, such as a unique POS or third-party identifier. This value doesn't correspond to the Shopify ID that's generated from a completed draft order. | | | - [source_identifier:1234-12-1000] | | source_name | string | Filter by the platform where the order was placed to distinguish between web orders, POS sales, draft orders, or third-party channels. Use this filter to analyze sales performance across different ordering methods. | | | - [source_name:web]<br/> - [source_name:shopify_draft_order] | | status | string | Filter by the order's status to manage workflows or analyze the order lifecycle. | - [open]<br/> - [closed]<br/> - [cancelled]<br/> - [not_closed] | | - [status:open] | | subtotal_line_items_quantity | string | Filter by the total number of items across all line items in an order. This filter supports both exact values and ranges, and is useful for identifying bulk orders or analyzing purchase volume patterns. | | | - [subtotal_line_items_quantity:10]<br/> - [subtotal_line_items_quantity:5..20] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | test | boolean | Filter by test orders. Test orders are made using the {{:https://help.shopify.com/manual/checkout-settings/test-orders/payments-test-mode#bogus-gateway} Shopify Bogus Gateway} or a payment provider with test mode enabled. | | | - [test:true] | | total_weight | string | Filter by the order weight. This filter supports both exact values and ranges, and is to be used to filter orders by the total weight of all items (excluding packaging). It takes a unit of measurement as a suffix. It accepts the following units: g, kg, lb, oz. | | | - [total_weight:10.5kg]<br/> - [total_weight:>=5g total_weight:<=20g]<br/> - [total_weight:.5 lb] | | updated_at | time | Filter by the date and time when the order was last updated in Shopify's system. | | | - [updated_at:'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of an existing saved search. The search’s query string is used as the query argument. Refer to the {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch} [SavedSearch]} object.}
 {- [limit]: The upper bound on count value before returning a result. Use [null] to have no limit.}} *)
let orders_count ?query ?saved_search_id ?limit
    (sel : ('a, Types.count) Selection.t) : ('a option, Types.query) Selection.t
    =
  Field.obj "ordersCount" "Count" Field.named
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "savedSearchId" "ID" Id.jsont saved_search_id;
        Field.opt "limit" "Int" Scalar.small_int limit;
      ]
    sel

(** Retrieves a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} product} by its ID. A product is an item that a merchant can sell in their store.

Use the [product] query when you need to:

{ul
{- Access essential product data (for example, title, description, price, images, SEO metadata, and metafields).}
{- Build product detail pages and manage inventory.}
{- Handle international sales with localized pricing and content.}
{- Manage product variants and product options.}}

Learn more about working with {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/product-model-components} Shopify's product model}.

{ul
 {- [id]: The ID of the [Product] to return.}} *)
let product ~id (sel : ('a, Types.product) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "product" "Product" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Return a product by an identifier.

{ul
 {- [identifier]: The identifier of the product.}} *)
let product_by_identifier ~(identifier : Types.product_identifier_input)
    (sel : ('a, Types.product) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "productByIdentifier" "Product" Field.named
    ~args:
      [
        Field.arg "identifier" "ProductIdentifierInput!" Input.jsont identifier;
      ]
    sel

(** Retrieves a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variant} by its ID.

A product variant is a specific version of a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} product} that comes in more than one {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOption} option}, such as size or color. For example, if a merchant sells t-shirts with options for size and color, then a small, blue t-shirt would be one product variant and a large, blue t-shirt would be another.

Use the [productVariant] query when you need to:

{ul
{- Access essential product variant data (for example, title, price, image, and metafields).}
{- Build product detail pages and manage inventory.}
{- Handle international sales with localized pricing and content.}
{- Manage product variants that are part of a bundle or selling plan.}}

Learn more about working with {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/product-model-components} Shopify's product model}.

{ul
 {- [id]: The ID of the [ProductVariant] to return.}} *)
let product_variant ~id (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "productVariant" "ProductVariant" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Retrieves a list of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variants} associated with a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} product}.

A product variant is a specific version of a product that comes in more than one {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOption} option}, such as size or color. For example, if a merchant sells t-shirts with options for size and color, then a small, blue t-shirt would be one product variant and a large, blue t-shirt would be another.

Use the [productVariants] query when you need to:

{ul
{- Search for product variants by attributes such as SKU, barcode, or inventory quantity.}
{- Filter product variants by attributes, such as whether they're gift cards or have custom metafields.}
{- Fetch product variants for bulk operations, such as updating prices or inventory.}
{- Preload data for product variants, such as inventory items, selected options, or associated products.}}

The [productVariants] query supports {{:https://shopify.dev/docs/api/usage/pagination-graphql} pagination} to handle large product catalogs and {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/productVariants#arguments-savedSearchId} saved searches} for frequently used product variant queries.

The [productVariants] query returns product variants with their associated metadata, including:

{ul
{- Basic product variant information (for example, title, SKU, barcode, price, and inventory)}
{- Media attachments (for example, images and videos)}
{- Associated products, selling plans, bundles, and metafields}}

Learn more about working with {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/product-model-components} Shopify's product model}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | barcode | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-barcode} [barcode]} field. | | | - [barcode:ABC-abc-123] | | collection | string | Filter by the {{:https://shopify.dev/api/admin-graphql/latest/objects/Collection#field-id} ID of the collection} that the product variant belongs to. | | | - [collection:465903092033] | | created_at | time | Filter by creation date and time. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | delivery_profile_id | id | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-deliveryprofile} delivery profile ID} ([ProductVariant.deliveryProfile.id]). | | | - [delivery_profile_id:108179161409] | | exclude_composite | boolean | Filter by product variants that aren't composites. | | | - [exclude_composite:true] | | exclude_variants_with_components | boolean | Filter by whether there are {{:https://shopify.dev/docs/apps/build/product-merchandising/bundles/add-product-fixed-bundle} components} that are associated with the product variants in a bundle. | | | - [exclude_variants_with_components:true] | | gift_card | boolean | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-isgiftcard} [isGiftCard]} field. | | | - [gift_card:true] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | inventory_quantity | integer | Filter by an aggregate of inventory across all locations where the product variant is stocked. | | | - [inventory_quantity:10] | | location_id | id | Filter by the {{:https://shopify.dev/api/admin-graphql/latest/objects/Location#field-id} location ID} for the product variant. | | | - [location_id:88511152449] | | managed | boolean | Filter by whether there is fulfillment service tracking associated with the product variants. | | | - [managed:true] | | managed_by | string | Filter by the fulfillment service that tracks the number of items in stock for the product variant. | | | - [managed_by:shopify] | | option1 | string | Filter by a custom property that a shop owner uses to define product variants. | | | - [option1:small] | | option2 | string | Filter by a custom property that a shop owner uses to define product variants. | | | - [option2:medium] | | option3 | string | Filter by a custom property that a shop owner uses to define product variants. | | | - [option3:large] | | product_id | id | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-id} [id]} field. | | | - [product_id:8474977763649] | | product_ids | string | Filter by a comma-separated list of product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-id} IDs}. | | | - [product_ids:8474977763649,8474977796417] | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | product_status | string | Filter by a comma-separated list of product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-status} statuses}. | | | - [product_status:ACTIVE,DRAFT] | | product_type | string | Filter by the product type that's associated with the product variants. | | | - [product_type:snowboard]<br/> - [product_type:snowboard,skis]<br/> - [product_type:snowboard OR product_type:skis] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | requires_components | boolean | Filter by whether the product variant can only be purchased with components. {{:https://shopify.dev/apps/build/product-merchandising/bundles#store-eligibility} Learn more}. | | | - [requires_components:true] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:XYZ-12345] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | taxable | boolean | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-taxable} [taxable]} field. | | | - [taxable:false] | | title | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-title} [title]} field. | | | - [title:ice] | | updated_at | time | Filter by date and time when the product variant was updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | | vendor | string | Filter by the origin or source of the product variant. Learn more about {{:https://help.shopify.com/manual/products/managing-vendor-info} vendors and managing vendor information}. | | | - [vendor:Snowdevil]<br/> - [vendor:Snowdevil,Icedevil]<br/> - [vendor:Snowdevil OR vendor:Icedevil] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of a {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch#field-id} saved search}. The search’s query string is used as the query argument.}} *)
let product_variants ?first ?after ?last ?before ?reverse ?sort_key ?query
    ?saved_search_id (sel : ('a, Types.product_variant_connection) Selection.t)
    : ('a, Types.query) Selection.t =
  Field.obj "productVariants" "ProductVariantConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ProductVariantSortKeys"
          Product_variant_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "savedSearchId" "ID" Id.jsont saved_search_id;
      ]
    sel

(** Retrieves a list of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} products} in a store. Products are the items that merchants can sell in their store.

Use the [products] query when you need to:

{ul
{- Build a browsing interface for a product catalog.}
{- Create product {{:https://shopify.dev/docs/api/usage/search-syntax} searching}, {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/products#arguments-sortKey} sorting}, and {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/products#arguments-query} filtering} experiences.}
{- Implement product recommendations.}
{- Sync product data with external systems.}}

The [products] query supports {{:https://shopify.dev/docs/api/usage/pagination-graphql} pagination} to handle large product catalogs and {{:https://shopify.dev/docs/api/admin-graphql/latest/queries/products#arguments-savedSearchId} saved searches} for frequently used product queries.

The [products] query returns products with their associated metadata, including:

{ul
{- Basic product information (for example, title, description, vendor, and type)}
{- Product options and product variants, with their prices and inventory}
{- Media attachments (for example, images and videos)}
{- SEO metadata}
{- Product categories and tags}
{- Product availability and publishing statuses}}

Learn more about working with {{:https://shopify.dev/docs/apps/build/graphql/migrate/new-product-model/product-model-components} Shopify's product model}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | barcode | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-barcode} [barcode]} field. | | | - [barcode:ABC-abc-1234] | | bundles | boolean | Filter by a {{:https://shopify.dev/docs/apps/build/product-merchandising/bundles} product bundle}. A product bundle is a set of two or more related products, which are commonly offered at a discount. | | | - [bundles:true] | | category_id | string | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-category} category ID} ([product.category.id]). A product category is the category of a product from {{:https://shopify.github.io/product-taxonomy/releases/unstable/?categoryId=sg-4-17-2-17} Shopify's Standard Product Taxonomy}. | | | - [category_id:sg-4-17-2-17] | | collection_id | id | Filter by the collection {{:https://shopify.dev/api/admin-graphql/latest/objects/Collection#field-id} [id]} field. | | | - [collection_id:108179161409] | | combined_listing_role | string | Filter by the role of the product in a {{:https://shopify.dev/apps/build/product-merchandising/combined-listings} combined listing}. | - [parent]<br/> - [child]<br/> - [no_role] | | - [combined_listing_role:parent] | | created_at | time | Filter by the date and time when the product was created. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | delivery_profile_id | id | Filter by the delivery profile {{:https://shopify.dev/api/admin-graphql/latest/objects/DeliveryProfile#field-id} [id]} field. | | | - [delivery_profile_id:108179161409] | | error_feedback | string | Filter by products with publishing errors. | | gift_card | boolean | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-isgiftcard} [isGiftCard]} field. | | | - [gift_card:true] | | handle | string | Filter by a comma-separated list of product {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-handle} handles}. | | | - [handle:the-minimal-snowboard] | | has_only_composites | boolean | Filter by products that have only composite variants. | | | - [has_only_composites:true] | | has_only_default_variant | boolean | Filter by products that have only a default variant. A default variant is the only variant if no other variants are specified. | | | - [has_only_default_variant:true] | | has_variant_with_components | boolean | Filter by products that have variants with associated components. | | | - [has_variant_with_components:true] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | inventory_total | integer | Filter by inventory count. | | | - [inventory_total:0]<br/> - [inventory_total:>150]<br/> - [inventory_total:>=200] | | is_price_reduced | boolean | Filter by products that have a reduced price. For more information, refer to the {{:https://shopify.dev/api/admin-graphql/latest/objects/CollectionRule} [CollectionRule]} object. | | | - [is_price_reduced:true] | | metafields.\{namespace\}.\{key\} | mixed | Filters resources by metafield value. Format: [metafields.{namespace}.{key}:{value}]. Learn more about {{:https://shopify.dev/apps/build/custom-data/metafields/query-by-metafield-value} querying by metafield value}. | | | - [metafields.custom.on_sale:true]<br/> - [metafields.product.material:"gid://shopify/Metaobject/43458085"] | | out_of_stock_somewhere | boolean | Filter by products that are out of stock in at least one location. | | | - [out_of_stock_somewhere:true] | | price | bigdecimal | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/Productvariant#field-price} [price]} field. | | | - [price:100.57] | | product_configuration_owner | string | Filter by the app {{:https://shopify.dev/api/admin-graphql/latest/objects/App#field-id} [id]} field. | | | - [product_configuration_owner:10001] | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | product_type | string | Filter by a comma-separated list of {{:https://help.shopify.com/manual/products/details/product-type} product types}. | | | - [product_type:snowboard] | | publication_ids | string | Filter by a comma-separated list of publication IDs that are associated with the product. | | | - [publication_ids:184111530305,184111694145] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_at | time | Filter by the date and time when the product was published to the online store and other sales channels. | | | - [published_at:>'2020-10-21T23:39:20Z']<br/> - [published_at:<now]<br/> - [published_at:<=2024] | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:XYZ-12345] | | status | string | Filter by a comma-separated list of statuses. You can use statuses to manage inventory. Shopify only displays products with an [ACTIVE] status in online stores, sales channels, and apps. | - [active]<br/> - [archived]<br/> - [draft]<br/> - [unlisted] | [active] | - [status:active,draft] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | title | string | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-title} [title]} field. | | | - [title:The Minimal Snowboard] | | tracks_inventory | boolean | Filter by products that have {{:https://help.shopify.com/manual/products/inventory/getting-started-with-inventory/set-up-inventory-tracking} inventory tracking} enabled. | | | - [tracks_inventory:true] | | updated_at | time | Filter by the date and time when the product was last updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<='2024'] | | variant_id | id | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-id} [id]} field. | | | - [variant_id:45779434701121] | | variant_title | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-title} [title]} field. | | | - [variant_title:'Special ski wax'] | | vendor | string | Filter by the origin or source of the product. Learn more about {{:https://help.shopify.com/manual/products/managing-vendor-info} vendors and managing vendor information}. | | | - [vendor:Snowdevil]<br/> - [vendor:Snowdevil OR vendor:Icedevil] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of a {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch#field-id} saved search}. The search’s query string is used as the query argument.}} *)
let products ?first ?after ?last ?before ?reverse ?sort_key ?query
    ?saved_search_id (sel : ('a, Types.product_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "products" "ProductConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ProductSortKeys" Product_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "savedSearchId" "ID" Id.jsont saved_search_id;
      ]
    sel

(** Count of products. Limited to a maximum of 10000 by default.

{ul
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | barcode | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-barcode} [barcode]} field. | | | - [barcode:ABC-abc-1234] | | bundles | boolean | Filter by a {{:https://shopify.dev/docs/apps/build/product-merchandising/bundles} product bundle}. A product bundle is a set of two or more related products, which are commonly offered at a discount. | | | - [bundles:true] | | category_id | string | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-category} category ID} ([product.category.id]). A product category is the category of a product from {{:https://shopify.github.io/product-taxonomy/releases/unstable/?categoryId=sg-4-17-2-17} Shopify's Standard Product Taxonomy}. | | | - [category_id:sg-4-17-2-17] | | collection_id | id | Filter by the collection {{:https://shopify.dev/api/admin-graphql/latest/objects/Collection#field-id} [id]} field. | | | - [collection_id:108179161409] | | combined_listing_role | string | Filter by the role of the product in a {{:https://shopify.dev/apps/build/product-merchandising/combined-listings} combined listing}. | - [parent]<br/> - [child]<br/> - [no_role] | | - [combined_listing_role:parent] | | created_at | time | Filter by the date and time when the product was created. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | delivery_profile_id | id | Filter by the delivery profile {{:https://shopify.dev/api/admin-graphql/latest/objects/DeliveryProfile#field-id} [id]} field. | | | - [delivery_profile_id:108179161409] | | error_feedback | string | Filter by products with publishing errors. | | gift_card | boolean | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-isgiftcard} [isGiftCard]} field. | | | - [gift_card:true] | | handle | string | Filter by a comma-separated list of product {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-handle} handles}. | | | - [handle:the-minimal-snowboard] | | has_only_composites | boolean | Filter by products that have only composite variants. | | | - [has_only_composites:true] | | has_only_default_variant | boolean | Filter by products that have only a default variant. A default variant is the only variant if no other variants are specified. | | | - [has_only_default_variant:true] | | has_variant_with_components | boolean | Filter by products that have variants with associated components. | | | - [has_variant_with_components:true] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | inventory_total | integer | Filter by inventory count. | | | - [inventory_total:0]<br/> - [inventory_total:>150]<br/> - [inventory_total:>=200] | | is_price_reduced | boolean | Filter by products that have a reduced price. For more information, refer to the {{:https://shopify.dev/api/admin-graphql/latest/objects/CollectionRule} [CollectionRule]} object. | | | - [is_price_reduced:true] | | metafields.\{namespace\}.\{key\} | mixed | Filters resources by metafield value. Format: [metafields.{namespace}.{key}:{value}]. Learn more about {{:https://shopify.dev/apps/build/custom-data/metafields/query-by-metafield-value} querying by metafield value}. | | | - [metafields.custom.on_sale:true]<br/> - [metafields.product.material:"gid://shopify/Metaobject/43458085"] | | out_of_stock_somewhere | boolean | Filter by products that are out of stock in at least one location. | | | - [out_of_stock_somewhere:true] | | price | bigdecimal | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/Productvariant#field-price} [price]} field. | | | - [price:100.57] | | product_configuration_owner | string | Filter by the app {{:https://shopify.dev/api/admin-graphql/latest/objects/App#field-id} [id]} field. | | | - [product_configuration_owner:10001] | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | product_type | string | Filter by a comma-separated list of {{:https://help.shopify.com/manual/products/details/product-type} product types}. | | | - [product_type:snowboard] | | publication_ids | string | Filter by a comma-separated list of publication IDs that are associated with the product. | | | - [publication_ids:184111530305,184111694145] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_at | time | Filter by the date and time when the product was published to the online store and other sales channels. | | | - [published_at:>'2020-10-21T23:39:20Z']<br/> - [published_at:<now]<br/> - [published_at:<=2024] | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:XYZ-12345] | | status | string | Filter by a comma-separated list of statuses. You can use statuses to manage inventory. Shopify only displays products with an [ACTIVE] status in online stores, sales channels, and apps. | - [active]<br/> - [archived]<br/> - [draft]<br/> - [unlisted] | [active] | - [status:active,draft] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | title | string | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-title} [title]} field. | | | - [title:The Minimal Snowboard] | | tracks_inventory | boolean | Filter by products that have {{:https://help.shopify.com/manual/products/inventory/getting-started-with-inventory/set-up-inventory-tracking} inventory tracking} enabled. | | | - [tracks_inventory:true] | | updated_at | time | Filter by the date and time when the product was last updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<='2024'] | | variant_id | id | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-id} [id]} field. | | | - [variant_id:45779434701121] | | variant_title | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-title} [title]} field. | | | - [variant_title:'Special ski wax'] | | vendor | string | Filter by the origin or source of the product. Learn more about {{:https://help.shopify.com/manual/products/managing-vendor-info} vendors and managing vendor information}. | | | - [vendor:Snowdevil]<br/> - [vendor:Snowdevil OR vendor:Icedevil] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of an existing saved search. The search’s query string is used as the query argument. Refer to the {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch} [SavedSearch]} object.}
 {- [limit]: The upper bound on count value before returning a result. Use [null] to have no limit.}} *)
let products_count ?query ?saved_search_id ?limit
    (sel : ('a, Types.count) Selection.t) : ('a option, Types.query) Selection.t
    =
  Field.obj "productsCount" "Count" Field.named
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "savedSearchId" "ID" Id.jsont saved_search_id;
        Field.opt "limit" "Int" Scalar.small_int limit;
      ]
    sel

(** Returns the Shop resource corresponding to the access token used in the request. The Shop resource contains business and store management settings for the shop. *)
let shop (sel : ('a, Types.shop) Selection.t) : ('a, Types.query) Selection.t =
  Field.obj "shop" "Shop" Field.(non_null named) sel

(** Returns a webhook subscription by ID.

Building an app? If you only use app-specific webhooks, you won't need this. App-specific webhook subscriptions specified in your [shopify.app.toml] may be easier. They are automatically kept up to date by Shopify & require less maintenance. Please read {{:https://shopify.dev/docs/apps/build/webhooks/subscribe} About managing webhook subscriptions}.

{ul
 {- [id]: The ID of the [WebhookSubscription] to return.}} *)
let webhook_subscription ~id
    (sel : ('a, Types.webhook_subscription) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "webhookSubscription" "WebhookSubscription" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Retrieves a paginated list of webhook subscriptions created using the API for the current app and shop.

Note: Returns only shop-scoped subscriptions, not app-scoped subscriptions configured in TOML files.

Subscription details include event topics, endpoint URIs, filtering rules, field inclusion settings, and metafield namespace permissions. Results support cursor-based pagination that you can filter by topic, format, or custom search criteria.

Building an app? If you only use app-specific webhooks, you won't need this. App-specific webhook subscriptions specified in your [shopify.app.toml] may be easier. They are automatically kept up to date by Shopify & require less maintenance. Please read {{:https://shopify.dev/docs/apps/build/webhooks/subscribe} About managing webhook subscriptions}.

{ul
 {- [uri]: URI to filter by. Supports an HTTPS URL, a Google Pub/Sub URI (pubsub://\{project-id\}:\{topic-id\}) or an Amazon EventBridge event source ARN.}
 {- [format]: Response format to filter by.}
 {- [topics]: List of webhook subscription topics to filter by.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | created_at | time | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let webhook_subscriptions ?uri ?format ?topics ?first ?after ?last ?before
    ?reverse ?sort_key ?query
    (sel : ('a, Types.webhook_subscription_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "webhookSubscriptions" "WebhookSubscriptionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "uri" "String" Jsont.string uri;
        Field.opt "format" "WebhookSubscriptionFormat"
          Webhook_subscription_format.jsont format;
        Field.opt "topics" "[WebhookSubscriptionTopic!]"
          (Jsont.list Webhook_subscription_topic.jsont)
          topics;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "WebhookSubscriptionSortKeys"
          Webhook_subscription_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** [collections] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | collection_type | string | | - [custom]<br/> - [smart] | | created_at | time | Filter by creation date and time. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | handle | string | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | product_id | id | Filter by collections containing a product by its ID. | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_at | time | Filter by the date and time when the collection was published to the Online Store. | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | title | string | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of a {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch#field-id} saved search}. The search’s query string is used as the query argument.}} *)
let collections_paged ?first ?after ?reverse ?sort_key ?query ?saved_search_id
    (sel : ('a, Types.collection) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      collections ?first ?after ?reverse ?sort_key ?query ?saved_search_id
        (Connection.page sel))
    after

(** [customers] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | accepts_marketing | boolean | Filter by whether a customer has consented to receive marketing material. | | | - [accepts_marketing:true] | | country | string | Filter by the country associated with the customer's address. Use either the country name or the two-letter country code. | | | - [country:Canada]<br/> - [country:JP] | | customer_date | time | Filter by the date and time when the customer record was created. This query parameter filters by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer#field-createdAt} [createdAt]} field. | | | - [customer_date:'2024-03-15T14:30:00Z']<br/> - [customer_date: >='2024-01-01'] | | email | string | The customer's email address, used to communicate information about orders and for the purposes of email marketing campaigns. You can use a wildcard value to filter the query by customers who have an email address specified. Please note that {e email} is a tokenized field: To retrieve exact matches, quote the email address ({e phrase query}) as described in {{:https://shopify.dev/docs/api/usage/search-syntax} Shopify API search syntax}. | | | - [email:gmail.com]<br/> - [email:"bo.wang@example.com"]<br/> - [email:*] | | first_name | string | Filter by the customer's first name. | | | - [first_name:Jane] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | last_abandoned_order_date | time | Filter by the date and time of the customer's most recent abandoned checkout. An abandoned checkout occurs when a customer adds items to their cart, begins the checkout process, but leaves the site without completing their purchase. | | | - [last_abandoned_order_date:'2024-04-01T10:00:00Z']<br/> - [last_abandoned_order_date: >='2024-01-01'] | | last_name | string | Filter by the customer's last name. | | | - [last_name:Reeves] | | order_date | time | Filter by the date and time that the order was placed by the customer. Use this query filter to check if a customer has placed at least one order within a specified date range. | | | - [order_date:'2024-02-20T00:00:00Z']<br/> - [order_date: >='2024-01-01']<br/> - [order_date:'2024-01-01..2024-03-31'] | | orders_count | integer | Filter by the total number of orders a customer has placed. | | | - [orders_count:5] | | phone | string | The phone number of the customer, used to communicate information about orders and for the purposes of SMS marketing campaigns. You can use a wildcard value to filter the query by customers who have a phone number specified. | | | - [phone:+18005550100]<br/> - [phone:*] | | state | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer#field-state} state} of the customer's account with the shop. | | | - [state:ENABLED]<br/> - [state:INVITED]<br/> - [state:DISABLED]<br/> - [state:DECLINED] | | tag | string | Filter by the tags that are associated with the customer. This query parameter accepts multiple tags separated by commas. | | | - [tag:'VIP']<br/> - [tag:'Wholesale,Repeat'] | | tag_not | string | Filter by the tags that aren't associated with the customer. This query parameter accepts multiple tags separated by commas. | | | - [tag_not:'Prospect']<br/> - [tag_not:'Test,Internal'] | | total_spent | float | Filter by the total amount of money a customer has spent across all orders. | | | - [total_spent:100.50]<br/> - [total_spent:50.00]<br/> - [total_spent:>100.50]<br/> - [total_spent:>50.00] | | updated_at | time | The date and time, matching a whole day, when the customer's information was last updated. | | | - [updated_at:'2024-01-01T00:00:00Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let customers_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.customer) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      customers ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [fulfillment_orders] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [include_closed]: Whether to include closed fulfillment orders.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | assigned_location_id | id | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | status | string | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let fulfillment_orders_paged ?include_closed ?first ?after ?reverse ?sort_key
    ?query (sel : ('a, Types.fulfillment_order) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      fulfillment_orders ?include_closed ?first ?after ?reverse ?sort_key ?query
        (Connection.page sel))
    after

(** [inventory_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | created_at | time | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | sku | string | Filter by the inventory item {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem#field-sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:XYZ-12345] | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let inventory_items_paged ?first ?after ?reverse ?query
    (sel : ('a, Types.inventory_item) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      inventory_items ?first ?after ?reverse ?query (Connection.page sel))
    after

(** [locations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [include_legacy]: Whether to include the legacy locations of fulfillment services.}
 {- [include_inactive]: Whether to include the locations that are deactivated.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | active | string | | address1 | string | | address2 | string | | city | string | | country | string | | created_at | time | | geolocated | boolean | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | legacy | boolean | | location_id | id | | name | string | | pickup_in_store | string | | - [enabled]<br/> - [disabled] | | province | string | | zip | string | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let locations_paged ?include_legacy ?include_inactive ?first ?after ?reverse
    ?sort_key ?query (sel : ('a, Types.location) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      locations ?include_legacy ?include_inactive ?first ?after ?reverse
        ?sort_key ?query (Connection.page sel))
    after

(** [metafield_definitions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [key]: Filter metafield definition by key.}
 {- [namespace]: Filter metafield definition by namespace.}
 {- [owner_type]: Filter the metafield definition by the specific owner type.}
 {- [pinned_status]: Filter the metafield definition by the pinned status.}
 {- [constraint_subtype]: Filter metafield definitions based on whether they apply to a given resource subtype.}
 {- [constraint_status]: Filter metafield definitions based on whether they are constrained.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | created_at | time | Filter by the date and time when the metafield definition was created. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | key | string | Filter by the metafield definition {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MetafieldDefinition#field-key} [key]} field. | | | - [key:some-key] | | namespace | string | Filter by the metafield definition {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MetafieldDefinition#field-namespace} [namespace]} field. | | | - [namespace:some-namespace] | | owner_type | string | Filter by the metafield definition {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MetafieldDefinition#field-ownertype} [ownerType]} field. | | | - [owner_type:PRODUCT] | | type | string | Filter by the metafield definition {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MetafieldDefinition#field-type} [type]} field. | | | - [type:single_line_text_field] | | updated_at | time | Filter by the date and time when the metafield definition was last updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let metafield_definitions_paged ?key ?namespace ~owner_type ?pinned_status
    ?constraint_subtype ?constraint_status ?first ?after ?reverse ?sort_key
    ?query (sel : ('a, Types.metafield_definition) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      metafield_definitions ?key ?namespace ~owner_type ?pinned_status
        ?constraint_subtype ?constraint_status ?first ?after ?reverse ?sort_key
        ?query (Connection.page sel))
    after

(** [orders] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | cart_token | string | Filter by the cart token's unique value to track abandoned cart conversions or troubleshoot checkout issues. The token references the cart that's associated with an order. | | | - [cart_token:abc123] | | channel | string | Filter by the order attribution {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderAttribution#field-OrderAttribution.fields.handle} [handle]} ([Order.attribution.handle]) field. The legacy channel information {{:https://shopify.dev/api/admin-graphql/latest/objects/ChannelInformation#field-ChannelInformation.fields.channelDefinition.handle} [handle]} ([ChannelInformation.channelDefinition.handle]) field is deprecated but remains supported during the deprecation period. | | | - [channel:web]<br/> - [channel:web,pos] | | channel_id | id | Filter by the channel {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.id} [id]} field. | | | - [channel_id:123] | | chargeback_status | string | Filter by the order's chargeback status. A chargeback occurs when a customer questions the legitimacy of a charge with their financial institution. | - [accepted]<br/> - [charge_refunded]<br/> - [lost]<br/> - [needs_response]<br/> - [prevented]<br/> - [under_review]<br/> - [won] | | - [chargeback_status:accepted] | | checkout_token | string | Filter by the checkout token's unique value to analyze conversion funnels or resolve payment issues. The checkout token's value references the checkout that's associated with an order. | | | - [checkout_token:abc123] | | confirmation_number | string | Filter by the randomly generated alpha-numeric identifier for an order that can be displayed to the customer instead of the sequential order name. This value isn't guaranteed to be unique. | | | - [confirmation_number:ABC123] | | created_at | time | Filter by the date and time when the order was created in Shopify's system. | | | - [created_at:'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | credit_card_last4 | string | Filter by the last four digits of the payment card that was used to pay for the order. This filter matches only the last four digits of the card for heightened security. | | | - [credit_card_last4:1234] | | current_total_price | float | Filter by the current total price of the order in the shop currency, including any returns/refunds/removals. This filter supports both exact values and ranges. | | | - [current_total_price:10]<br/> - [current_total_price:>=5.00 current_total_price:<=20.99] | | customer_id | id | Filter orders by the customer {{:https://shopify.dev/api/admin-graphql/latest/objects/Customer#field-Customer.fields.id} [id]} field. | | | - [customer_id:123] | | delivery_method | string | Filter by the delivery {{:https://shopify.dev/api/admin-graphql/2024-07/objects/DeliveryMethod#field-DeliveryMethod.fields.methodType} [methodType]} field. | - [shipping]<br/> - [pick-up]<br/> - [retail]<br/> - [local]<br/> - [pickup-point]<br/> - [none] | | - [delivery_method:shipping] | | discount_code | string | Filter by the case-insensitive discount code that was applied to the order at checkout. Limited to the first discount code used on an order. Maximum characters: 255. | | | - [discount_code:ABC123] | | email | string | Filter by the email address that's associated with the order to provide customer support or analyze purchasing patterns. | | | - [email:example@shopify.com] | | financial_status | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFinancialStatus} [displayFinancialStatus]} field. | - [paid]<br/> - [pending]<br/> - [authorized]<br/> - [partially_paid]<br/> - [partially_refunded]<br/> - [refunded]<br/> - [voided]<br/> - [expired] | | - [financial_status:authorized] | | fraud_protection_level | string | Filter by the level of fraud protection that's applied to the order. Use this filter to manage risk or handle disputes. | - [fully_protected]<br/> - [partially_protected]<br/> - [not_protected]<br/> - [pending]<br/> - [not_eligible]<br/> - [not_available] | | - [fraud_protection_level:fully_protected] | | fulfillment_location_id | id | Filter by the fulfillment location {{:https://shopify.dev/api/admin-graphql/latest/objects/Fulfillment#field-Fulfillment.fields.location.id} [id]} ([Fulfillment.location.id]) field. | | | - [fulfillment_location_id:123] | | fulfillment_status | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFulfillmentStatus} [displayFulfillmentStatus]} field to prioritize shipments or monitor order processing. | - [unshipped]<br/> - [shipped]<br/> - [fulfilled]<br/> - [partial]<br/> - [scheduled]<br/> - [on_hold]<br/> - [unfulfilled]<br/> - [request_declined] | | - [fulfillment_status:fulfilled] | | gateway | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.paymentGatewayNames} [paymentGatewayNames]} field. Use this filter to find orders that were processed through specific payment providers like Shopify Payments, PayPal, or other custom payment gateways. | | | - [gateway:shopify_payments] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | location_id | id | Filter by the location {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location#field-Location.fields.id} [id]} that's associated with the order to view and manage orders for specific locations. For POS orders, locations must be defined in the Shopify admin under {b Settings} > {b Locations}. If no ID is provided, then the primary location of the shop is returned. | | | - [location_id:123] | | metafields.\{namespace\}.\{key\} | mixed | Filters resources by metafield value. Format: [metafields.{namespace}.{key}:{value}]. Learn more about {{:https://shopify.dev/apps/build/custom-data/metafields/query-by-metafield-value} querying by metafield value}. | | | - [metafields.custom.on_sale:true]<br/> - [metafields.product.material:"gid://shopify/Metaobject/43458085"] | | name | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-name} [name]} field. | | | - [name:1001-A] | | payment_id | string | Filter by the payment ID that's associated with the order to reconcile financial records or troubleshoot payment issues. | | | - [payment_id:abc123] | | payment_provider_id | id | Filter by the ID of the payment provider that's associated with the order to manage payment methods or troubleshoot transactions. | | | - [payment_provider_id:123] | | po_number | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.poNumber} [poNumber]} field. | | | - [po_number:P01001] | | processed_at | time | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.processedAt} [processedAt]} field. | | | - [processed_at:'2021-01-01T00:00:00Z'] | | reference_location_id | id | Filter by the ID of a location that's associated with the order, such as locations from fulfillments, refunds, or the shop's primary location. | | | - [reference_location_id:123] | | requested_order_edit_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayRequestedEditStatus} [displayRequestedEditStatus]} to track which orders have buyer-initiated requested order edits pending merchant action. | - [none]<br/> - [requested]<br/> - [resolved]<br/> - [declined] | | - [requested_order_edit_status:requested] | | return_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.returnStatus} [returnStatus]} to monitor returns processing and track which orders have active returns. | - [return_requested]<br/> - [in_progress]<br/> - [inspection_complete]<br/> - [returned]<br/> - [return_failed]<br/> - [no_return] | | - [return_status:in_progress] | | risk_level | string | Filter by the order risk assessment {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderRiskAssessment#field-OrderRiskAssessment.fields.riskLevel} [riskLevel]} field. | - [high]<br/> - [medium]<br/> - [low]<br/> - [none]<br/> - [pending] | | - [risk_level:high] | | sales_channel | string | Filter by the {{:https://shopify.dev/docs/apps/build/sales-channels} sales channel} where the order was made to analyze performance or manage fulfillment processes. | | | - [sales_channel: some_sales_channel] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-ProductVariant.fields.sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:ABC123] | | source_identifier | string | Filter by the ID of the order placed on the originating platform, such as a unique POS or third-party identifier. This value doesn't correspond to the Shopify ID that's generated from a completed draft order. | | | - [source_identifier:1234-12-1000] | | source_name | string | Filter by the platform where the order was placed to distinguish between web orders, POS sales, draft orders, or third-party channels. Use this filter to analyze sales performance across different ordering methods. | | | - [source_name:web]<br/> - [source_name:shopify_draft_order] | | status | string | Filter by the order's status to manage workflows or analyze the order lifecycle. | - [open]<br/> - [closed]<br/> - [cancelled]<br/> - [not_closed] | | - [status:open] | | subtotal_line_items_quantity | string | Filter by the total number of items across all line items in an order. This filter supports both exact values and ranges, and is useful for identifying bulk orders or analyzing purchase volume patterns. | | | - [subtotal_line_items_quantity:10]<br/> - [subtotal_line_items_quantity:5..20] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | test | boolean | Filter by test orders. Test orders are made using the {{:https://help.shopify.com/manual/checkout-settings/test-orders/payments-test-mode#bogus-gateway} Shopify Bogus Gateway} or a payment provider with test mode enabled. | | | - [test:true] | | total_weight | string | Filter by the order weight. This filter supports both exact values and ranges, and is to be used to filter orders by the total weight of all items (excluding packaging). It takes a unit of measurement as a suffix. It accepts the following units: g, kg, lb, oz. | | | - [total_weight:10.5kg]<br/> - [total_weight:>=5g total_weight:<=20g]<br/> - [total_weight:.5 lb] | | updated_at | time | Filter by the date and time when the order was last updated in Shopify's system. | | | - [updated_at:'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of a {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch#field-id} saved search}. The search’s query string is used as the query argument.}} *)
let orders_paged ?first ?after ?reverse ?sort_key ?query ?saved_search_id
    (sel : ('a, Types.order) Selection.t) : ('a Page.t, Types.query) Selection.t
    =
  Page.root
    (fun after ->
      orders ?first ?after ?reverse ?sort_key ?query ?saved_search_id
        (Connection.page sel))
    after

(** [product_variants] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | barcode | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-barcode} [barcode]} field. | | | - [barcode:ABC-abc-123] | | collection | string | Filter by the {{:https://shopify.dev/api/admin-graphql/latest/objects/Collection#field-id} ID of the collection} that the product variant belongs to. | | | - [collection:465903092033] | | created_at | time | Filter by creation date and time. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | delivery_profile_id | id | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-deliveryprofile} delivery profile ID} ([ProductVariant.deliveryProfile.id]). | | | - [delivery_profile_id:108179161409] | | exclude_composite | boolean | Filter by product variants that aren't composites. | | | - [exclude_composite:true] | | exclude_variants_with_components | boolean | Filter by whether there are {{:https://shopify.dev/docs/apps/build/product-merchandising/bundles/add-product-fixed-bundle} components} that are associated with the product variants in a bundle. | | | - [exclude_variants_with_components:true] | | gift_card | boolean | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-isgiftcard} [isGiftCard]} field. | | | - [gift_card:true] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | inventory_quantity | integer | Filter by an aggregate of inventory across all locations where the product variant is stocked. | | | - [inventory_quantity:10] | | location_id | id | Filter by the {{:https://shopify.dev/api/admin-graphql/latest/objects/Location#field-id} location ID} for the product variant. | | | - [location_id:88511152449] | | managed | boolean | Filter by whether there is fulfillment service tracking associated with the product variants. | | | - [managed:true] | | managed_by | string | Filter by the fulfillment service that tracks the number of items in stock for the product variant. | | | - [managed_by:shopify] | | option1 | string | Filter by a custom property that a shop owner uses to define product variants. | | | - [option1:small] | | option2 | string | Filter by a custom property that a shop owner uses to define product variants. | | | - [option2:medium] | | option3 | string | Filter by a custom property that a shop owner uses to define product variants. | | | - [option3:large] | | product_id | id | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-id} [id]} field. | | | - [product_id:8474977763649] | | product_ids | string | Filter by a comma-separated list of product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-id} IDs}. | | | - [product_ids:8474977763649,8474977796417] | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | product_status | string | Filter by a comma-separated list of product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-status} statuses}. | | | - [product_status:ACTIVE,DRAFT] | | product_type | string | Filter by the product type that's associated with the product variants. | | | - [product_type:snowboard]<br/> - [product_type:snowboard,skis]<br/> - [product_type:snowboard OR product_type:skis] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | requires_components | boolean | Filter by whether the product variant can only be purchased with components. {{:https://shopify.dev/apps/build/product-merchandising/bundles#store-eligibility} Learn more}. | | | - [requires_components:true] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:XYZ-12345] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | taxable | boolean | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-taxable} [taxable]} field. | | | - [taxable:false] | | title | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-title} [title]} field. | | | - [title:ice] | | updated_at | time | Filter by date and time when the product variant was updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | | vendor | string | Filter by the origin or source of the product variant. Learn more about {{:https://help.shopify.com/manual/products/managing-vendor-info} vendors and managing vendor information}. | | | - [vendor:Snowdevil]<br/> - [vendor:Snowdevil,Icedevil]<br/> - [vendor:Snowdevil OR vendor:Icedevil] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of a {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch#field-id} saved search}. The search’s query string is used as the query argument.}} *)
let product_variants_paged ?first ?after ?reverse ?sort_key ?query
    ?saved_search_id (sel : ('a, Types.product_variant) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      product_variants ?first ?after ?reverse ?sort_key ?query ?saved_search_id
        (Connection.page sel))
    after

(** [products] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | barcode | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-barcode} [barcode]} field. | | | - [barcode:ABC-abc-1234] | | bundles | boolean | Filter by a {{:https://shopify.dev/docs/apps/build/product-merchandising/bundles} product bundle}. A product bundle is a set of two or more related products, which are commonly offered at a discount. | | | - [bundles:true] | | category_id | string | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-category} category ID} ([product.category.id]). A product category is the category of a product from {{:https://shopify.github.io/product-taxonomy/releases/unstable/?categoryId=sg-4-17-2-17} Shopify's Standard Product Taxonomy}. | | | - [category_id:sg-4-17-2-17] | | collection_id | id | Filter by the collection {{:https://shopify.dev/api/admin-graphql/latest/objects/Collection#field-id} [id]} field. | | | - [collection_id:108179161409] | | combined_listing_role | string | Filter by the role of the product in a {{:https://shopify.dev/apps/build/product-merchandising/combined-listings} combined listing}. | - [parent]<br/> - [child]<br/> - [no_role] | | - [combined_listing_role:parent] | | created_at | time | Filter by the date and time when the product was created. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<='2024'] | | delivery_profile_id | id | Filter by the delivery profile {{:https://shopify.dev/api/admin-graphql/latest/objects/DeliveryProfile#field-id} [id]} field. | | | - [delivery_profile_id:108179161409] | | error_feedback | string | Filter by products with publishing errors. | | gift_card | boolean | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-isgiftcard} [isGiftCard]} field. | | | - [gift_card:true] | | handle | string | Filter by a comma-separated list of product {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-handle} handles}. | | | - [handle:the-minimal-snowboard] | | has_only_composites | boolean | Filter by products that have only composite variants. | | | - [has_only_composites:true] | | has_only_default_variant | boolean | Filter by products that have only a default variant. A default variant is the only variant if no other variants are specified. | | | - [has_only_default_variant:true] | | has_variant_with_components | boolean | Filter by products that have variants with associated components. | | | - [has_variant_with_components:true] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | inventory_total | integer | Filter by inventory count. | | | - [inventory_total:0]<br/> - [inventory_total:>150]<br/> - [inventory_total:>=200] | | is_price_reduced | boolean | Filter by products that have a reduced price. For more information, refer to the {{:https://shopify.dev/api/admin-graphql/latest/objects/CollectionRule} [CollectionRule]} object. | | | - [is_price_reduced:true] | | metafields.\{namespace\}.\{key\} | mixed | Filters resources by metafield value. Format: [metafields.{namespace}.{key}:{value}]. Learn more about {{:https://shopify.dev/apps/build/custom-data/metafields/query-by-metafield-value} querying by metafield value}. | | | - [metafields.custom.on_sale:true]<br/> - [metafields.product.material:"gid://shopify/Metaobject/43458085"] | | out_of_stock_somewhere | boolean | Filter by products that are out of stock in at least one location. | | | - [out_of_stock_somewhere:true] | | price | bigdecimal | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/Productvariant#field-price} [price]} field. | | | - [price:100.57] | | product_configuration_owner | string | Filter by the app {{:https://shopify.dev/api/admin-graphql/latest/objects/App#field-id} [id]} field. | | | - [product_configuration_owner:10001] | | product_publication_status | string | Filter by channel approval process status of the resource on a channel, such as the online store. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid values. For simple visibility checks, use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} instead. | - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-rejected]<br/> - [* {channel_app_id}-needs_action]<br/> - [* {channel_app_id}-awaiting_review]<br/> - [* {channel_app_id}-published]<br/> - [* {channel_app_id}-demoted]<br/> - [* {channel_app_id}-scheduled]<br/> - [* {channel_app_id}-provisionally_published] | | - [product_publication_status:189769876-approved] | | product_type | string | Filter by a comma-separated list of {{:https://help.shopify.com/manual/products/details/product-type} product types}. | | | - [product_type:snowboard] | | publication_ids | string | Filter by a comma-separated list of publication IDs that are associated with the product. | | | - [publication_ids:184111530305,184111694145] | | publishable_status | string | {b Deprecated:} This parameter is deprecated as of 2025-12 and will be removed in a future API version. Use {{:https://shopify.dev/api/admin-graphql/latest/queries/products#argument-query-filter-published_status} published_status} for visibility checks. Filter by the publishable status of the resource on a channel. The value is a composite of the {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]) and one of the valid status values. | - [* {channel_app_id}-unset]<br/> - [* {channel_app_id}-pending]<br/> - [* {channel_app_id}-approved]<br/> - [* {channel_app_id}-not_approved] | | - [publishable_status:580111-unset]<br/> - [publishable_status:580111-pending] | | published_at | time | Filter by the date and time when the product was published to the online store and other sales channels. | | | - [published_at:>'2020-10-21T23:39:20Z']<br/> - [published_at:<now]<br/> - [published_at:<=2024] | | published_status | string | Filter resources by their visibility and publication state on a channel. Online store channel filtering: - [online_store_channel]: Returns all resources in the online store channel, regardless of publication status. - [published]/[visible]: Returns resources that are published to the online store. - [unpublished]: Returns resources that are not published to the online store. Channel-specific filtering using a channel ID, channel handle, {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.app} channel [app] ID} ([Channel.app.id]), or app handle with suffixes: - [{id_or_handle}-published]: Returns resources published to the specified channel. - [{id_or_handle}-visible]: Same as [{id_or_handle}-published] (kept for backwards compatibility). - [{id_or_handle}-intended]: Returns resources added to the channel but not yet published. - [{id_or_handle}-hidden]: Returns resources not added to the channel or not published. The [online_store_channel] value applies only to the online store; other channels use the suffix format above. For example, the Point of Sale channel has the app handle [pos] and the [Channel.app.id] [129785], so [pos-published] and [129785-published] both return resources published to Point of Sale. Other: - [unavailable]: Returns resources not published to any channel. | - [online_store_channel]<br/> - [published]<br/> - [visible]<br/> - [unpublished]<br/> - [* {channel_id_or_handle}-published]<br/> - [* {channel_id_or_handle}-visible]<br/> - [* {channel_id_or_handle}-intended]<br/> - [* {channel_id_or_handle}-hidden]<br/> - [* {channel_app_id_or_handle}-published]<br/> - [* {channel_app_id_or_handle}-visible]<br/> - [* {channel_app_id_or_handle}-intended]<br/> - [* {channel_app_id_or_handle}-hidden]<br/> - [unavailable] | | - [published_status:online_store_channel]<br/> - [published_status:published]<br/> - [published_status:580111-published]<br/> - [published_status:580111-hidden]<br/> - [published_status:pos-published]<br/> - [published_status:129785-published]<br/> - [published_status:my-channel-handle-published]<br/> - [published_status:unavailable] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:XYZ-12345] | | status | string | Filter by a comma-separated list of statuses. You can use statuses to manage inventory. Shopify only displays products with an [ACTIVE] status in online stores, sales channels, and apps. | - [active]<br/> - [archived]<br/> - [draft]<br/> - [unlisted] | [active] | - [status:active,draft] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | title | string | Filter by the product {{:https://shopify.dev/api/admin-graphql/latest/objects/Product#field-title} [title]} field. | | | - [title:The Minimal Snowboard] | | tracks_inventory | boolean | Filter by products that have {{:https://help.shopify.com/manual/products/inventory/getting-started-with-inventory/set-up-inventory-tracking} inventory tracking} enabled. | | | - [tracks_inventory:true] | | updated_at | time | Filter by the date and time when the product was last updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<='2024'] | | variant_id | id | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-id} [id]} field. | | | - [variant_id:45779434701121] | | variant_title | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-title} [title]} field. | | | - [variant_title:'Special ski wax'] | | vendor | string | Filter by the origin or source of the product. Learn more about {{:https://help.shopify.com/manual/products/managing-vendor-info} vendors and managing vendor information}. | | | - [vendor:Snowdevil]<br/> - [vendor:Snowdevil OR vendor:Icedevil] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}
 {- [saved_search_id]: The ID of a {{:https://shopify.dev/api/admin-graphql/latest/objects/savedsearch#field-id} saved search}. The search’s query string is used as the query argument.}} *)
let products_paged ?first ?after ?reverse ?sort_key ?query ?saved_search_id
    (sel : ('a, Types.product) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      products ?first ?after ?reverse ?sort_key ?query ?saved_search_id
        (Connection.page sel))
    after

(** [webhook_subscriptions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [uri]: URI to filter by. Supports an HTTPS URL, a Google Pub/Sub URI (pubsub://\{project-id\}:\{topic-id\}) or an Amazon EventBridge event source ARN.}
 {- [format]: Response format to filter by.}
 {- [topics]: List of webhook subscription topics to filter by.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | created_at | time | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let webhook_subscriptions_paged ?uri ?format ?topics ?first ?after ?reverse
    ?sort_key ?query (sel : ('a, Types.webhook_subscription) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      webhook_subscriptions ?uri ?format ?topics ?first ?after ?reverse
        ?sort_key ?query (Connection.page sel))
    after
