(** The input object [FulfillmentOrderLineItemInput].

The input fields used to include the quantity of the fulfillment order line item that should be fulfilled. *)

open Graphql_select

type t = Types.fulfillment_order_line_item_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the fulfillment order line item.}
 {- [quantity]: The quantity of the fulfillment order line item.}} *)
let make ~id ~quantity () : t =
  Input.make
    [
      Input.field "id" Id.jsont id;
      Input.field "quantity" Scalar.small_int quantity;
    ]
