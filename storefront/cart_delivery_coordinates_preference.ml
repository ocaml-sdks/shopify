(** The object type [CartDeliveryCoordinatesPreference].

Preferred location used to find the closest pick up point based on coordinates. *)

open Graphql_select

type t = Types.cart_delivery_coordinates_preference

(** The two-letter code for the country of the preferred location.

For example, US. *)
let country_code : (Types.country_code, t) Selection.t =
  Field.scalar "countryCode" "CountryCode"
    Field.(non_null named)
    Country_code.jsont

(** The geographic latitude for a given location. Coordinates are required in order to set pickUpHandle for pickup points. *)
let latitude : (float, t) Selection.t =
  Field.scalar "latitude" "Float" Field.(non_null named) Jsont.number

(** The geographic longitude for a given location. Coordinates are required in order to set pickUpHandle for pickup points. *)
let longitude : (float, t) Selection.t =
  Field.scalar "longitude" "Float" Field.(non_null named) Jsont.number
