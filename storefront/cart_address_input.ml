(** The input object [CartAddressInput].

Specifies a delivery address for a cart. Provide either a {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartAddressInput#fields-deliveryAddress} [deliveryAddress]} with full address details, or a {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartAddressInput#fields-copyFromCustomerAddressId} [copyFromCustomerAddressId]} to copy from an existing customer address. Used by {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartSelectableAddressInput} [CartSelectableAddressInput]} and {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartSelectableAddressUpdateInput} [CartSelectableAddressUpdateInput]}. *)

open Graphql_select

type t = Types.cart_address_input

(** [make ()] is the input object with the fields given.

{ul
 {- [delivery_address]: A delivery address stored on this cart.}
 {- [copy_from_customer_address_id]: Copies details from the customer address to an address on this cart. The address is copied as-is, regardless of [validationStrategy]. Validation can be requested on later delivery address updates and always occurs in checkout.}} *)
let make ?delivery_address ?copy_from_customer_address_id () : t =
  Input.make
    [
      Input.opt "deliveryAddress" Input.jsont
        (delivery_address : Types.cart_delivery_address_input option);
      Input.opt "copyFromCustomerAddressId" Id.jsont
        copy_from_customer_address_id;
    ]

(** [clear_delivery_address t] is [t] with [deliveryAddress] set to [null]. *)
let clear_delivery_address (t : t) : t = Input.clear "deliveryAddress" t

(** [clear_copy_from_customer_address_id t] is [t] with [copyFromCustomerAddressId] set to [null]. *)
let clear_copy_from_customer_address_id (t : t) : t =
  Input.clear "copyFromCustomerAddressId" t
