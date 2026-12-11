(** The object type [Location].

A physical location where merchants store and fulfill inventory. Locations include retail stores, warehouses, popups, dropshippers, or other places where inventory is managed or stocked.

Active locations can fulfill online orders when configured with shipping rates, local pickup, or local delivery options. Locations track inventory quantities for {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} products} and process {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} order} fulfillment. Third-party apps using {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentService} [FulfillmentService]} can create and manage their own locations. *)

open Graphql_select

type t = Types.location

(** The address of this location. *)
let address (sel : ('a, Types.location_address) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "address" "LocationAddress" Field.(non_null named) sel

(** The date and time ({{:http://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format}) that the location was added to a shop. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Whether this location can fulfill online orders. *)
let fulfills_online_orders : (bool, t) Selection.t =
  Field.scalar "fulfillsOnlineOrders" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether this location has active inventory. *)
let has_active_inventory : (bool, t) Selection.t =
  Field.scalar "hasActiveInventory" "Boolean" Field.(non_null named) Jsont.bool

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The quantities of an inventory item at this location.

{ul
 {- [inventory_item_id]: The ID of the inventory item to obtain the inventory level for.}
 {- [include_inactive]: Whether to return the inventory level if it is inactive.}} *)
let inventory_level ~inventory_item_id ?include_inactive
    (sel : ('a, Types.inventory_level) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "inventoryLevel" "InventoryLevel" Field.named
    ~args:
      [
        Field.arg "inventoryItemId" "ID!" Id.jsont inventory_item_id;
        Field.opt "includeInactive" "Boolean" Jsont.bool include_inactive;
      ]
    sel

(** A list of the quantities of the inventory items that can be stocked at this location.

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

(** Whether the location is active. A deactivated location can be activated (change [isActive: true]) if it has [activatable] set to [true] by calling the {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/locationActivate} [locationActivate]} mutation. *)
let is_active : (bool, t) Selection.t =
  Field.scalar "isActive" "Boolean" Field.(non_null named) Jsont.bool

(** A {{:https://shopify.dev/docs/apps/build/custom-data} custom field}, including its [namespace] and [key], that's associated with a Shopify resource for the purposes of adding and storing additional information.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The key for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:https://shopify.dev/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [namespace]: The metafield namespace to filter by. If omitted, all metafields are returned.}
 {- [keys]: A list of metafields to retrieve, in the format [namespace.key]. If the namespace is omitted, then the app-reserved namespace is used. Each returned metafield's [key] field uses the same format as its entry in this list: [custom.material] returns [custom.material], and [material] returns [material]. App-reserved namespaces are returned in resolved form, such as [app--12345--foo.material] for [$app:foo.material]. Metafields are returned in the order of this list, and keys that don't match a metafield are left out. Can't be used with the [namespace] argument.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metafields ?namespace ?keys ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.metafield_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "metafields" "MetafieldConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.opt "keys" "[String!]" (Jsont.list Jsont.string) keys;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The name of the location. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Legacy field indicating this location was designated for shipping. All locations with valid addresses can now ship. *)
let ships_inventory : (bool, t) Selection.t =
  Field.scalar "shipsInventory" "Boolean" Field.(non_null named) Jsont.bool

(** The date and time ({{:http://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format}) when the location was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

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
  Page.field ~typename:"Location"
    (fun after ->
      inventory_levels ?include_inactive ?first ?after ?reverse ?query
        (Connection.page sel))
    after

(** [metafields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [namespace]: The metafield namespace to filter by. If omitted, all metafields are returned.}
 {- [keys]: A list of metafields to retrieve, in the format [namespace.key]. If the namespace is omitted, then the app-reserved namespace is used. Each returned metafield's [key] field uses the same format as its entry in this list: [custom.material] returns [custom.material], and [material] returns [material]. App-reserved namespaces are returned in resolved form, such as [app--12345--foo.material] for [$app:foo.material]. Metafields are returned in the order of this list, and keys that don't match a metafield are left out. Can't be used with the [namespace] argument.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metafields_paged ?namespace ?keys ?first ?after ?reverse
    (sel : ('a, Types.metafield) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Location"
    (fun after ->
      metafields ?namespace ?keys ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Location] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Location" sel ids
