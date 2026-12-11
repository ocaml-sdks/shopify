(** The object type [SellingPlanCheckoutChargePercentageValue].

The percentage value of the price used for checkout charge. *)

open Graphql_select

type t = Types.selling_plan_checkout_charge_percentage_value

(** The percentage value of the price used for checkout charge. *)
let percentage : (float, t) Selection.t =
  Field.scalar "percentage" "Float" Field.(non_null named) Jsont.number
