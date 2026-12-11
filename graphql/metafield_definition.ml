(** The object type [MetafieldDefinition].

Defines the structure, validation rules, and permissions for {{:https://shopify.dev/docs/api/admin-graphql/current/objects/Metafield} [Metafield]} objects attached to a specific owner type. Each definition establishes a schema that metafields must follow, including the data type and validation constraints.

The definition controls access permissions across different APIs, determines whether the metafield can be used for filtering or as a collection condition, and can be constrained to specific resource subtypes. *)

open Graphql_select

type t = Types.metafield_definition

(** The description of the metafield definition. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The unique identifier for the metafield definition within its namespace. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The human-readable name of the metafield definition. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The container for a group of metafields that the metafield definition is associated with. *)
let namespace : (string, t) Selection.t =
  Field.scalar "namespace" "String" Field.(non_null named) Jsont.string

(** The resource type that the metafield definition is attached to. *)
let owner_type : (Types.metafield_owner_type, t) Selection.t =
  Field.scalar "ownerType" "MetafieldOwnerType"
    Field.(non_null named)
    Metafield_owner_type.jsont

(** The position of the metafield definition in the pinned list. *)
let pinned_position : (int option, t) Selection.t =
  Field.scalar "pinnedPosition" "Int" Field.named Scalar.small_int

(** The type of data that each of the metafields that belong to the metafield definition will store. Refer to the list of {{:https://shopify.dev/apps/metafields/types} supported types}. *)
let type_ (sel : ('a, Types.metafield_definition_type) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "type" "MetafieldDefinitionType" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [MetafieldDefinition] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MetafieldDefinition" sel ids
