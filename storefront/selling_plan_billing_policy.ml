(** The union [SellingPlanBillingPolicy].

The selling plan billing policy. *)

open Graphql_select

type t = Types.selling_plan_billing_policy

(** [on_selling_plan_recurring_billing_policy sel] is [sel] on the objects of type [SellingPlanRecurringBillingPolicy], and [None] on the others. *)
let on_selling_plan_recurring_billing_policy
    (sel : ('a, Types.selling_plan_recurring_billing_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SellingPlanRecurringBillingPolicy"
    [ "SellingPlanRecurringBillingPolicy" ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(selling_plan_recurring_billing_policy :
       ('a, Types.selling_plan_recurring_billing_policy) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "SellingPlanRecurringBillingPolicy"
           [ "SellingPlanRecurringBillingPolicy" ])
        selling_plan_recurring_billing_policy;
    ]
