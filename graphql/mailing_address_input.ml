(** The input object [MailingAddressInput].

The input fields to create or update a mailing address. *)

open Graphql_select

type t = Types.mailing_address_input

(** [make ()] is the input object with the fields given.

{ul
 {- [address1]: The first line of the address. Typically the street address or PO Box number.}
 {- [address2]: The second line of the address. Typically the number of the apartment, suite, or unit.}
 {- [city]: The name of the city, district, village, or town.}
 {- [company]: The name of the customer's company or organization.}
 {- [country_code]: The two-letter code for the country of the address.}
 {- [first_name]: The first name of the customer.}
 {- [last_name]: The last name of the customer.}
 {- [phone]: A unique phone number for the customer.

Formatted using E.164 standard. For example, {e +16135551111}.}
 {- [province_code]: The code for the region of the address, such as the province, state, or district. For example QC for Quebec, Canada.}
 {- [zip]: The zip or postal code of the address.}} *)
let make ?address1 ?address2 ?city ?company ?country_code ?first_name ?last_name
    ?phone ?province_code ?zip () : t =
  Input.make
    [
      Input.opt "address1" Jsont.string address1;
      Input.opt "address2" Jsont.string address2;
      Input.opt "city" Jsont.string city;
      Input.opt "company" Jsont.string company;
      Input.opt "countryCode" Country_code.jsont country_code;
      Input.opt "firstName" Jsont.string first_name;
      Input.opt "lastName" Jsont.string last_name;
      Input.opt "phone" Jsont.string phone;
      Input.opt "provinceCode" Jsont.string province_code;
      Input.opt "zip" Jsont.string zip;
    ]

(** [clear_address1 t] is [t] with [address1] set to [null]. *)
let clear_address1 (t : t) : t = Input.clear "address1" t

(** [clear_address2 t] is [t] with [address2] set to [null]. *)
let clear_address2 (t : t) : t = Input.clear "address2" t

(** [clear_city t] is [t] with [city] set to [null]. *)
let clear_city (t : t) : t = Input.clear "city" t

(** [clear_company t] is [t] with [company] set to [null]. *)
let clear_company (t : t) : t = Input.clear "company" t

(** [clear_country_code t] is [t] with [countryCode] set to [null]. *)
let clear_country_code (t : t) : t = Input.clear "countryCode" t

(** [clear_first_name t] is [t] with [firstName] set to [null]. *)
let clear_first_name (t : t) : t = Input.clear "firstName" t

(** [clear_last_name t] is [t] with [lastName] set to [null]. *)
let clear_last_name (t : t) : t = Input.clear "lastName" t

(** [clear_phone t] is [t] with [phone] set to [null]. *)
let clear_phone (t : t) : t = Input.clear "phone" t

(** [clear_province_code t] is [t] with [provinceCode] set to [null]. *)
let clear_province_code (t : t) : t = Input.clear "provinceCode" t

(** [clear_zip t] is [t] with [zip] set to [null]. *)
let clear_zip (t : t) : t = Input.clear "zip" t
