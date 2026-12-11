(** The object type [MailingAddress].

A physical mailing address associated with a {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} or {{:https://shopify.dev/docs/api/storefront/current/objects/Order} [Order]}. Stores standard address components including street address, city, province, country, and postal code, along with customer name and company information.

The address includes geographic coordinates and provides pre-formatted output through the {{:https://shopify.dev/docs/api/storefront/current/objects/MailingAddress#field-MailingAddress.fields.formatted} [formatted]} field, which can optionally include or exclude name and company details. *)

open Graphql_select

type t = Types.mailing_address

(** The first line of the address. Typically the street address or PO Box number. *)
let address1 : (string option, t) Selection.t =
  Field.scalar "address1" "String" Field.named Jsont.string

(** The second line of the address. Typically the number of the apartment, suite, or unit. *)
let address2 : (string option, t) Selection.t =
  Field.scalar "address2" "String" Field.named Jsont.string

(** The name of the city, district, village, or town. *)
let city : (string option, t) Selection.t =
  Field.scalar "city" "String" Field.named Jsont.string

(** The name of the customer's company or organization. *)
let company : (string option, t) Selection.t =
  Field.scalar "company" "String" Field.named Jsont.string

(** The name of the country. *)
let country : (string option, t) Selection.t =
  Field.scalar "country" "String" Field.named Jsont.string

include (
  struct
    let country_code : (string option, t) Selection.t =
      Field.scalar "countryCode" "String" Field.named Jsont.string
  end :
    sig
      val country_code : (string option, t) Selection.t
      [@@ocaml.deprecated "Use `countryCodeV2` instead."]
      (** The two-letter code for the country of the address.

For example, US. *)
    end)

(** The two-letter code for the country of the address.

For example, US. *)
let country_code_v2 : (Types.country_code option, t) Selection.t =
  Field.scalar "countryCodeV2" "CountryCode" Field.named Country_code.jsont

(** The date and time when the customer address was created. Returns null for an address that isn't a saved customer address, such as an order's or a cart's address. *)
let created_at : (Ptime.t option, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.named Scalar.date_time

(** The first name of the customer. *)
let first_name : (string option, t) Selection.t =
  Field.scalar "firstName" "String" Field.named Jsont.string

(** A formatted version of the address, customized by the provided arguments.

{ul
 {- [with_name]: Whether to include the customer's name in the formatted address.}
 {- [with_company]: Whether to include the customer's company in the formatted address.}} *)
let formatted ?with_name ?with_company () : (string list, t) Selection.t =
  Field.scalar "formatted" "String"
    Field.(non_null (list (non_null named)))
    ~args:
      [
        Field.opt "withName" "Boolean" Jsont.bool with_name;
        Field.opt "withCompany" "Boolean" Jsont.bool with_company;
      ]
    Jsont.string

(** A comma-separated list of the values for city, province, and country. *)
let formatted_area : (string option, t) Selection.t =
  Field.scalar "formattedArea" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The last name of the customer. *)
let last_name : (string option, t) Selection.t =
  Field.scalar "lastName" "String" Field.named Jsont.string

(** The latitude coordinate of the customer address. *)
let latitude : (float option, t) Selection.t =
  Field.scalar "latitude" "Float" Field.named Jsont.number

(** The longitude coordinate of the customer address. *)
let longitude : (float option, t) Selection.t =
  Field.scalar "longitude" "Float" Field.named Jsont.number

(** The full name of the customer, based on firstName and lastName. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** A unique phone number for the customer.

Formatted using E.164 standard. For example, {e +16135551111}. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** The region of the address, such as the province, state, or district. *)
let province : (string option, t) Selection.t =
  Field.scalar "province" "String" Field.named Jsont.string

(** The alphanumeric code for the region.

For example, ON. *)
let province_code : (string option, t) Selection.t =
  Field.scalar "provinceCode" "String" Field.named Jsont.string

(** The zip or postal code of the address. *)
let zip : (string option, t) Selection.t =
  Field.scalar "zip" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [MailingAddress] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MailingAddress" sel ids
