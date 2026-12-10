(** The input object [InventoryLevelInput].

The input fields for an inventory level. *)

open Graphql_select

type t = Types.inventory_level_input

(** [make ()] is the input object with the fields given.

{ul
 {- [available_quantity]: The available quantity of an inventory item at a location.}
 {- [location_id]: The ID of a location associated with the inventory level.}} *)
let make ~available_quantity ~location_id () : t =
  Input.make
    [
      Input.field "availableQuantity" Scalar.small_int available_quantity;
      Input.field "locationId" Id.jsont location_id;
    ]
