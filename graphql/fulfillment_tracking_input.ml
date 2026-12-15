(** The input object [FulfillmentTrackingInput].

The input fields that specify all possible fields for tracking information.

Note: If you provide the [url] field, you should not provide the [urls] field.

If you provide the [number] field, you should not provide the [numbers] field.

If you provide the [url] field, you should provide the [number] field.

If you provide the [urls] field, you should provide the [numbers] field. *)

open Graphql_select

type t = Types.fulfillment_tracking_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_number]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [number]: The tracking number of the fulfillment.

The tracking number will be clickable in the interface if one of the following applies (the highest in the list has the highest priority):

{ul
{- Tracking url provided in the [url] field.}
{- {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentTrackingInfo#supported-tracking-companies} Shopify-known tracking company name} specified in the [company] field. Shopify will build the tracking URL automatically based on the tracking number specified.}
{- The tracking number has a Shopify-known format. Shopify will guess the tracking provider and build the tracking url based on the tracking number format. Not all tracking carriers are supported, and multiple tracking carriers may use similarly formatted tracking numbers. This can result in an invalid tracking URL. It is highly recommended that you send the tracking company and the tracking URL.}}}
 {- [url]: The URL to track the fulfillment.

The tracking URL is displayed in the merchant's admin on the order page. The tracking URL is displayed in the shipping confirmation email, which can optionally be sent to the customer. When accounts are enabled, it's also displayed in the customer's order history.

The URL must be an {{:https://datatracker.ietf.org/doc/html/rfc3986} RFC 3986} and {{:https://datatracker.ietf.org/doc/html/rfc3987} RFC 3987}-compliant URI string. For example, ["https://www.myshipping.com/track/?tracknumbers=TRACKING_NUMBER"] is a valid URL. It includes a scheme ([https]) and a host ([myshipping.com]).}
 {- [company]: The name of the tracking company.

If you specify a tracking company name from {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentTrackingInfo#supported-tracking-companies} the list}, Shopify will automatically build tracking URLs for all provided tracking numbers, which will make the tracking numbers clickable in the interface. This doesn't mean that Shopify automatically updates the fulfillment's [shipment_status] field in Admin. The same tracking company will be applied to all tracking numbers specified.

For tracking companies whose [shipment_status] field is updated automatically, see {{:https://help.shopify.com/manual/fulfillment/fulfilling-orders/single-fulfillment#supported-tracking-carriers} Supported carriers for shipment tracking} in the Shopify Help Center. The Help Center shows carrier names as merchants see them, which can differ from the API values. When you send a tracking company, use the name from {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentTrackingInfo#supported-tracking-companies} the list}.

Note: Send the tracking company name exactly as written in {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentTrackingInfo#supported-tracking-companies} the list} (capitalization matters).}
 {- [numbers]: The tracking numbers of the fulfillment, one or many.

With multiple tracking numbers, you can provide tracking information for all shipments associated with the fulfillment, if there are more than one. For example, if you're shipping assembly parts of one furniture item in several boxes.

Tracking numbers will be clickable in the interface if one of the following applies (the highest in the list has the highest priority):

{ul
{- Tracking URLs provided in the [urls] field. The tracking URLs will be matched to the tracking numbers based on their positions in the arrays.}
{- {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentTrackingInfo#supported-tracking-companies} Shopify-known tracking company name} specified in the [company] field. Shopify will build tracking URLs automatically for all tracking numbers specified. The same tracking company will be applied to all tracking numbers.}
{- Tracking numbers have a Shopify-known format. Shopify will guess tracking providers and build tracking URLs based on the tracking number formats. Not all tracking carriers are supported, and multiple tracking carriers may use similarly formatted tracking numbers. This can result in an invalid tracking URL. It is highly recommended that you send the tracking company and the tracking URLs.}}}
 {- [urls]: The URLs to track the fulfillment, one or many.

The tracking URLs are displayed in the merchant's admin on the order page. The tracking URLs are displayed in the shipping confirmation email, which can optionally be sent to the customer. When accounts are enabled, the tracking URLs are also displayed in the customer's order history.

If you're not specifying a {{:https://shopify.dev/api/admin-graphql/latest/objects/FulfillmentTrackingInfo#supported-tracking-companies} Shopify-known} tracking company name in the [company] field, then provide tracking URLs for all tracking numbers from the [numbers] field.

Tracking URLs from the [urls] array field are being matched with the tracking numbers from the [numbers] array field correspondingly their positions in the arrays.

Each URL must be an {{:https://datatracker.ietf.org/doc/html/rfc3986} RFC 3986} and {{:https://datatracker.ietf.org/doc/html/rfc3987} RFC 3987}-compliant URI string. For example, ["https://www.myshipping.com/track/?tracknumbers=TRACKING_NUMBER"] is a valid URL. It includes a scheme ([https]) and a host ([myshipping.com]).}} *)
let make ?number ?url ?company ?numbers ?urls () : t =
  Input.make
    [
      Input.opt "number" Jsont.string number;
      Input.opt "url" Url.jsont url;
      Input.opt "company" Jsont.string company;
      Input.opt "numbers" (Jsont.list Jsont.string) numbers;
      Input.opt "urls" (Jsont.list Url.jsont) urls;
    ]

(** [clear_number t] is [t] with the field [number] set to [null], whatever [make] gave it. This is not the same as leaving [~number] out of [make]: see {!make}. *)
let clear_number (t : t) : t = Input.clear "number" t

(** [clear_url t] is [t] with the field [url] set to [null], whatever [make] gave it. This is not the same as leaving [~url] out of [make]: see {!make}. *)
let clear_url (t : t) : t = Input.clear "url" t

(** [clear_company t] is [t] with the field [company] set to [null], whatever [make] gave it. This is not the same as leaving [~company] out of [make]: see {!make}. *)
let clear_company (t : t) : t = Input.clear "company" t

(** [clear_numbers t] is [t] with the field [numbers] set to [null], whatever [make] gave it. This is not the same as leaving [~numbers] out of [make]: see {!make}. *)
let clear_numbers (t : t) : t = Input.clear "numbers" t

(** [clear_urls t] is [t] with the field [urls] set to [null], whatever [make] gave it. This is not the same as leaving [~urls] out of [make]: see {!make}. *)
let clear_urls (t : t) : t = Input.clear "urls" t
