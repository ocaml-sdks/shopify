(** The object type [Metafield].

Metafields enable you to attach additional information to a Shopify resource, such as a {{:https://shopify.dev/api/admin-graphql/latest/objects/product} Product} or a {{:https://shopify.dev/api/admin-graphql/latest/objects/collection} Collection}. For more information about where you can attach metafields refer to {{:https://shopify.dev/api/admin-graphql/latest/interfaces/HasMetafields} HasMetafields}. Some examples of the data that metafields enable you to store are specifications, size charts, downloadable documents, release dates, images, or part numbers. Metafields are identified by an owner resource, namespace, and key. and store a value along with type information for that value. *)

open Graphql_select

type t = Types.metafield

(** The data stored in the resource, represented as a digest. *)
let compare_digest : (string, t) Selection.t =
  Field.scalar "compareDigest" "String" Field.(non_null named) Jsont.string

(** The date and time when the metafield was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The data stored in the metafield in JSON format. *)
let json_value : (Jsont.json, t) Selection.t =
  Field.scalar "jsonValue" "JSON" Field.(non_null named) Jsont.json

(** The unique identifier for the metafield within its namespace. If the metafield was requested with a combined [namespace.key] value, such as through the [keys] argument, this field returns the combined value. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The container for a group of metafields that the metafield is associated with. *)
let namespace : (string, t) Selection.t =
  Field.scalar "namespace" "String" Field.(non_null named) Jsont.string

(** The type of resource that the metafield is attached to. *)
let owner_type : (Types.metafield_owner_type, t) Selection.t =
  Field.scalar "ownerType" "MetafieldOwnerType"
    Field.(non_null named)
    Metafield_owner_type.jsont

(** The type of data that's stored in the metafield. Refer to the list of {{:https://shopify.dev/apps/metafields/types} supported types}. *)
let type_ : (string, t) Selection.t =
  Field.scalar "type" "String" Field.(non_null named) Jsont.string

(** The date and time when the metafield was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The data stored in the metafield. Always stored as a string, regardless of the metafield's type. *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [Metafield] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Metafield" sel ids
