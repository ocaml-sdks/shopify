(** The input object [CartSelectedDeliveryOptionInput].

The input fields for updating the selected delivery options for a delivery group. *)

open Graphql_select

type t = Types.cart_selected_delivery_option_input

(** [make ()] is the input object with the fields given.

{ul
 {- [delivery_group_id]: The ID of the cart delivery group.}
 {- [delivery_option_handle]: The handle of the selected delivery option.}} *)
let make ~delivery_group_id ~delivery_option_handle () : t =
  Input.make
    [
      Input.field "deliveryGroupId" Id.jsont delivery_group_id;
      Input.field "deliveryOptionHandle" Jsont.string delivery_option_handle;
    ]
