(** The object type [CartLine].

An item in a customer's {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]} representing a product variant they intend to purchase. Each cart line tracks the merchandise, quantity, cost breakdown, and any applied discounts.

Cart lines can include custom attributes for additional information like gift wrapping requests, and can be associated with a {{:https://shopify.dev/docs/api/storefront/current/objects/SellingPlanAllocation} [SellingPlanAllocation]} for purchase options like subscriptions, pre-orders, or try-before-you-buy. The {{:https://shopify.dev/docs/api/storefront/current/objects/CartLine#field-CartLine.fields.instructions} [instructions]} field indicates whether the line can be removed or have its quantity updated. *)

open Graphql_select

type t = Types.cart_line

(** An attribute associated with the cart line.

{ul
 {- [key]: The key of the attribute.}} *)
let attribute ~key (sel : ('a, Types.attribute) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "attribute" "Attribute" Field.named
    ~args:[ Field.arg "key" "String!" Jsont.string key ]
    sel

(** The attributes associated with the cart line. Attributes are represented as key-value pairs. *)
let attributes (sel : ('a, Types.attribute) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "attributes" "Attribute"
    Field.(non_null (list (non_null named)))
    sel

(** The cost of the merchandise that the buyer will pay for at checkout. The costs are subject to change and changes will be reflected at checkout. *)
let cost (sel : ('a, Types.cart_line_cost) Selection.t) : ('a, t) Selection.t =
  Field.obj "cost" "CartLineCost" Field.(non_null named) sel

(** The discounts that have been applied to the cart line.

{ul
 {- [line_level_only]: When true, returns only line-level (product) discount allocations. When false, returns all discount allocations including order-level discounts.}} *)
let discount_allocations ?line_level_only
    (sel : ('a, Types.cart_discount_allocation) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "discountAllocations" "CartDiscountAllocation"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "lineLevelOnly" "Boolean" Jsont.bool line_level_only ]
    sel

include (
  struct
    let estimated_cost (sel : ('a, Types.cart_line_estimated_cost) Selection.t)
        : ('a, t) Selection.t =
      Field.obj "estimatedCost" "CartLineEstimatedCost"
        Field.(non_null named)
        sel
  end :
    sig
      val estimated_cost :
        ('a, Types.cart_line_estimated_cost) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `cost` instead."]
      (** The estimated cost of the merchandise that the buyer will pay for at checkout. The estimated costs are subject to change and changes will be reflected at checkout. *)
    end)

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The instructions for the line item. *)
let instructions (sel : ('a, Types.cart_line_instructions) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "instructions" "CartLineInstructions" Field.(non_null named) sel

(** The merchandise that the buyer intends to purchase. *)
let merchandise (sel : ('a, Types.merchandise) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "merchandise" "Merchandise" Field.(non_null named) sel

(** The parent of the line item. *)
let parent_relationship
    (sel : ('a, Types.cart_line_parent_relationship) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "parentRelationship" "CartLineParentRelationship" Field.named sel

(** The quantity of the merchandise that the customer intends to purchase. *)
let quantity : (int, t) Selection.t =
  Field.scalar "quantity" "Int" Field.(non_null named) Scalar.small_int

(** The selling plan associated with the cart line and the effect that each selling plan has on variants when they're purchased. *)
let selling_plan_allocation
    (sel : ('a, Types.selling_plan_allocation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "sellingPlanAllocation" "SellingPlanAllocation" Field.named sel

(** A stable identifier for the line matching the value exposed in Liquid via the [view_key] filter and accepted as input on [cartLinesUpdate] and [cartLinesRemove]. *)
let view_key : (string option, t) Selection.t =
  Field.scalar "viewKey" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [CartLine] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"CartLine" sel ids
