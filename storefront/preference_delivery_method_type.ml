(** The enum [PreferenceDeliveryMethodType].

The preferred delivery methods such as shipping, local pickup or through pickup points.

{ul
 {- [`SHIPPING]: A delivery method used to send items directly to a buyer’s specified address.}
 {- [`PICK_UP]: A delivery method used to let buyers receive items directly from a specific location within an area.}
 {- [`PICKUP_POINT]: A delivery method used to let buyers collect purchases at designated locations like parcel lockers.}} *)

type t = Types.preference_delivery_method_type

let to_string : t -> string = function
  | `SHIPPING -> "SHIPPING"
  | `PICK_UP -> "PICK_UP"
  | `PICKUP_POINT -> "PICKUP_POINT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SHIPPING" -> `SHIPPING
  | "PICK_UP" -> `PICK_UP
  | "PICKUP_POINT" -> `PICKUP_POINT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PreferenceDeliveryMethodType" ~dec:of_string
         ~enc:to_string Jsont.string))
