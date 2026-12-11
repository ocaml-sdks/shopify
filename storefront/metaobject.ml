(** The object type [Metaobject].

An instance of {{:https://shopify.dev/docs/apps/build/metaobjects} custom structured data} defined by a metaobject definition. Metaobjects store reusable content that extends beyond standard Shopify resources, such as size charts, author profiles, or custom content sections.

Each metaobject contains fields that match the types and validation rules specified in its definition. {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [Metafield]} references can point to metaobjects, connecting custom data with products, collections, and other resources. If the definition has the [renderable] capability, then the {{:https://shopify.dev/docs/api/storefront/current/objects/Metaobject#field-Metaobject.fields.seo} [seo]} field provides SEO metadata. If it has the [online_store] capability, then the {{:https://shopify.dev/docs/api/storefront/current/objects/Metaobject#field-Metaobject.fields.onlineStoreUrl} [onlineStoreUrl]} field returns the public URL. *)

open Graphql_select

type t = Types.metaobject

(** The date and time when the metaobject was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Accesses a field of the object by key.

{ul
 {- [key]: The key of the field.}} *)
let field ~key (sel : ('a, Types.metaobject_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "field" "MetaobjectField" Field.named
    ~args:[ Field.arg "key" "String!" Jsont.string key ]
    sel

(** All object fields with defined values. Omitted object keys can be assumed null, and no guarantees are made about field order. *)
let fields (sel : ('a, Types.metaobject_field) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "fields" "MetaobjectField"
    Field.(non_null (list (non_null named)))
    sel

(** The unique handle of the metaobject. Useful as a custom ID. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The URL used for viewing the metaobject on the shop's Online Store. Returns [null] if the metaobject definition doesn't have the [online_store] capability. *)
let online_store_url : (Types.url option, t) Selection.t =
  Field.scalar "onlineStoreUrl" "URL" Field.named Url.jsont

(** The metaobject's SEO information. Returns [null] if the metaobject definition doesn't have the [renderable] capability. *)
let seo (sel : ('a, Types.metaobject_seo) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "seo" "MetaobjectSEO" Field.named sel

(** The type of the metaobject. *)
let type_ : (string, t) Selection.t =
  Field.scalar "type" "String" Field.(non_null named) Jsont.string

(** The date and time when the metaobject was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [Metaobject] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Metaobject" sel ids
