(** The input object [InventoryQuantityInput].

The input fields for the quantity to be set for an inventory item at a location. *)

open Graphql_select

type t = Types.inventory_quantity_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~inventory_item_id ~location_id ~quantity () |> clear_change_from_quantity]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [inventory_item_id]: Specifies the inventory item to which the quantity will be set.}
 {- [location_id]: Specifies the location at which the quantity will be set.}
 {- [quantity]: The quantity to which the inventory quantity will be set.}
 {- [change_from_quantity]: The quantity currently expected at this location, before setting the new quantity.

This field enables a compare-and-swap (CAS) safety check. If the location’s current quantity doesn't match the value you provide, then the mutation fails with a [CHANGE_FROM_QUANTITY_STALE] error. This helps prevent unintended overwrites when the request is based on stale inventory data.

To skip the CAS check, pass [null]. Use this only when your system is the source of truth for this inventory and you don’t need to protect against concurrent updates. This field is mandatory: you must explicitly pass in a value, even if that value is [null], or the mutation returns an error.

For more information, refer to the {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states#compare-and-swap} compare and swap documentation}.}} *)
let make ~inventory_item_id ~location_id ~quantity ?change_from_quantity () : t
    =
  Input.make
    [
      Input.field "inventoryItemId" Id.jsont inventory_item_id;
      Input.field "locationId" Id.jsont location_id;
      Input.field "quantity" Scalar.small_int quantity;
      Input.opt "changeFromQuantity" Scalar.small_int change_from_quantity;
    ]

(** [clear_change_from_quantity t] is [t] with the field [changeFromQuantity] set to [null], whatever [make] gave it. This is not the same as leaving [~change_from_quantity] out of [make]: see {!make}. *)
let clear_change_from_quantity (t : t) : t = Input.clear "changeFromQuantity" t
