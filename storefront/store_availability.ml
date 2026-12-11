(** The object type [StoreAvailability].

Inventory information for a product variant at a physical store location. Includes stock availability, quantity on hand, and estimated pickup readiness time. When the location offers local pickup, availability also includes inventory that can be moved to it through a store transfer route, so a variant can be available for pickup with no on-hand stock at the location.

Local pickup is {{:https://help.shopify.com/manual/shipping/setting-up-and-managing-your-shipping/local-methods/local-pickup} configured in the store's shipping settings}, and a returned location isn't guaranteed to offer it. Results can be sorted by proximity to a customer's location using the [near] argument on the {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant#field-ProductVariant.fields.storeAvailability} [ProductVariant.storeAvailability]} connection.

Learn more about {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections/local-pickup} supporting local pickup on storefronts}. *)

open Graphql_select

type t = Types.store_availability

(** Whether the product variant is available at this location. This is [true] when the variant is in stock here, can be supplied through a store transfer from another location when this location offers local pickup, or is sold with untracked or oversellable inventory (its inventory isn't tracked, or its inventory policy allows continuing to sell when out of stock). As a result, [available] can be [true] even when [quantityAvailable] is [0] or less. It doesn't mean the location offers local pickup. *)
let available : (bool, t) Selection.t =
  Field.scalar "available" "Boolean" Field.(non_null named) Jsont.bool

(** The location where this product variant is stocked at. *)
let location (sel : ('a, Types.location) Selection.t) : ('a, t) Selection.t =
  Field.obj "location" "Location" Field.(non_null named) sel

(** Returns the estimated amount of time it takes for pickup to be ready (Example: Usually ready in 24 hours). When the variant is out of stock at this location and supplied through a store transfer, this reflects the estimated transfer transit time when available, otherwise it falls back to the location's standard pickup processing time. *)
let pick_up_time : (string, t) Selection.t =
  Field.scalar "pickUpTime" "String" Field.(non_null named) Jsont.string

(** The quantity of the product variant physically in stock at this location. This counts on-hand inventory only and excludes inventory available through a store transfer, so it can be [0] while [available] is [true]. *)
let quantity_available : (int, t) Selection.t =
  Field.scalar "quantityAvailable" "Int" Field.(non_null named) Scalar.small_int
