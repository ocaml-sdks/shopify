(** The input object [CartSelectableAddressInput].

The input fields for a selectable delivery address to present to the buyer. Used by {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartDeliveryInput} [CartDeliveryInput]} when creating a cart with the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartCreate} [cartCreate]} mutation.

You can pre-select an address for the buyer, mark it as one-time use so it isn't saved after checkout, and specify how strictly the address should be validated. *)

open Graphql_select

type t = Types.cart_selectable_address_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~address () |> clear_selected]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [address]: Exactly one kind of delivery address.}
 {- [selected]: Sets exactly one address as pre-selected for the buyer.}
 {- [one_time_use]: When true, this delivery address will not be associated with the buyer after a successful checkout.}
 {- [validation_strategy]: Defines what kind of address validation is requested. Doesn't apply to addresses copied with [copyFromCustomerAddressId], which are copied as-is. Validation can be requested on later delivery address updates and always occurs in checkout.}} *)
let make ~(address : Types.cart_address_input) ?selected ?one_time_use
    ?validation_strategy () : t =
  Input.make
    [
      Input.field "address" Input.jsont address;
      Input.opt "selected" Jsont.bool selected;
      Input.opt "oneTimeUse" Jsont.bool one_time_use;
      Input.opt "validationStrategy" Delivery_address_validation_strategy.jsont
        validation_strategy;
    ]

(** [clear_selected t] is [t] with the field [selected] set to [null], whatever [make] gave it. This is not the same as leaving [~selected] out of [make]: see {!make}. *)
let clear_selected (t : t) : t = Input.clear "selected" t

(** [clear_one_time_use t] is [t] with the field [oneTimeUse] set to [null], whatever [make] gave it. This is not the same as leaving [~one_time_use] out of [make]: see {!make}. *)
let clear_one_time_use (t : t) : t = Input.clear "oneTimeUse" t

(** [clear_validation_strategy t] is [t] with the field [validationStrategy] set to [null], whatever [make] gave it. This is not the same as leaving [~validation_strategy] out of [make]: see {!make}. *)
let clear_validation_strategy (t : t) : t = Input.clear "validationStrategy" t
