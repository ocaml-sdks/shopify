(** The input object [CartLineInput].

The input fields for adding a merchandise line to a cart. Each line represents a {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} [ProductVariant]} the buyer intends to purchase, along with the quantity and optional {{:https://shopify.dev/docs/api/storefront/current/objects/SellingPlan} [SellingPlan]} for subscriptions.

Used by the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartCreate} [cartCreate]} mutation when creating a cart with initial items, and the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartLinesAdd} [cartLinesAdd]} mutation when adding items to an existing cart. *)

open Graphql_select

type t = Types.cart_line_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~merchandise_id () |> clear_attributes]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [attributes]: An array of key-value pairs that contains additional information about the merchandise line.

The input must not contain more than [250] values.}
 {- [quantity]: The quantity of the merchandise.}
 {- [merchandise_id]: The ID of the merchandise that the buyer intends to purchase.}
 {- [selling_plan_id]: The ID of the selling plan that the merchandise is being purchased with.}
 {- [parent]: The parent line item of the cart line.}} *)
let make ?attributes ?quantity ~merchandise_id ?selling_plan_id ?parent () : t =
  Input.make
    [
      Input.opt "attributes" (Jsont.list Input.jsont)
        (attributes : Types.attribute_input list option);
      Input.opt "quantity" Scalar.small_int quantity;
      Input.field "merchandiseId" Id.jsont merchandise_id;
      Input.opt "sellingPlanId" Id.jsont selling_plan_id;
      Input.opt "parent" Input.jsont
        (parent : Types.cart_line_parent_input option);
    ]

(** [clear_attributes t] is [t] with the field [attributes] set to [null], whatever [make] gave it. This is not the same as leaving [~attributes] out of [make]: see {!make}. *)
let clear_attributes (t : t) : t = Input.clear "attributes" t

(** [clear_quantity t] is [t] with the field [quantity] set to [null], whatever [make] gave it. This is not the same as leaving [~quantity] out of [make]: see {!make}. *)
let clear_quantity (t : t) : t = Input.clear "quantity" t

(** [clear_selling_plan_id t] is [t] with the field [sellingPlanId] set to [null], whatever [make] gave it. This is not the same as leaving [~selling_plan_id] out of [make]: see {!make}. *)
let clear_selling_plan_id (t : t) : t = Input.clear "sellingPlanId" t

(** [clear_parent t] is [t] with the field [parent] set to [null], whatever [make] gave it. This is not the same as leaving [~parent] out of [make]: see {!make}. *)
let clear_parent (t : t) : t = Input.clear "parent" t
