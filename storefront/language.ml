(** The object type [Language].

A language available for a localized storefront experience. Provides the language name in both its native form (endonym) and translated into the current language, along with its {{:https://shopify.dev/docs/api/storefront/current/enums/LanguageCode} [LanguageCode]}.

Returned by the {{:https://shopify.dev/docs/api/storefront/current/objects/Localization} [Localization]} and {{:https://shopify.dev/docs/api/storefront/current/objects/Country} [Country]} objects to indicate available and active languages. Pass the [isoCode] to the {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/in-context} [@inContext]} directive to retrieve translated content in that language. *)

open Graphql_select

type t = Types.language

(** The name of the language in the language itself. If the language uses capitalization, it is capitalized for a mid-sentence position. *)
let endonym_name : (string, t) Selection.t =
  Field.scalar "endonymName" "String" Field.(non_null named) Jsont.string

(** The ISO code. *)
let iso_code : (Types.language_code, t) Selection.t =
  Field.scalar "isoCode" "LanguageCode"
    Field.(non_null named)
    Language_code.jsont

(** The name of the language in the current language. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
