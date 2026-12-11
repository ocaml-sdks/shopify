(** The object type [CompanyLocation].

A branch or office of a {{:https://shopify.dev/docs/api/storefront/current/objects/Company} [Company]} where B2B customers can place orders. When a B2B customer selects a location after logging in, the Storefront API contextualizes product queries to return location-specific pricing and quantity rules.

Access through the {{:https://shopify.dev/docs/api/storefront/current/objects/PurchasingCompany} [PurchasingCompany]} object, which associates the location with the buyer's {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. *)

open Graphql_select

type t = Types.company_location

(** The date and time ({{:http://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format}) at which the company location was created in Shopify. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A unique externally-supplied ID for the company. *)
let external_id : (string option, t) Selection.t =
  Field.scalar "externalId" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The preferred locale of the company location. *)
let locale : (string option, t) Selection.t =
  Field.scalar "locale" "String" Field.named Jsont.string

(** A {{:https://shopify.dev/docs/apps/build/custom-data} custom field}, including its [namespace] and [key], that's associated with a Shopify resource for the purposes of adding and storing additional information.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The identifier for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [identifiers]: The list of metafields to retrieve by namespace and key.

The input must not contain more than [250] values.}} *)
let metafields ~(identifiers : Types.has_metafields_identifier list)
    (sel : ('a, Types.metafield) Selection.t) : ('a option list, t) Selection.t
    =
  Field.obj "metafields" "Metafield"
    Field.(non_null (list named))
    ~args:
      [
        Field.arg "identifiers" "[HasMetafieldsIdentifier!]!"
          (Jsont.list Input.jsont) identifiers;
      ]
    sel

(** The name of the company location. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The date and time ({{:http://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format}) at which the company location was last modified. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [CompanyLocation] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"CompanyLocation" sel ids
