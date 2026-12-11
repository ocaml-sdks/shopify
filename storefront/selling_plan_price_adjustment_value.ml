(** The union [SellingPlanPriceAdjustmentValue].

Represents by how much the price of a variant associated with a selling plan is adjusted. Each variant can have up to two price adjustments. *)

open Graphql_select

type t = Types.selling_plan_price_adjustment_value

(** [on_selling_plan_fixed_amount_price_adjustment sel] is [sel] on the objects of type [SellingPlanFixedAmountPriceAdjustment], and [None] on the others. *)
let on_selling_plan_fixed_amount_price_adjustment
    (sel : ('a, Types.selling_plan_fixed_amount_price_adjustment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SellingPlanFixedAmountPriceAdjustment"
    [ "SellingPlanFixedAmountPriceAdjustment" ]
    sel

(** [on_selling_plan_fixed_price_adjustment sel] is [sel] on the objects of type [SellingPlanFixedPriceAdjustment], and [None] on the others. *)
let on_selling_plan_fixed_price_adjustment
    (sel : ('a, Types.selling_plan_fixed_price_adjustment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SellingPlanFixedPriceAdjustment"
    [ "SellingPlanFixedPriceAdjustment" ]
    sel

(** [on_selling_plan_percentage_price_adjustment sel] is [sel] on the objects of type [SellingPlanPercentagePriceAdjustment], and [None] on the others. *)
let on_selling_plan_percentage_price_adjustment
    (sel : ('a, Types.selling_plan_percentage_price_adjustment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SellingPlanPercentagePriceAdjustment"
    [ "SellingPlanPercentagePriceAdjustment" ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(selling_plan_fixed_amount_price_adjustment :
       ('a, Types.selling_plan_fixed_amount_price_adjustment) Selection.t option)
    ?(selling_plan_fixed_price_adjustment :
       ('a, Types.selling_plan_fixed_price_adjustment) Selection.t option)
    ?(selling_plan_percentage_price_adjustment :
       ('a, Types.selling_plan_percentage_price_adjustment) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "SellingPlanFixedAmountPriceAdjustment"
           [ "SellingPlanFixedAmountPriceAdjustment" ])
        selling_plan_fixed_amount_price_adjustment;
      Option.map
        (Field.case "SellingPlanFixedPriceAdjustment"
           [ "SellingPlanFixedPriceAdjustment" ])
        selling_plan_fixed_price_adjustment;
      Option.map
        (Field.case "SellingPlanPercentagePriceAdjustment"
           [ "SellingPlanPercentagePriceAdjustment" ])
        selling_plan_percentage_price_adjustment;
    ]
