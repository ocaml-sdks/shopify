(** The object type [MailingAddress].

A physical mailing address. For example, a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer} [Customer]}'s default address and an {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order} [Order]}'s billing address are both mailing addresses. Stores standard address components, customer name information, and company details.

The address includes geographic coordinates ({{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MailingAddress#field-MailingAddress.fields.latitude} [latitude]} and {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MailingAddress#field-MailingAddress.fields.longitude} [longitude]}). You can format addresses for display using the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/MailingAddress#field-MailingAddress.fields.formatted} [formatted]} field with options to include or exclude name and company information. *)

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

(** The two-letter code for the country of the address.

For example, US. *)
let country_code_v2 : (Types.country_code option, t) Selection.t =
  Field.scalar "countryCodeV2" "CountryCode" Field.named Country_code.jsont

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

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The last name of the customer. *)
let last_name : (string option, t) Selection.t =
  Field.scalar "lastName" "String" Field.named Jsont.string

(** The full name of the customer, based on firstName and lastName. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** A unique phone number for the customer. *)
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
