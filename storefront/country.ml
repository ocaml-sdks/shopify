(** The object type [Country].

A country with localization settings for a storefront. Includes the country's currency, available languages, default language, and unit system (metric or imperial).

Access countries through the {{:https://shopify.dev/docs/api/storefront/current/queries/localization} localization} query, which returns both the list of available countries and the currently active country. Use the {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/in-context} [@inContext]} directive to change the active country context. *)

open Graphql_select

type t = Types.country

(** The languages available for the country. *)
let available_languages (sel : ('a, Types.language) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "availableLanguages" "Language"
    Field.(non_null (list (non_null named)))
    sel

(** The currency of the country. *)
let currency (sel : ('a, Types.currency) Selection.t) : ('a, t) Selection.t =
  Field.obj "currency" "Currency" Field.(non_null named) sel

(** The default language for the country. *)
let default_language (sel : ('a, Types.language) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "defaultLanguage" "Language" Field.(non_null named) sel

(** The ISO code of the country. *)
let iso_code : (Types.country_code, t) Selection.t =
  Field.scalar "isoCode" "CountryCode" Field.(non_null named) Country_code.jsont

include (
  struct
    let market (sel : ('a, Types.market) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "market" "Market" Field.named sel
  end :
    sig
      val market : ('a, Types.market) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "This `market` field will be removed in a future version of the API."]
      (** The market that applies to this country. In cases where multiple markets match, this returns the most-specific country region market. *)
    end)

(** The name of the country. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The unit system used in the country. *)
let unit_system : (Types.unit_system, t) Selection.t =
  Field.scalar "unitSystem" "UnitSystem"
    Field.(non_null named)
    Unit_system.jsont
