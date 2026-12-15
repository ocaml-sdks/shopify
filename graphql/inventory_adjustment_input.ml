(** The input object [InventoryAdjustmentInput].

The input fields required to adjust the available quantity of a product variant at a location. *)

open Graphql_select

type t = Types.inventory_adjustment_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~location_id () |> clear_adjustment]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [location_id]: The ID of the location where the available quantity should be adjusted.}
 {- [adjustment]: The adjustment of the available quantity at the location. If the value is [null], then the product variant is no longer stocked at the location.}
 {- [change_from_quantity]: The quantity to compare against before applying the delta. This field is mandatory- you must explicitly pass in a value (even if it's [null]), or else you will get an error.}} *)
let make ~location_id ?adjustment ?change_from_quantity () : t =
  Input.make
    [
      Input.field "locationId" Id.jsont location_id;
      Input.opt "adjustment" Scalar.small_int adjustment;
      Input.opt "changeFromQuantity" Scalar.small_int change_from_quantity;
    ]

(** [clear_adjustment t] is [t] with the field [adjustment] set to [null], whatever [make] gave it. This is not the same as leaving [~adjustment] out of [make]: see {!make}. *)
let clear_adjustment (t : t) : t = Input.clear "adjustment" t

(** [clear_change_from_quantity t] is [t] with the field [changeFromQuantity] set to [null], whatever [make] gave it. This is not the same as leaving [~change_from_quantity] out of [make]: see {!make}. *)
let clear_change_from_quantity (t : t) : t = Input.clear "changeFromQuantity" t
