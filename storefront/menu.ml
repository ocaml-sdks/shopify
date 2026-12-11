(** The object type [Menu].

A navigation structure for building store {{:https://help.shopify.com/manual/online-store/menus-and-links} menus}. Each menu contains {{:https://shopify.dev/docs/api/storefront/current/objects/MenuItem} [MenuItem]} objects that can be nested to create multi-level navigation hierarchies.

Menu items can link to {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} collections}, {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products}, {{:https://shopify.dev/docs/api/storefront/current/objects/Page} pages}, {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} blogs}, or external URLs. Use the {{:https://shopify.dev/docs/api/storefront/current/queries/menu} [menu]} query to retrieve a menu by its handle. *)

open Graphql_select

type t = Types.menu

(** The menu's handle. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The menu's child items. *)
let items (sel : ('a, Types.menu_item) Selection.t) : ('a list, t) Selection.t =
  Field.obj "items" "MenuItem" Field.(non_null (list (non_null named))) sel

(** The count of items on the menu. *)
let items_count : (int, t) Selection.t =
  Field.scalar "itemsCount" "Int" Field.(non_null named) Scalar.small_int

(** The menu's title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [Menu] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Menu" sel ids
