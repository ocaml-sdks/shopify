(** The object type [FulfillmentOrderDestination].

Represents the destination where the items should be sent upon fulfillment. *)

open Graphql_select

type t = Types.fulfillment_order_destination

(** The first line of the address of the destination. *)
let address1 : (string option, t) Selection.t =
  Field.scalar "address1" "String" Field.named Jsont.string

(** The second line of the address of the destination. *)
let address2 : (string option, t) Selection.t =
  Field.scalar "address2" "String" Field.named Jsont.string

(** The city of the destination. *)
let city : (string option, t) Selection.t =
  Field.scalar "city" "String" Field.named Jsont.string

(** The company of the destination. *)
let company : (string option, t) Selection.t =
  Field.scalar "company" "String" Field.named Jsont.string

(** The two-letter country code of the destination. *)
let country_code : (Types.country_code option, t) Selection.t =
  Field.scalar "countryCode" "CountryCode" Field.named Country_code.jsont

(** The email of the customer at the destination. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The first name of the customer at the destination. *)
let first_name : (string option, t) Selection.t =
  Field.scalar "firstName" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The last name of the customer at the destination. *)
let last_name : (string option, t) Selection.t =
  Field.scalar "lastName" "String" Field.named Jsont.string

(** The phone number of the customer at the destination. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** The province of the destination. *)
let province : (string option, t) Selection.t =
  Field.scalar "province" "String" Field.named Jsont.string

(** The ZIP code of the destination. *)
let zip : (string option, t) Selection.t =
  Field.scalar "zip" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [FulfillmentOrderDestination] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"FulfillmentOrderDestination" sel ids
