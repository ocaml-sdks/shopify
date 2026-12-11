(** The object type [CartDeliveryPreference].

A set of preferences tied to the buyer interacting with the cart. Preferences are used to prefill fields in at checkout to streamline information collection. Preferences are not synced back to the cart if they are overwritten. *)

open Graphql_select

type t = Types.cart_delivery_preference

(** Preferred location used to find the closest pick up point based on coordinates. *)
let coordinates
    (sel : ('a, Types.cart_delivery_coordinates_preference) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "coordinates" "CartDeliveryCoordinatesPreference" Field.named sel

(** The preferred delivery methods such as shipping, local pickup or through pickup points. *)
let delivery_method :
    (Types.preference_delivery_method_type list, t) Selection.t =
  Field.scalar "deliveryMethod" "PreferenceDeliveryMethodType"
    Field.(non_null (list (non_null named)))
    Preference_delivery_method_type.jsont

(** The pickup handle prefills checkout fields with the location for either local pickup or pickup points delivery methods. It accepts both location ID for local pickup and external IDs for pickup points. *)
let pickup_handle : (string list, t) Selection.t =
  Field.scalar "pickupHandle" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string
