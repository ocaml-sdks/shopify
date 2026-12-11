(** The object type [ShopPayInstallmentsFinancingPlanTerm].

The terms of the financing plan in Shop Pay Installments. *)

open Graphql_select

type t = Types.shop_pay_installments_financing_plan_term

(** The annual percentage rate (APR) of the financing plan. *)
let apr : (int, t) Selection.t =
  Field.scalar "apr" "Int" Field.(non_null named) Scalar.small_int

(** The payment frequency for the financing plan. *)
let frequency :
    (Types.shop_pay_installments_financing_plan_frequency, t) Selection.t =
  Field.scalar "frequency" "ShopPayInstallmentsFinancingPlanFrequency"
    Field.(non_null named)
    Shop_pay_installments_financing_plan_frequency.jsont

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The number of installments for the financing plan. *)
let installments_count (sel : ('a, Types.count) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "installmentsCount" "Count" Field.named sel

(** The type of loan for the financing plan. *)
let loan_type : (Types.shop_pay_installments_loan, t) Selection.t =
  Field.scalar "loanType" "ShopPayInstallmentsLoan"
    Field.(non_null named)
    Shop_pay_installments_loan.jsont

(** [lookup sel ids] is [sel] on the objects of type [ShopPayInstallmentsFinancingPlanTerm] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ShopPayInstallmentsFinancingPlanTerm" sel ids
