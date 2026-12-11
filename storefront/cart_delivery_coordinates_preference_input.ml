(** The input object [CartDeliveryCoordinatesPreferenceInput].

Preferred location used to find the closest pick up point based on coordinates. *)

open Graphql_select

type t = Types.cart_delivery_coordinates_preference_input

(** [make ()] is the input object with the fields given.

{ul
 {- [latitude]: The geographic latitude for a given location. Coordinates are required in order to set pickUpHandle for pickup points.}
 {- [longitude]: The geographic longitude for a given location. Coordinates are required in order to set pickUpHandle for pickup points.}
 {- [country_code]: The two-letter code for the country of the preferred location.

For example, US.}} *)
let make ~latitude ~longitude ~country_code () : t =
  Input.make
    [
      Input.field "latitude" Jsont.number latitude;
      Input.field "longitude" Jsont.number longitude;
      Input.field "countryCode" Country_code.jsont country_code;
    ]
