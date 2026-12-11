(** The input object [CartAddressInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

Specifies a delivery address for a cart. Provide either a {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartAddressInput#fields-deliveryAddress} [deliveryAddress]} with full address details, or a {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartAddressInput#fields-copyFromCustomerAddressId} [copyFromCustomerAddressId]} to copy from an existing customer address. Used by {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartSelectableAddressInput} [CartSelectableAddressInput]} and {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartSelectableAddressUpdateInput} [CartSelectableAddressUpdateInput]}. *)

open Graphql_select

type t = Types.cart_address_input

(** [delivery_address v] is the input object whose one field is [deliveryAddress], set to [v].

A delivery address stored on this cart. *)
let delivery_address (v : Types.cart_delivery_address_input) : t =
  Input.make [ Input.field "deliveryAddress" Input.jsont v ]

(** [copy_from_customer_address_id v] is the input object whose one field is [copyFromCustomerAddressId], set to [v].

Copies details from the customer address to an address on this cart. The address is copied as-is, regardless of [validationStrategy]. Validation can be requested on later delivery address updates and always occurs in checkout. *)
let copy_from_customer_address_id (v : _ Id.t) : t =
  Input.make [ Input.field "copyFromCustomerAddressId" Id.jsont v ]
