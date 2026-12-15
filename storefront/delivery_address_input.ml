(** The input object [DeliveryAddressInput].

The input fields for delivery address preferences. *)

open Graphql_select

type t = Types.delivery_address_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_delivery_address]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [delivery_address]: A delivery address preference of a buyer that is interacting with the cart.}
 {- [one_time_use]: Whether the given delivery address is considered to be a one-time use address. One-time use addresses do not get persisted to the buyer's personal addresses when checking out.}
 {- [delivery_address_validation_strategy]: Defines what kind of address validation is requested.}
 {- [customer_address_id]: The ID of a customer address that is associated with the buyer that is interacting with the cart.}} *)
let make ?delivery_address ?one_time_use ?delivery_address_validation_strategy
    ?customer_address_id () : t =
  Input.make
    [
      Input.opt "deliveryAddress" Input.jsont
        (delivery_address : Types.mailing_address_input option);
      Input.opt "oneTimeUse" Jsont.bool one_time_use;
      Input.opt "deliveryAddressValidationStrategy"
        Delivery_address_validation_strategy.jsont
        delivery_address_validation_strategy;
      Input.opt "customerAddressId" Id.jsont customer_address_id;
    ]

(** [clear_delivery_address t] is [t] with the field [deliveryAddress] set to [null], whatever [make] gave it. This is not the same as leaving [~delivery_address] out of [make]: see {!make}. *)
let clear_delivery_address (t : t) : t = Input.clear "deliveryAddress" t

(** [clear_one_time_use t] is [t] with the field [oneTimeUse] set to [null], whatever [make] gave it. This is not the same as leaving [~one_time_use] out of [make]: see {!make}. *)
let clear_one_time_use (t : t) : t = Input.clear "oneTimeUse" t

(** [clear_delivery_address_validation_strategy t] is [t] with the field [deliveryAddressValidationStrategy] set to [null], whatever [make] gave it. This is not the same as leaving [~delivery_address_validation_strategy] out of [make]: see {!make}. *)
let clear_delivery_address_validation_strategy (t : t) : t =
  Input.clear "deliveryAddressValidationStrategy" t

(** [clear_customer_address_id t] is [t] with the field [customerAddressId] set to [null], whatever [make] gave it. This is not the same as leaving [~customer_address_id] out of [make]: see {!make}. *)
let clear_customer_address_id (t : t) : t = Input.clear "customerAddressId" t
