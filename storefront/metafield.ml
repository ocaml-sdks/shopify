(** The object type [Metafield].

{{:https://shopify.dev/docs/apps/build/metafields} Custom metadata} attached to a Shopify resource such as a {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]}, {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} [Collection]}, or {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]}. Each metafield is identified by a namespace and key, and stores a value with an associated type.

Values are always stored as strings, but the {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield#field-Metafield.fields.type} [type]} field indicates how to interpret the data. When a metafield's type is a resource reference, use the {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield#field-Metafield.fields.reference} [reference]} or {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield#field-Metafield.fields.references} [references]} fields to retrieve the linked objects. Access metafields on any resource that implements the {{:https://shopify.dev/docs/api/storefront/current/interfaces/HasMetafields} [HasMetafields]} interface. *)

open Graphql_select

type t = Types.metafield

(** The date and time when the storefront metafield was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The description of a metafield. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The unique identifier for the metafield within its namespace. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** Whether the metafield's type is a list type. Returns [true] for types like [list.color] or [list.single_line_text_field]. *)
let list : (bool, t) Selection.t =
  Field.scalar "list" "Boolean" Field.(non_null named) Jsont.bool

(** The container for a group of metafields that the metafield is associated with. *)
let namespace : (string, t) Selection.t =
  Field.scalar "namespace" "String" Field.(non_null named) Jsont.string

(** The type of resource that the metafield is attached to. *)
let parent_resource (sel : ('a, Types.metafield_parent_resource) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "parentResource" "MetafieldParentResource"
    Field.(non_null named)
    sel

(** Returns a reference object if the metafield's type is a resource reference. *)
let reference (sel : ('a, Types.metafield_reference) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "reference" "MetafieldReference" Field.named sel

(** A list of reference objects if the metafield's type is a resource reference list.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}} *)
let references ?first ?after ?last ?before
    (sel : ('a, Types.metafield_reference_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "references" "MetafieldReferenceConnection" Field.named
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
      ]
    sel

(** The type name of the metafield. Refer to the list of {{:https://shopify.dev/apps/metafields/definitions/types} supported types}. *)
let type_ : (string, t) Selection.t =
  Field.scalar "type" "String" Field.(non_null named) Jsont.string

(** The date and time when the metafield was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The data stored in the metafield. Always stored as a string, regardless of the metafield's type. *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string

(** [references] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}} *)
let references_paged ?first ?after
    (sel : ('a, Types.metafield_reference) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Metafield"
    (fun after ->
      Connection.or_empty (references ?first ?after (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [Metafield] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Metafield" sel ids
