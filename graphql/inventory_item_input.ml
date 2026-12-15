(** The input object [InventoryItemInput].

The input fields for an inventory item. *)

open Graphql_select

type t = Types.inventory_item_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_sku]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [sku]: The SKU (stock keeping unit) of the inventory item.}
 {- [cost]: Unit cost associated with the inventory item, the currency is the shop's default currency.}
 {- [tracked]: Whether the inventory item is tracked.}
 {- [country_code_of_origin]: The country where the item was manufactured or produced, specified using the standard two-letter {{:https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2} ISO 3166-1 alpha-2} country code.}
 {- [harmonized_system_code]: The harmonized system code of the inventory item. This must be a number between 6 and 13 digits.}
 {- [country_harmonized_system_codes]: List of country-specific harmonized system codes.}
 {- [province_code_of_origin]: The province where the item was manufactured or produced, specified using the standard two-letter {{:https://en.wikipedia.org/wiki/ISO_3166-2} ISO 3166-2 alpha-2} province code.}
 {- [measurement]: The measurements of an inventory item.}
 {- [requires_shipping]: Whether the inventory item needs to be physically shipped to the customer. Items that require shipping are physical products, while digital goods and services typically don't require shipping and can be fulfilled electronically.}} *)
let make ?sku ?cost ?tracked ?country_code_of_origin ?harmonized_system_code
    ?country_harmonized_system_codes ?province_code_of_origin ?measurement
    ?requires_shipping () : t =
  Input.make
    [
      Input.opt "sku" Jsont.string sku;
      Input.opt "cost" Decimal.jsont cost;
      Input.opt "tracked" Jsont.bool tracked;
      Input.opt "countryCodeOfOrigin" Country_code.jsont country_code_of_origin;
      Input.opt "harmonizedSystemCode" Jsont.string harmonized_system_code;
      Input.opt "countryHarmonizedSystemCodes" (Jsont.list Input.jsont)
        (country_harmonized_system_codes
          : Types.country_harmonized_system_code_input list option);
      Input.opt "provinceCodeOfOrigin" Jsont.string province_code_of_origin;
      Input.opt "measurement" Input.jsont
        (measurement : Types.inventory_item_measurement_input option);
      Input.opt "requiresShipping" Jsont.bool requires_shipping;
    ]

(** [clear_sku t] is [t] with the field [sku] set to [null], whatever [make] gave it. This is not the same as leaving [~sku] out of [make]: see {!make}. *)
let clear_sku (t : t) : t = Input.clear "sku" t

(** [clear_cost t] is [t] with the field [cost] set to [null], whatever [make] gave it. This is not the same as leaving [~cost] out of [make]: see {!make}. *)
let clear_cost (t : t) : t = Input.clear "cost" t

(** [clear_tracked t] is [t] with the field [tracked] set to [null], whatever [make] gave it. This is not the same as leaving [~tracked] out of [make]: see {!make}. *)
let clear_tracked (t : t) : t = Input.clear "tracked" t

(** [clear_country_code_of_origin t] is [t] with the field [countryCodeOfOrigin] set to [null], whatever [make] gave it. This is not the same as leaving [~country_code_of_origin] out of [make]: see {!make}. *)
let clear_country_code_of_origin (t : t) : t =
  Input.clear "countryCodeOfOrigin" t

(** [clear_harmonized_system_code t] is [t] with the field [harmonizedSystemCode] set to [null], whatever [make] gave it. This is not the same as leaving [~harmonized_system_code] out of [make]: see {!make}. *)
let clear_harmonized_system_code (t : t) : t =
  Input.clear "harmonizedSystemCode" t

(** [clear_country_harmonized_system_codes t] is [t] with the field [countryHarmonizedSystemCodes] set to [null], whatever [make] gave it. This is not the same as leaving [~country_harmonized_system_codes] out of [make]: see {!make}. *)
let clear_country_harmonized_system_codes (t : t) : t =
  Input.clear "countryHarmonizedSystemCodes" t

(** [clear_province_code_of_origin t] is [t] with the field [provinceCodeOfOrigin] set to [null], whatever [make] gave it. This is not the same as leaving [~province_code_of_origin] out of [make]: see {!make}. *)
let clear_province_code_of_origin (t : t) : t =
  Input.clear "provinceCodeOfOrigin" t

(** [clear_measurement t] is [t] with the field [measurement] set to [null], whatever [make] gave it. This is not the same as leaving [~measurement] out of [make]: see {!make}. *)
let clear_measurement (t : t) : t = Input.clear "measurement" t

(** [clear_requires_shipping t] is [t] with the field [requiresShipping] set to [null], whatever [make] gave it. This is not the same as leaving [~requires_shipping] out of [make]: see {!make}. *)
let clear_requires_shipping (t : t) : t = Input.clear "requiresShipping" t
