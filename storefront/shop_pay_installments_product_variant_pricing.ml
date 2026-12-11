(** The object type [ShopPayInstallmentsProductVariantPricing].

The shop pay installments pricing information for a product variant. *)

open Graphql_select

type t = Types.shop_pay_installments_product_variant_pricing

(** Whether the product variant is available. *)
let available : (bool, t) Selection.t =
  Field.scalar "available" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the product variant is eligible for Shop Pay Installments. *)
let eligible : (bool, t) Selection.t =
  Field.scalar "eligible" "Boolean" Field.(non_null named) Jsont.bool

(** The full price of the product variant. *)
let full_price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "fullPrice" "MoneyV2" Field.(non_null named) sel

(** The ID of the product variant. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The number of payment terms available for the product variant. *)
let installments_count (sel : ('a, Types.count) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "installmentsCount" "Count" Field.named sel

(** The price per term for the product variant. *)
let price_per_term (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pricePerTerm" "MoneyV2" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [ShopPayInstallmentsProductVariantPricing] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ShopPayInstallmentsProductVariantPricing" sel ids
