(** The object type [SellingPlanCheckoutCharge].

The initial payment due for the purchase. *)

open Graphql_select

type t = Types.selling_plan_checkout_charge

(** The charge type for the checkout charge. *)
let type_ : (Types.selling_plan_checkout_charge_type, t) Selection.t =
  Field.scalar "type" "SellingPlanCheckoutChargeType"
    Field.(non_null named)
    Selling_plan_checkout_charge_type.jsont

(** The charge value for the checkout charge. *)
let value (sel : ('a, Types.selling_plan_checkout_charge_value) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "value" "SellingPlanCheckoutChargeValue" Field.(non_null named) sel
