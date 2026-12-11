(** The input object [CartDeliveryPreferenceInput].

Delivery preferences can be used to prefill the delivery section at checkout. *)

open Graphql_select

type t = Types.cart_delivery_preference_input

(** [make ()] is the input object with the fields given.

{ul
 {- [delivery_method]: The preferred delivery methods such as shipping, local pickup or through pickup points.

The input must not contain more than [250] values.}
 {- [pickup_handle]: The pickup handle prefills checkout fields with the location for either local pickup or pickup points delivery methods. It accepts both location ID for local pickup and external IDs for pickup points.

The input must not contain more than [250] values.}
 {- [coordinates]: The coordinates of a delivery location in order of preference.}} *)
let make ?delivery_method ?pickup_handle ?coordinates () : t =
  Input.make
    [
      Input.opt "deliveryMethod"
        (Jsont.list Preference_delivery_method_type.jsont)
        delivery_method;
      Input.opt "pickupHandle" (Jsont.list Jsont.string) pickup_handle;
      Input.opt "coordinates" Input.jsont
        (coordinates : Types.cart_delivery_coordinates_preference_input option);
    ]

(** [clear_delivery_method t] is [t] with [deliveryMethod] set to [null]. *)
let clear_delivery_method (t : t) : t = Input.clear "deliveryMethod" t

(** [clear_pickup_handle t] is [t] with [pickupHandle] set to [null]. *)
let clear_pickup_handle (t : t) : t = Input.clear "pickupHandle" t

(** [clear_coordinates t] is [t] with [coordinates] set to [null]. *)
let clear_coordinates (t : t) : t = Input.clear "coordinates" t
