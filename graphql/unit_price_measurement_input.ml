(** The input object [UnitPriceMeasurementInput].

The input fields for the measurement used to calculate a unit price for a product variant (e.g. $9.99 / 100ml). *)

open Graphql_select

type t = Types.unit_price_measurement_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_quantity_value]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_quantity_value t] is [t] with the field [quantityValue] set to [null], whatever [make] gave it. This is not the same as leaving [~quantity_value] out of [make]: see {!make}. *)
let clear_quantity_value (t : t) : t = Input.clear "quantityValue" t

(** [clear_quantity_unit t] is [t] with the field [quantityUnit] set to [null], whatever [make] gave it. This is not the same as leaving [~quantity_unit] out of [make]: see {!make}. *)
let clear_quantity_unit (t : t) : t = Input.clear "quantityUnit" t

(** [clear_reference_value t] is [t] with the field [referenceValue] set to [null], whatever [make] gave it. This is not the same as leaving [~reference_value] out of [make]: see {!make}. *)
let clear_reference_value (t : t) : t = Input.clear "referenceValue" t

(** [clear_reference_unit t] is [t] with the field [referenceUnit] set to [null], whatever [make] gave it. This is not the same as leaving [~reference_unit] out of [make]: see {!make}. *)
let clear_reference_unit (t : t) : t = Input.clear "referenceUnit" t
