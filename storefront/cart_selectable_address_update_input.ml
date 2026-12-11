(** The input object [CartSelectableAddressUpdateInput].

The input fields to update a line item on a cart. *)

open Graphql_select

type t = Types.cart_selectable_address_update_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The id of the selectable address.}
 {- [address]: Exactly one kind of delivery address.}
 {- [selected]: Sets exactly one address as pre-selected for the buyer.}
 {- [one_time_use]: When true, this delivery address will not be associated with the buyer after a successful checkout.}
 {- [validation_strategy]: Defines what kind of address validation is requested. Doesn't apply to addresses copied with [copyFromCustomerAddressId], which are copied as-is. Validation can be requested on later delivery address updates and always occurs in checkout.}} *)
let make ~id ?address ?selected ?one_time_use ?validation_strategy () : t =
  Input.make
    [
      Input.field "id" Id.jsont id;
      Input.opt "address" Input.jsont
        (address : Types.cart_address_input option);
      Input.opt "selected" Jsont.bool selected;
      Input.opt "oneTimeUse" Jsont.bool one_time_use;
      Input.opt "validationStrategy" Delivery_address_validation_strategy.jsont
        validation_strategy;
    ]

(** [clear_address t] is [t] with [address] set to [null]. *)
let clear_address (t : t) : t = Input.clear "address" t

(** [clear_selected t] is [t] with [selected] set to [null]. *)
let clear_selected (t : t) : t = Input.clear "selected" t

(** [clear_one_time_use t] is [t] with [oneTimeUse] set to [null]. *)
let clear_one_time_use (t : t) : t = Input.clear "oneTimeUse" t

(** [clear_validation_strategy t] is [t] with [validationStrategy] set to [null]. *)
let clear_validation_strategy (t : t) : t = Input.clear "validationStrategy" t
