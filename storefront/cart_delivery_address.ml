(** The object type [CartDeliveryAddress].

Represents a mailing address for customers and shipping. *)

open Graphql_select

type t = Types.cart_delivery_address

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

(** The two-letter code for the country of the address.

For example, US. *)
let country_code : (string option, t) Selection.t =
  Field.scalar "countryCode" "String" Field.named Jsont.string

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

(** The alphanumeric code for the region.

For example, ON. *)
let province_code : (string option, t) Selection.t =
  Field.scalar "provinceCode" "String" Field.named Jsont.string

(** The zip or postal code of the address. *)
let zip : (string option, t) Selection.t =
  Field.scalar "zip" "String" Field.named Jsont.string
