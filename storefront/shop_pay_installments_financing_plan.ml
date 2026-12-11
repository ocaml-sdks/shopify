(** The object type [ShopPayInstallmentsFinancingPlan].

The financing plan in Shop Pay Installments. *)

open Graphql_select

type t = Types.shop_pay_installments_financing_plan

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The maximum price to qualify for the financing plan. *)
let max_price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "maxPrice" "MoneyV2" Field.(non_null named) sel

(** The minimum price to qualify for the financing plan. *)
let min_price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "minPrice" "MoneyV2" Field.(non_null named) sel

(** The terms of the financing plan. *)
let terms
    (sel : ('a, Types.shop_pay_installments_financing_plan_term) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "terms" "ShopPayInstallmentsFinancingPlanTerm"
    Field.(non_null (list (non_null named)))
    sel

(** [lookup sel ids] is [sel] on the objects of type [ShopPayInstallmentsFinancingPlan] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ShopPayInstallmentsFinancingPlan" sel ids
