(** The object type [Localization].

Information about the shop's configured localized experiences, including available countries and languages. The {{:https://shopify.dev/docs/api/storefront/current/objects/Localization#field-Localization.fields.country} [country]} and {{:https://shopify.dev/docs/api/storefront/current/objects/Localization#field-Localization.fields.language} [language]} fields reflect the active localization context, which you can change using the [@inContext] directive on queries.

Use {{:https://shopify.dev/docs/api/storefront/current/objects/Localization#field-Localization.fields.availableCountries} [availableCountries]} to list all countries with enabled localized experiences, and {{:https://shopify.dev/docs/api/storefront/current/objects/Localization#field-Localization.fields.availableLanguages} [availableLanguages]} to get languages available for the currently active country. Each {{:https://shopify.dev/docs/api/storefront/current/objects/Country} [Country]} includes its own currency, unit system, and available languages. *)

open Graphql_select

type t = Types.localization

(** The list of countries with enabled localized experiences. *)
let available_countries (sel : ('a, Types.country) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "availableCountries" "Country"
    Field.(non_null (list (non_null named)))
    sel

(** The list of languages available for the active country. *)
let available_languages (sel : ('a, Types.language) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "availableLanguages" "Language"
    Field.(non_null (list (non_null named)))
    sel

(** The country of the active localized experience. Use the [@inContext] directive to change this value. *)
let country (sel : ('a, Types.country) Selection.t) : ('a, t) Selection.t =
  Field.obj "country" "Country" Field.(non_null named) sel

(** The language of the active localized experience. Use the [@inContext] directive to change this value. *)
let language (sel : ('a, Types.language) Selection.t) : ('a, t) Selection.t =
  Field.obj "language" "Language" Field.(non_null named) sel

include (
  struct
    let market (sel : ('a, Types.market) Selection.t) : ('a, t) Selection.t =
      Field.obj "market" "Market" Field.(non_null named) sel
  end :
    sig
      val market : ('a, Types.market) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated
        "This `market` field will be removed in a future version of the API."]
      (** The market that applies to the buyer's country. In cases where multiple markets match, this returns the most-specific country region market. Use the [@inContext] directive to change this value. *)
    end)
