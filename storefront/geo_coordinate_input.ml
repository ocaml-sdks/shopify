(** The input object [GeoCoordinateInput].

The input fields used to specify a geographical location. *)

open Graphql_select

type t = Types.geo_coordinate_input

(** [make ()] is the input object with the fields given.

{ul
 {- [latitude]: The coordinate's latitude value.}
 {- [longitude]: The coordinate's longitude value.}} *)
let make ~latitude ~longitude () : t =
  Input.make
    [
      Input.field "latitude" Jsont.number latitude;
      Input.field "longitude" Jsont.number longitude;
    ]
