(** The input object [CartBuyerIdentityInput].

The input fields for identifying the buyer associated with a cart. Buyer identity determines {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/markets/international-pricing} international pricing} and should match the customer's shipping address.

Used by {{:https://shopify.dev/docs/api/storefront/current/mutations/cartCreate} [cartCreate]} and {{:https://shopify.dev/docs/api/storefront/current/mutations/cartBuyerIdentityUpdate} [cartBuyerIdentityUpdate]} to set contact information, location, and checkout preferences.

Note: Preferences prefill fields at checkout but don't sync back to the cart if overwritten. *)

open Graphql_select

type t = Types.cart_buyer_identity_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_email]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [email]: The email address of the buyer that is interacting with the cart.}
 {- [phone]: The phone number of the buyer that is interacting with the cart.}
 {- [company_location_id]: The company location of the buyer that is interacting with the cart.}
 {- [country_code]: The country where the buyer is located.}
 {- [customer_access_token]: The access token used to identify the customer associated with the cart.}
 {- [preferences]: A set of preferences tied to the buyer interacting with the cart. Preferences are used to prefill fields in at checkout to streamline information collection. Preferences are not synced back to the cart if they are overwritten.}} *)
let make ?email ?phone ?company_location_id ?country_code ?customer_access_token
    ?preferences () : t =
  Input.make
    [
      Input.opt "email" Jsont.string email;
      Input.opt "phone" Jsont.string phone;
      Input.opt "companyLocationId" Id.jsont company_location_id;
      Input.opt "countryCode" Country_code.jsont country_code;
      Input.opt "customerAccessToken" Jsont.string customer_access_token;
      Input.opt "preferences" Input.jsont
        (preferences : Types.cart_preferences_input option);
    ]

(** [clear_email t] is [t] with the field [email] set to [null], whatever [make] gave it. This is not the same as leaving [~email] out of [make]: see {!make}. *)
let clear_email (t : t) : t = Input.clear "email" t

(** [clear_phone t] is [t] with the field [phone] set to [null], whatever [make] gave it. This is not the same as leaving [~phone] out of [make]: see {!make}. *)
let clear_phone (t : t) : t = Input.clear "phone" t

(** [clear_company_location_id t] is [t] with the field [companyLocationId] set to [null], whatever [make] gave it. This is not the same as leaving [~company_location_id] out of [make]: see {!make}. *)
let clear_company_location_id (t : t) : t = Input.clear "companyLocationId" t

(** [clear_country_code t] is [t] with the field [countryCode] set to [null], whatever [make] gave it. This is not the same as leaving [~country_code] out of [make]: see {!make}. *)
let clear_country_code (t : t) : t = Input.clear "countryCode" t

(** [clear_customer_access_token t] is [t] with the field [customerAccessToken] set to [null], whatever [make] gave it. This is not the same as leaving [~customer_access_token] out of [make]: see {!make}. *)
let clear_customer_access_token (t : t) : t =
  Input.clear "customerAccessToken" t

(** [clear_preferences t] is [t] with the field [preferences] set to [null], whatever [make] gave it. This is not the same as leaving [~preferences] out of [make]: see {!make}. *)
let clear_preferences (t : t) : t = Input.clear "preferences" t
