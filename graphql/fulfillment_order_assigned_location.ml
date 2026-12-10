(** The object type [FulfillmentOrderAssignedLocation].

The fulfillment order's assigned location. This is the location where the fulfillment is expected to happen.

The fulfillment order's assigned location might change in the following cases:

{ul
{- The fulfillment order has been entirely moved to a new location. For example, the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderMove} fulfillmentOrderMove} mutation has been called, and you see the original fulfillment order in the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderMove#field-fulfillmentordermovepayload-movedfulfillmentorder} movedFulfillmentOrder} field within the mutation's response.}
{- Work on the fulfillment order has not yet begun, which means that the fulfillment order has the {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-open} OPEN}, {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-scheduled} SCHEDULED}, or {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-onhold} ON_HOLD} status, and the shop's location properties might be undergoing edits (for example, in the Shopify admin).}}

If the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fulfillmentOrderMove} fulfillmentOrderMove} mutation has moved the fulfillment order's line items to a new location, but hasn't moved the fulfillment order instance itself, then the original fulfillment order's assigned location doesn't change. This happens if the fulfillment order is being split during the move, or if all line items can be moved to an existing fulfillment order at a new location.

Once the fulfillment order has been taken into work or canceled, which means that the fulfillment order has the {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-inprogress} IN_PROGRESS}, {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-closed} CLOSED}, {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-cancelled} CANCELLED}, or {{:https://shopify.dev/api/admin-graphql/latest/enums/FulfillmentOrderStatus#value-incomplete} INCOMPLETE} status, [FulfillmentOrderAssignedLocation] acts as a snapshot of the shop's location content. Up-to-date shop's location data may be queried through {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentOrderAssignedLocation#field-fulfillmentorderassignedlocation-location} location} connection. *)

open Graphql_select

type t = Types.fulfillment_order_assigned_location

(** The first line of the address for the location. *)
let address1 : (string option, t) Selection.t =
  Field.scalar "address1" "String" Field.named Jsont.string

(** The second line of the address for the location. *)
let address2 : (string option, t) Selection.t =
  Field.scalar "address2" "String" Field.named Jsont.string

(** The city of the location. *)
let city : (string option, t) Selection.t =
  Field.scalar "city" "String" Field.named Jsont.string

(** The two-letter country code of the location. *)
let country_code : (Types.country_code, t) Selection.t =
  Field.scalar "countryCode" "CountryCode"
    Field.(non_null named)
    Country_code.jsont

(** The location where the fulfillment is expected to happen. This value might be different from [FulfillmentOrderAssignedLocation] if the location's attributes were updated after the fulfillment order was taken into work of canceled. *)
let location (sel : ('a, Types.location) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "location" "Location" Field.named sel

(** The name of the location. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The phone number of the location. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** The province of the location. *)
let province : (string option, t) Selection.t =
  Field.scalar "province" "String" Field.named Jsont.string

(** The ZIP code of the location. *)
let zip : (string option, t) Selection.t =
  Field.scalar "zip" "String" Field.named Jsont.string
