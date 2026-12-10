(** The input object [UnitPriceMeasurementInput].

The input fields for the measurement used to calculate a unit price for a product variant (e.g. $9.99 / 100ml). *)

open Graphql_select

type t = Types.unit_price_measurement_input

(** [make ()] is the input object with the fields given.

{ul
 {- [quantity_value]: The quantity value for the unit price measurement.}
 {- [quantity_unit]: The quantity unit for the unit price measurement.}
 {- [reference_value]: The reference value for the unit price measurement.}
 {- [reference_unit]: The reference unit for the unit price measurement.}} *)
let make ?quantity_value ?quantity_unit ?reference_value ?reference_unit () : t
    =
  Input.make
    [
      Input.opt "quantityValue" Jsont.number quantity_value;
      Input.opt "quantityUnit" Unit_price_measurement_measured_unit.jsont
        quantity_unit;
      Input.opt "referenceValue" Scalar.small_int reference_value;
      Input.opt "referenceUnit" Unit_price_measurement_measured_unit.jsont
        reference_unit;
    ]

(** [clear_quantity_value t] is [t] with [quantityValue] set to [null]. *)
let clear_quantity_value (t : t) : t = Input.clear "quantityValue" t

(** [clear_quantity_unit t] is [t] with [quantityUnit] set to [null]. *)
let clear_quantity_unit (t : t) : t = Input.clear "quantityUnit" t

(** [clear_reference_value t] is [t] with [referenceValue] set to [null]. *)
let clear_reference_value (t : t) : t = Input.clear "referenceValue" t

(** [clear_reference_unit t] is [t] with [referenceUnit] set to [null]. *)
let clear_reference_unit (t : t) : t = Input.clear "referenceUnit" t
