(** The object type [CompanyContact].

A company's main point of contact. *)

open Graphql_select

type t = Types.company_contact

(** The date and time ({{:http://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format}) at which the company contact was created in Shopify. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The company contact's locale (language). *)
let locale : (string option, t) Selection.t =
  Field.scalar "locale" "String" Field.named Jsont.string

(** The company contact's job title. *)
let title : (string option, t) Selection.t =
  Field.scalar "title" "String" Field.named Jsont.string

(** The date and time ({{:http://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format}) at which the company contact was last modified. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [CompanyContact] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"CompanyContact" sel ids
