(** The object type [InventoryItem].

An inventory item represents the inventory for a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} product variant}. It holds the stock keeping unit (SKU), whether quantities are tracked, shipping requirements, and customs information.

Use the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryItem#field-InventoryItem.fields.inventoryLevels} [inventoryLevels]} field to get the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryLevel} inventory level} for each location that stocks the item, and the level's {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/InventoryLevel#field-InventoryLevel.fields.quantities} [quantities]} field to read its inventory quantities by name. Quantity names represent the {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps#inventory-states} inventory states} that merchants use to track inventory.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states#inventory-object-relationships} inventory object relationships}. *)

open Graphql_select

type t = Types.inventory_item

(** The ISO 3166-1 alpha-2 country code of where the item originated from. *)
let country_code_of_origin : (Types.country_code option, t) Selection.t =
  Field.scalar "countryCodeOfOrigin" "CountryCode" Field.named
    Country_code.jsont

(** The date and time when the inventory item was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The harmonized system code of the item. This must be a number between 6 and 13 digits. *)
let harmonized_system_code : (string option, t) Selection.t =
  Field.scalar "harmonizedSystemCode" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The inventory item's quantities at the specified location.

{ul
 {- [location_id]: ID of the location for which the inventory level is requested.}
 {- [include_inactive]: Whether to return the inventory level if it is inactive.}} *)
let inventory_level ~location_id ?include_inactive
    (sel : ('a, Types.inventory_level) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "inventoryLevel" "InventoryLevel" Field.named
    ~args:
      [
        Field.arg "locationId" "ID!" Id.jsont location_id;
        Field.opt "includeInactive" "Boolean" Jsont.bool include_inactive;
      ]
    sel

(** A list of the inventory item's quantities for each location that the inventory item can be stocked at.

{ul
 {- [include_inactive]: Whether to include inactive inventory levels.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | created_at | time | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | inventory_group_id | id | | inventory_item_id | id | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let inventory_levels ?include_inactive ?first ?after ?last ?before ?reverse
    ?query (sel : ('a, Types.inventory_level_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "inventoryLevels" "InventoryLevelConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "includeInactive" "Boolean" Jsont.bool include_inactive;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Whether a customer needs to provide a shipping address when placing an order containing the inventory item. *)
let requires_shipping : (bool, t) Selection.t =
  Field.scalar "requiresShipping" "Boolean" Field.(non_null named) Jsont.bool

(** Inventory item SKU. Case-sensitive string. *)
let sku : (string option, t) Selection.t =
  Field.scalar "sku" "String" Field.named Jsont.string

(** Whether inventory levels are tracked for the item. *)
let tracked : (bool, t) Selection.t =
  Field.scalar "tracked" "Boolean" Field.(non_null named) Jsont.bool

(** Unit cost associated with the inventory item. The shop's currency is used. Note: the user must have "View product costs" permission granted in order to access this field once product granular permissions are enabled. *)
let unit_cost (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "unitCost" "MoneyV2" Field.named sel

(** The date and time when the inventory item was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A paginated list of the variants that reference this inventory item.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}} *)
let variants ?first ?after ?last ?before
    (sel : ('a, Types.product_variant_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "variants" "ProductVariantConnection" Field.named
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
      ]
    sel

(** [inventory_levels] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [include_inactive]: Whether to include inactive inventory levels.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | created_at | time | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | inventory_group_id | id | | inventory_item_id | id | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let inventory_levels_paged ?include_inactive ?first ?after ?reverse ?query
    (sel : ('a, Types.inventory_level) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"InventoryItem"
    (fun after ->
      inventory_levels ?include_inactive ?first ?after ?reverse ?query
        (Connection.page sel))
    after

(** [variants] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}} *)
let variants_paged ?first ?after (sel : ('a, Types.product_variant) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"InventoryItem"
    (fun after ->
      Connection.or_empty (variants ?first ?after (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [InventoryItem] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"InventoryItem" sel ids
