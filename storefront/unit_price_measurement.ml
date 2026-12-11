(** The object type [UnitPriceMeasurement].

The measurement data used to calculate unit prices for a {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} [ProductVariant]}. Unit pricing helps customers compare costs across different package sizes by showing a standardized price, such as "$9.99 / 100ml".

The object includes the quantity being sold (value and unit) and the reference measurement used for price comparison. Use this alongside the variant's {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant#field-ProductVariant.fields.unitPrice} [unitPrice]} field to display complete unit pricing information. *)

open Graphql_select

type t = Types.unit_price_measurement

(** The type of unit of measurement for the unit price measurement. *)
let measured_type :
    (Types.unit_price_measurement_measured_type option, t) Selection.t =
  Field.scalar "measuredType" "UnitPriceMeasurementMeasuredType" Field.named
    Unit_price_measurement_measured_type.jsont

(** The quantity unit for the unit price measurement. *)
let quantity_unit :
    (Types.unit_price_measurement_measured_unit option, t) Selection.t =
  Field.scalar "quantityUnit" "UnitPriceMeasurementMeasuredUnit" Field.named
    Unit_price_measurement_measured_unit.jsont

(** The quantity value for the unit price measurement. *)
let quantity_value : (float, t) Selection.t =
  Field.scalar "quantityValue" "Float" Field.(non_null named) Jsont.number

(** The reference unit for the unit price measurement. *)
let reference_unit :
    (Types.unit_price_measurement_measured_unit option, t) Selection.t =
  Field.scalar "referenceUnit" "UnitPriceMeasurementMeasuredUnit" Field.named
    Unit_price_measurement_measured_unit.jsont

(** The reference value for the unit price measurement. *)
let reference_value : (int, t) Selection.t =
  Field.scalar "referenceValue" "Int" Field.(non_null named) Scalar.small_int
