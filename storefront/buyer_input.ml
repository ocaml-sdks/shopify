(** The input object [BuyerInput].

Identifies a B2B buyer for the {{:https://shopify.dev/docs/storefronts/headless/bring-your-own-stack/b2b} [@inContext]} directive. Pass this input to contextualize Storefront API queries with data like B2B-specific pricing, quantity rules, and quantity price breaks.

For B2B customers with access to multiple company locations, include the {{:https://shopify.dev/docs/api/storefront/latest/input-objects/BuyerInput#fields-companyLocationId} [companyLocationId]} to specify which location they're purchasing for. *)

open Graphql_select

type t = Types.buyer_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~customer_access_token () |> clear_company_location_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [customer_access_token]: The customer access token retrieved from the {{:https://shopify.dev/docs/api/customer#step-obtain-access-token} Customer Accounts API}.}
 {- [company_location_id]: The identifier of the company location.}} *)
let make ~customer_access_token ?company_location_id () : t =
  Input.make
    [
      Input.field "customerAccessToken" Jsont.string customer_access_token;
      Input.opt "companyLocationId" Id.jsont company_location_id;
    ]

(** [clear_company_location_id t] is [t] with the field [companyLocationId] set to [null], whatever [make] gave it. This is not the same as leaving [~company_location_id] out of [make]: see {!make}. *)
let clear_company_location_id (t : t) : t = Input.clear "companyLocationId" t
