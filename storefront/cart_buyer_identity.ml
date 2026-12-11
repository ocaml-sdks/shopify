(** The object type [CartBuyerIdentity].

Contact information about the buyer interacting with a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} cart}. The buyer's country determines {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/markets/international-pricing} international pricing} and should match their shipping address.

For B2B scenarios, the {{:https://shopify.dev/docs/api/storefront/current/objects/CartBuyerIdentity#field-CartBuyerIdentity.fields.purchasingCompany} [purchasingCompany]} field identifies the company and location on whose behalf a business customer purchases. The {{:https://shopify.dev/docs/api/storefront/current/objects/CartBuyerIdentity#field-CartBuyerIdentity.fields.preferences} [preferences]} field stores delivery and wallet settings that prefill checkout fields to streamline the buying process. *)

open Graphql_select

type t = Types.cart_buyer_identity

(** The country where the buyer is located. *)
let country_code : (Types.country_code option, t) Selection.t =
  Field.scalar "countryCode" "CountryCode" Field.named Country_code.jsont

(** The customer account associated with the cart. *)
let customer (sel : ('a, Types.customer) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "customer" "Customer" Field.named sel

include (
  struct
    let delivery_address_preferences
        (sel : ('a, Types.delivery_address) Selection.t) :
        ('a list, t) Selection.t =
      Field.obj "deliveryAddressPreferences" "DeliveryAddress"
        Field.(non_null (list (non_null named)))
        sel
  end :
    sig
      val delivery_address_preferences :
        ('a, Types.delivery_address) Selection.t -> ('a list, t) Selection.t
      [@@ocaml.deprecated "Use `cart.delivery` instead."]
      (** An ordered set of delivery addresses tied to the buyer that is interacting with the cart. The rank of the preferences is determined by the order of the addresses in the array. Preferences can be used to populate relevant fields in the checkout flow.

As of the [2025-01] release, [buyerIdentity.deliveryAddressPreferences] is deprecated. Delivery addresses are now part of the [CartDelivery] object and managed with three new mutations:

{ul
{- [cartDeliveryAddressAdd]}
{- [cartDeliveryAddressUpdate]}
{- [cartDeliveryAddressDelete]}} *)
    end)

(** The email address of the buyer that's interacting with the cart. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The phone number of the buyer that's interacting with the cart. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** A set of preferences tied to the buyer interacting with the cart. Preferences are used to prefill fields in at checkout to streamline information collection. Preferences are not synced back to the cart if they are overwritten. *)
let preferences (sel : ('a, Types.cart_preferences) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "preferences" "CartPreferences" Field.named sel

(** The purchasing company associated with the cart. *)
let purchasing_company (sel : ('a, Types.purchasing_company) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "purchasingCompany" "PurchasingCompany" Field.named sel
