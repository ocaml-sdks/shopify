(** The input object [InventoryItemMeasurementInput].

The input fields for an inventory item measurement. *)

open Graphql_select

type t = Types.inventory_item_measurement_input

(** [make ()] is the input object with the fields given.

{ul
 {- [weight]: The weight of the inventory item.}
 {- [shipping_package_id]: Shipping package associated with inventory item.}} *)
let make ?weight ?shipping_package_id () : t =
  Input.make
    [
      Input.opt "weight" Input.jsont (weight : Types.weight_input option);
      Input.opt "shippingPackageId" Id.jsont shipping_package_id;
    ]

(** [clear_weight t] is [t] with [weight] set to [null]. *)
let clear_weight (t : t) : t = Input.clear "weight" t

(** [clear_shipping_package_id t] is [t] with [shippingPackageId] set to [null]. *)
let clear_shipping_package_id (t : t) : t = Input.clear "shippingPackageId" t
