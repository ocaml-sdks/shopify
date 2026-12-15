(** The input object [InventoryItemMeasurementInput].

The input fields for an inventory item measurement. *)

open Graphql_select

type t = Types.inventory_item_measurement_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_weight]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [weight]: The weight of the inventory item.}
 {- [shipping_package_id]: Shipping package associated with inventory item.}} *)
let make ?weight ?shipping_package_id () : t =
  Input.make
    [
      Input.opt "weight" Input.jsont (weight : Types.weight_input option);
      Input.opt "shippingPackageId" Id.jsont shipping_package_id;
    ]

(** [clear_weight t] is [t] with the field [weight] set to [null], whatever [make] gave it. This is not the same as leaving [~weight] out of [make]: see {!make}. *)
let clear_weight (t : t) : t = Input.clear "weight" t

(** [clear_shipping_package_id t] is [t] with the field [shippingPackageId] set to [null], whatever [make] gave it. This is not the same as leaving [~shipping_package_id] out of [make]: see {!make}. *)
let clear_shipping_package_id (t : t) : t = Input.clear "shippingPackageId" t
