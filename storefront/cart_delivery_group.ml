(** The object type [CartDeliveryGroup].

Groups cart line items that share a delivery method and destination: the items of a shipping group ship to the same address, and the items of a pickup group are picked up at the same store. Each group provides the available {{:https://shopify.dev/docs/api/storefront/current/objects/CartDeliveryOption} [CartDeliveryOption]} choices, along with the customer's selected option.

Access through the {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]} object's [deliveryGroups] field. Items are also grouped by merchandise type (one-time purchase vs subscription), allowing different delivery methods for each. *)

open Graphql_select

type t = Types.cart_delivery_group

(** A list of cart lines for the delivery group.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let cart_lines ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.base_cart_line_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "cartLines" "BaseCartLineConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The destination address for the delivery group. For a pickup group, only [id] has a value. It names the location of the selected store, for example [gid://shopify/MailingAddress/3?model_name=Location]. *)
let delivery_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "deliveryAddress" "MailingAddress" Field.(non_null named) sel

(** The delivery options available for the delivery group. *)
let delivery_options (sel : ('a, Types.cart_delivery_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "deliveryOptions" "CartDeliveryOption"
    Field.(non_null (list (non_null named)))
    sel

(** The discount allocations applied to the delivery group. *)
let discount_allocations
    (sel : ('a, Types.cart_discount_allocation) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "discountAllocations" "CartDiscountAllocation"
    Field.(non_null (list (non_null named)))
    sel

(** The type of merchandise in the delivery group. *)
let group_type : (Types.cart_delivery_group_type, t) Selection.t =
  Field.scalar "groupType" "CartDeliveryGroupType"
    Field.(non_null named)
    Cart_delivery_group_type.jsont

(** The ID for the delivery group. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The selected delivery option for the delivery group. *)
let selected_delivery_option
    (sel : ('a, Types.cart_delivery_option) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "selectedDeliveryOption" "CartDeliveryOption" Field.named sel
