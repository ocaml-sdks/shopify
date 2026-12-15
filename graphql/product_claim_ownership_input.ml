(** The input object [ProductClaimOwnershipInput].

The input fields to claim ownership for Product features such as Bundles. *)

open Graphql_select

type t = Types.product_claim_ownership_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_bundles]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [bundles]: Claiming ownership of bundles lets the app render a custom UI for the bundles' card on the products details page in the Shopify admin.

Bundle ownership can only be claimed when creating the product. If you create [ProductVariantComponents] in any of its product variants, then the bundle ownership is automatically assigned to the app making the call.

{{:https://shopify.dev/docs/apps/selling-strategies/bundles/product-config} Learn more}.}} *)
let make ?bundles () : t = Input.make [ Input.opt "bundles" Jsont.bool bundles ]

(** [clear_bundles t] is [t] with the field [bundles] set to [null], whatever [make] gave it. This is not the same as leaving [~bundles] out of [make]: see {!make}. *)
let clear_bundles (t : t) : t = Input.clear "bundles" t
