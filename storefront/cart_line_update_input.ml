(** The input object [CartLineUpdateInput].

The input fields for updating a merchandise line in a cart. Used by the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartLinesUpdate} [cartLinesUpdate]} mutation.

Specify the line item's {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartLineUpdateInput#fields-id} [id]} along with any fields to modify. You can change the quantity, swap the merchandise, update custom attributes, or associate a different selling plan. *)

open Graphql_select

type t = Types.cart_line_update_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: The ID of the merchandise line. Mutually exclusive with [viewKey].}
 {- [view_key]: The [view_key] of the merchandise line, as exposed in Liquid via the cart line [view_key] filter. Mutually exclusive with [id].}
 {- [quantity]: The quantity of the line item.}
 {- [merchandise_id]: The ID of the merchandise for the line item.}
 {- [attributes]: An array of key-value pairs that contains additional information about the merchandise line.

The input must not contain more than [250] values.}
 {- [selling_plan_id]: The ID of the selling plan that the merchandise is being purchased with.}} *)
let make ?id ?view_key ?quantity ?merchandise_id ?attributes ?selling_plan_id ()
    : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "viewKey" Jsont.string view_key;
      Input.opt "quantity" Scalar.small_int quantity;
      Input.opt "merchandiseId" Id.jsont merchandise_id;
      Input.opt "attributes" (Jsont.list Input.jsont)
        (attributes : Types.attribute_input list option);
      Input.opt "sellingPlanId" Id.jsont selling_plan_id;
    ]

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_view_key t] is [t] with the field [viewKey] set to [null], whatever [make] gave it. This is not the same as leaving [~view_key] out of [make]: see {!make}. *)
let clear_view_key (t : t) : t = Input.clear "viewKey" t

(** [clear_quantity t] is [t] with the field [quantity] set to [null], whatever [make] gave it. This is not the same as leaving [~quantity] out of [make]: see {!make}. *)
let clear_quantity (t : t) : t = Input.clear "quantity" t

(** [clear_merchandise_id t] is [t] with the field [merchandiseId] set to [null], whatever [make] gave it. This is not the same as leaving [~merchandise_id] out of [make]: see {!make}. *)
let clear_merchandise_id (t : t) : t = Input.clear "merchandiseId" t

(** [clear_attributes t] is [t] with the field [attributes] set to [null], whatever [make] gave it. This is not the same as leaving [~attributes] out of [make]: see {!make}. *)
let clear_attributes (t : t) : t = Input.clear "attributes" t

(** [clear_selling_plan_id t] is [t] with the field [sellingPlanId] set to [null], whatever [make] gave it. This is not the same as leaving [~selling_plan_id] out of [make]: see {!make}. *)
let clear_selling_plan_id (t : t) : t = Input.clear "sellingPlanId" t
