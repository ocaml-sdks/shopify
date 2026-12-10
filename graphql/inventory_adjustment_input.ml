(** The input object [InventoryAdjustmentInput].

The input fields required to adjust the available quantity of a product variant at a location. *)

open Graphql_select

type t = Types.inventory_adjustment_input

(** [make ()] is the input object with the fields given.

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

(** [clear_adjustment t] is [t] with [adjustment] set to [null]. *)
let clear_adjustment (t : t) : t = Input.clear "adjustment" t

(** [clear_change_from_quantity t] is [t] with [changeFromQuantity] set to [null]. *)
let clear_change_from_quantity (t : t) : t = Input.clear "changeFromQuantity" t
