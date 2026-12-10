(** The object type [ShippingLine].

The shipping method that customers select for an order. Includes pricing details, carrier information, and any applied discounts or taxes. *)

open Graphql_select

type t = Types.shipping_line

(** A reference to the shipping method. *)
let code : (string option, t) Selection.t =
  Field.scalar "code" "String" Field.named Jsont.string

(** The shipping price after applying discounts. If the parent order.taxesIncluded field is true, then this price includes taxes. If not, it's the pre-tax price. As of API version 2024-07, this will be calculated including cart level discounts, such as the free shipping discount. *)
let discounted_price_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "discountedPriceSet" "MoneyBag" Field.(non_null named) sel

(** A globally-unique ID. *)
let id : (t Id.t option, t) Selection.t =
  Field.scalar "id" "ID" Field.named Id.jsont

(** The shipping price without any discounts applied. If the parent order.taxesIncluded field is true, then this price includes taxes. Otherwise, this field is the pre-tax price. *)
let original_price_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "originalPriceSet" "MoneyBag" Field.(non_null named) sel

(** Returns the rate source for the shipping line. *)
let source : (string option, t) Selection.t =
  Field.scalar "source" "String" Field.named Jsont.string

(** Returns the title of the shipping line. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string
