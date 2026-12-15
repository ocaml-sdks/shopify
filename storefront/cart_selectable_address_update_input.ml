(** The input object [CartSelectableAddressUpdateInput].

The input fields to update a line item on a cart. *)

open Graphql_select

type t = Types.cart_selectable_address_update_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~id () |> clear_address]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_address t] is [t] with the field [address] set to [null], whatever [make] gave it. This is not the same as leaving [~address] out of [make]: see {!make}. *)
let clear_address (t : t) : t = Input.clear "address" t

(** [clear_selected t] is [t] with the field [selected] set to [null], whatever [make] gave it. This is not the same as leaving [~selected] out of [make]: see {!make}. *)
let clear_selected (t : t) : t = Input.clear "selected" t

(** [clear_one_time_use t] is [t] with the field [oneTimeUse] set to [null], whatever [make] gave it. This is not the same as leaving [~one_time_use] out of [make]: see {!make}. *)
let clear_one_time_use (t : t) : t = Input.clear "oneTimeUse" t

(** [clear_validation_strategy t] is [t] with the field [validationStrategy] set to [null], whatever [make] gave it. This is not the same as leaving [~validation_strategy] out of [make]: see {!make}. *)
let clear_validation_strategy (t : t) : t = Input.clear "validationStrategy" t
