(** The input object [FulfillmentOriginAddressInput].

The input fields used to include the address at which the fulfillment occurred. This input object is intended for tax purposes, as a full address is required for tax providers to accurately calculate taxes. Typically this is the address of the warehouse or fulfillment center. To retrieve a fulfillment location's address, use the [assignedLocation] field on the {{:/docs/api/admin-graphql/latest/objects/FulfillmentOrder} [FulfillmentOrder]} object instead. *)

open Graphql_select

type t = Types.fulfillment_origin_address_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~country_code () |> clear_address1]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [address1]: The street address of the fulfillment location.}
 {- [address2]: The second line of the address. Typically the number of the apartment, suite, or unit.}
 {- [city]: The city in which the fulfillment location is located.}
 {- [zip]: The zip code of the fulfillment location.}
 {- [province_code]: The province of the fulfillment location.}
 {- [country_code]: The country of the fulfillment location.}} *)
let make ?address1 ?address2 ?city ?zip ?province_code ~country_code () : t =
  Input.make
    [
      Input.opt "address1" Jsont.string address1;
      Input.opt "address2" Jsont.string address2;
      Input.opt "city" Jsont.string city;
      Input.opt "zip" Jsont.string zip;
      Input.opt "provinceCode" Jsont.string province_code;
      Input.field "countryCode" Jsont.string country_code;
    ]

(** [clear_address1 t] is [t] with the field [address1] set to [null], whatever [make] gave it. This is not the same as leaving [~address1] out of [make]: see {!make}. *)
let clear_address1 (t : t) : t = Input.clear "address1" t

(** [clear_address2 t] is [t] with the field [address2] set to [null], whatever [make] gave it. This is not the same as leaving [~address2] out of [make]: see {!make}. *)
let clear_address2 (t : t) : t = Input.clear "address2" t

(** [clear_city t] is [t] with the field [city] set to [null], whatever [make] gave it. This is not the same as leaving [~city] out of [make]: see {!make}. *)
let clear_city (t : t) : t = Input.clear "city" t

(** [clear_zip t] is [t] with the field [zip] set to [null], whatever [make] gave it. This is not the same as leaving [~zip] out of [make]: see {!make}. *)
let clear_zip (t : t) : t = Input.clear "zip" t

(** [clear_province_code t] is [t] with the field [provinceCode] set to [null], whatever [make] gave it. This is not the same as leaving [~province_code] out of [make]: see {!make}. *)
let clear_province_code (t : t) : t = Input.clear "provinceCode" t
