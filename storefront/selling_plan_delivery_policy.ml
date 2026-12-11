(** The union [SellingPlanDeliveryPolicy].

The selling plan delivery policy. *)

open Graphql_select

type t = Types.selling_plan_delivery_policy

(** [on_selling_plan_recurring_delivery_policy sel] is [sel] on the objects of type [SellingPlanRecurringDeliveryPolicy], and [None] on the others. *)
let on_selling_plan_recurring_delivery_policy
    (sel : ('a, Types.selling_plan_recurring_delivery_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SellingPlanRecurringDeliveryPolicy"
    [ "SellingPlanRecurringDeliveryPolicy" ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(selling_plan_recurring_delivery_policy :
       ('a, Types.selling_plan_recurring_delivery_policy) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "SellingPlanRecurringDeliveryPolicy"
           [ "SellingPlanRecurringDeliveryPolicy" ])
        selling_plan_recurring_delivery_policy;
    ]
