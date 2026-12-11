(** The union [SellingPlanCheckoutChargeValue].

The portion of the price to be charged at checkout. *)

open Graphql_select

type t = Types.selling_plan_checkout_charge_value

(** [on_money_v2 sel] is [sel] on the objects of type [MoneyV2], and [None] on the others. *)
let on_money_v2 (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MoneyV2" [ "MoneyV2" ] sel

(** [on_selling_plan_checkout_charge_percentage_value sel] is [sel] on the objects of type [SellingPlanCheckoutChargePercentageValue], and [None] on the others. *)
let on_selling_plan_checkout_charge_percentage_value
    (sel :
      ('a, Types.selling_plan_checkout_charge_percentage_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SellingPlanCheckoutChargePercentageValue"
    [ "SellingPlanCheckoutChargePercentageValue" ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(money_v2 : ('a, Types.money_v2) Selection.t option)
    ?(selling_plan_checkout_charge_percentage_value :
       ('a, Types.selling_plan_checkout_charge_percentage_value) Selection.t
       option) ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "MoneyV2" [ "MoneyV2" ]) money_v2;
      Option.map
        (Field.case "SellingPlanCheckoutChargePercentageValue"
           [ "SellingPlanCheckoutChargePercentageValue" ])
        selling_plan_checkout_charge_percentage_value;
    ]
