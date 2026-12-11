(** The union [PricingValue].

The price value (fixed or percentage) for a discount application. *)

open Graphql_select

type t = Types.pricing_value

(** [on_money_v2 sel] is [sel] on the objects of type [MoneyV2], and [None] on the others. *)
let on_money_v2 (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MoneyV2" [ "MoneyV2" ] sel

(** [on_pricing_percentage_value sel] is [sel] on the objects of type [PricingPercentageValue], and [None] on the others. *)
let on_pricing_percentage_value
    (sel : ('a, Types.pricing_percentage_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PricingPercentageValue" [ "PricingPercentageValue" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(money_v2 : ('a, Types.money_v2) Selection.t option)
    ?(pricing_percentage_value :
       ('a, Types.pricing_percentage_value) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "MoneyV2" [ "MoneyV2" ]) money_v2;
      Option.map
        (Field.case "PricingPercentageValue" [ "PricingPercentageValue" ])
        pricing_percentage_value;
    ]
