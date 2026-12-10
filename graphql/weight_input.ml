(** The input object [WeightInput].

The input fields for the weight unit and value inputs. *)

open Graphql_select

type t = Types.weight_input

(** [make ()] is the input object with the fields given.

{ul
 {- [value]: The weight value using the unit system specified with [weight_unit].}
 {- [unit]: Unit of measurement for [value].}} *)
let make ~value ~unit () : t =
  Input.make
    [
      Input.field "value" Jsont.number value;
      Input.field "unit" Weight_unit.jsont unit;
    ]
