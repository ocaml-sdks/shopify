(** The input object [InventoryItemInput].

The input fields for an inventory item. *)

open Graphql_select

type t = Types.inventory_item_input

(** [make ()] is the input object with the fields given.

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

(** [clear_sku t] is [t] with [sku] set to [null]. *)
let clear_sku (t : t) : t = Input.clear "sku" t

(** [clear_cost t] is [t] with [cost] set to [null]. *)
let clear_cost (t : t) : t = Input.clear "cost" t

(** [clear_tracked t] is [t] with [tracked] set to [null]. *)
let clear_tracked (t : t) : t = Input.clear "tracked" t

(** [clear_country_code_of_origin t] is [t] with [countryCodeOfOrigin] set to [null]. *)
let clear_country_code_of_origin (t : t) : t =
  Input.clear "countryCodeOfOrigin" t

(** [clear_harmonized_system_code t] is [t] with [harmonizedSystemCode] set to [null]. *)
let clear_harmonized_system_code (t : t) : t =
  Input.clear "harmonizedSystemCode" t

(** [clear_country_harmonized_system_codes t] is [t] with [countryHarmonizedSystemCodes] set to [null]. *)
let clear_country_harmonized_system_codes (t : t) : t =
  Input.clear "countryHarmonizedSystemCodes" t

(** [clear_province_code_of_origin t] is [t] with [provinceCodeOfOrigin] set to [null]. *)
let clear_province_code_of_origin (t : t) : t =
  Input.clear "provinceCodeOfOrigin" t

(** [clear_measurement t] is [t] with [measurement] set to [null]. *)
let clear_measurement (t : t) : t = Input.clear "measurement" t

(** [clear_requires_shipping t] is [t] with [requiresShipping] set to [null]. *)
let clear_requires_shipping (t : t) : t = Input.clear "requiresShipping" t
