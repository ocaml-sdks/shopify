(** The input object [CartDeliveryPreferenceInput].

Delivery preferences can be used to prefill the delivery section at checkout. *)

open Graphql_select

type t = Types.cart_delivery_preference_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_delivery_method]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_delivery_method t] is [t] with the field [deliveryMethod] set to [null], whatever [make] gave it. This is not the same as leaving [~delivery_method] out of [make]: see {!make}. *)
let clear_delivery_method (t : t) : t = Input.clear "deliveryMethod" t

(** [clear_pickup_handle t] is [t] with the field [pickupHandle] set to [null], whatever [make] gave it. This is not the same as leaving [~pickup_handle] out of [make]: see {!make}. *)
let clear_pickup_handle (t : t) : t = Input.clear "pickupHandle" t

(** [clear_coordinates t] is [t] with the field [coordinates] set to [null], whatever [make] gave it. This is not the same as leaving [~coordinates] out of [make]: see {!make}. *)
let clear_coordinates (t : t) : t = Input.clear "coordinates" t
