(** The object type [MenuItem].

A navigation link within a {{:https://shopify.dev/docs/api/storefront/current/objects/Menu} [Menu]}. Each item has a title, URL, and can link to store resources like {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products}, {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} collections}, {{:https://shopify.dev/docs/api/storefront/current/objects/Page} pages}, {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} blogs}, or external URLs.

Menu items support nested hierarchies through the {{:https://shopify.dev/docs/api/storefront/current/objects/MenuItem#field-MenuItem.fields.items} [items]} field, enabling dropdown or multi-level navigation structures. The {{:https://shopify.dev/docs/api/storefront/current/objects/MenuItem#field-MenuItem.fields.tags} [tags]} field filters results when the item links to a collection specifically. *)

open Graphql_select

type t = Types.menu_item

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The menu item's child items. *)
let items (sel : ('a, Types.menu_item) Selection.t) : ('a list, t) Selection.t =
  Field.obj "items" "MenuItem" Field.(non_null (list (non_null named))) sel

(** The linked resource. *)
let resource (sel : ('a, Types.menu_item_resource) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "resource" "MenuItemResource" Field.named sel

(** The ID of the linked resource. *)
let resource_id : (Types.any Id.t option, t) Selection.t =
  Field.scalar "resourceId" "ID" Field.named Id.jsont

(** The menu item's tags to filter a collection. *)
let tags : (string list, t) Selection.t =
  Field.scalar "tags" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The menu item's title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The menu item's type. *)
let type_ : (Types.menu_item_type, t) Selection.t =
  Field.scalar "type" "MenuItemType" Field.(non_null named) Menu_item_type.jsont

(** The menu item's URL. *)
let url : (Types.url option, t) Selection.t =
  Field.scalar "url" "URL" Field.named Url.jsont

(** [lookup sel ids] is [sel] on the objects of type [MenuItem] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MenuItem" sel ids
