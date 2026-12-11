(** The object type [LocationAddress].

Represents the address of a location. *)

open Graphql_select

type t = Types.location_address

(** The first line of the address for the location. *)
let address1 : (string option, t) Selection.t =
  Field.scalar "address1" "String" Field.named Jsont.string

(** The second line of the address for the location. *)
let address2 : (string option, t) Selection.t =
  Field.scalar "address2" "String" Field.named Jsont.string

(** The city of the location. *)
let city : (string option, t) Selection.t =
  Field.scalar "city" "String" Field.named Jsont.string

(** The country of the location. *)
let country : (string option, t) Selection.t =
  Field.scalar "country" "String" Field.named Jsont.string

(** The country code of the location. *)
let country_code : (string option, t) Selection.t =
  Field.scalar "countryCode" "String" Field.named Jsont.string

(** A formatted version of the address for the location. *)
let formatted : (string list, t) Selection.t =
  Field.scalar "formatted" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The latitude coordinates of the location. *)
let latitude : (float option, t) Selection.t =
  Field.scalar "latitude" "Float" Field.named Jsont.number

(** The longitude coordinates of the location. *)
let longitude : (float option, t) Selection.t =
  Field.scalar "longitude" "Float" Field.named Jsont.number

(** The phone number of the location. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** The province of the location. *)
let province : (string option, t) Selection.t =
  Field.scalar "province" "String" Field.named Jsont.string

(** The code for the province, state, or district of the address of the location. *)
let province_code : (string option, t) Selection.t =
  Field.scalar "provinceCode" "String" Field.named Jsont.string

(** The ZIP code of the location. *)
let zip : (string option, t) Selection.t =
  Field.scalar "zip" "String" Field.named Jsont.string
