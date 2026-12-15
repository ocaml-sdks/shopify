(** The input object [CountryHarmonizedSystemCodeInput].

The input fields required to specify a harmonized system code. *)

open Graphql_select

type t = Types.country_harmonized_system_code_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~harmonized_system_code () |> clear_country_code]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [harmonized_system_code]: Country specific harmonized system code.}
 {- [country_code]: The ISO 3166-1 alpha-2 country code for the country that issued the specified harmonized system code. Represents global harmonized system code when set to null.}} *)
let make ~harmonized_system_code ?country_code () : t =
  Input.make
    [
      Input.field "harmonizedSystemCode" Jsont.string harmonized_system_code;
      Input.opt "countryCode" Country_code.jsont country_code;
    ]

(** [clear_country_code t] is [t] with the field [countryCode] set to [null], whatever [make] gave it. This is not the same as leaving [~country_code] out of [make]: see {!make}. *)
let clear_country_code (t : t) : t = Input.clear "countryCode" t
