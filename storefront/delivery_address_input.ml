(** The input object [DeliveryAddressInput].

The input fields for delivery address preferences. *)

open Graphql_select

type t = Types.delivery_address_input

(** [make ()] is the input object with the fields given.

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

(** [clear_delivery_address t] is [t] with [deliveryAddress] set to [null]. *)
let clear_delivery_address (t : t) : t = Input.clear "deliveryAddress" t

(** [clear_one_time_use t] is [t] with [oneTimeUse] set to [null]. *)
let clear_one_time_use (t : t) : t = Input.clear "oneTimeUse" t

(** [clear_delivery_address_validation_strategy t] is [t] with [deliveryAddressValidationStrategy] set to [null]. *)
let clear_delivery_address_validation_strategy (t : t) : t =
  Input.clear "deliveryAddressValidationStrategy" t

(** [clear_customer_address_id t] is [t] with [customerAddressId] set to [null]. *)
let clear_customer_address_id (t : t) : t = Input.clear "customerAddressId" t
