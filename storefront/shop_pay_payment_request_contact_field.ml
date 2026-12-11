(** The object type [ShopPayPaymentRequestContactField].

Represents a contact field for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_contact_field

(** The first address line of the contact field. *)
let address1 : (string, t) Selection.t =
  Field.scalar "address1" "String" Field.(non_null named) Jsont.string

(** The second address line of the contact field. *)
let address2 : (string option, t) Selection.t =
  Field.scalar "address2" "String" Field.named Jsont.string

(** The city of the contact field. *)
let city : (string, t) Selection.t =
  Field.scalar "city" "String" Field.(non_null named) Jsont.string

(** The company name of the contact field. *)
let company_name : (string option, t) Selection.t =
  Field.scalar "companyName" "String" Field.named Jsont.string

(** The country of the contact field. *)
let country_code : (string, t) Selection.t =
  Field.scalar "countryCode" "String" Field.(non_null named) Jsont.string

(** The email of the contact field. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The first name of the contact field. *)
let first_name : (string, t) Selection.t =
  Field.scalar "firstName" "String" Field.(non_null named) Jsont.string

(** The first name of the contact field. *)
let last_name : (string, t) Selection.t =
  Field.scalar "lastName" "String" Field.(non_null named) Jsont.string

(** The phone number of the contact field. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** The postal code of the contact field. *)
let postal_code : (string option, t) Selection.t =
  Field.scalar "postalCode" "String" Field.named Jsont.string

(** The province of the contact field. *)
let province_code : (string option, t) Selection.t =
  Field.scalar "provinceCode" "String" Field.named Jsont.string
