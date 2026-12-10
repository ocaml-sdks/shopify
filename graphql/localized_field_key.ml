(** The enum [LocalizedFieldKey].

The key of a localized field.

{ul
 {- [`TAX_CREDENTIAL_BR]: Localized field key 'tax_credential_br' for country Brazil.}
 {- [`SHIPPING_CREDENTIAL_BR]: Localized field key 'shipping_credential_br' for country Brazil.}
 {- [`TAX_CREDENTIAL_CL]: Localized field key 'tax_credential_cl' for country Chile.}
 {- [`SHIPPING_CREDENTIAL_CL]: Localized field key 'shipping_credential_cl' for country Chile.}
 {- [`SHIPPING_CREDENTIAL_CN]: Localized field key 'shipping_credential_cn' for country China.}
 {- [`TAX_CREDENTIAL_CO]: Localized field key 'tax_credential_co' for country Colombia.}
 {- [`TAX_CREDENTIAL_TYPE_CO]: Localized field key 'tax_credential_type_co' for country Colombia.}
 {- [`SHIPPING_CREDENTIAL_CO]: Localized field key 'shipping_credential_co' for country Colombia.}
 {- [`SHIPPING_CREDENTIAL_TYPE_CO]: Localized field key 'shipping_credential_type_co' for country Colombia.}
 {- [`TAX_CREDENTIAL_CR]: Localized field key 'tax_credential_cr' for country Costa Rica.}
 {- [`SHIPPING_CREDENTIAL_CR]: Localized field key 'shipping_credential_cr' for country Costa Rica.}
 {- [`TAX_CREDENTIAL_EC]: Localized field key 'tax_credential_ec' for country Ecuador.}
 {- [`SHIPPING_CREDENTIAL_EC]: Localized field key 'shipping_credential_ec' for country Ecuador.}
 {- [`TAX_CREDENTIAL_GT]: Localized field key 'tax_credential_gt' for country Guatemala.}
 {- [`SHIPPING_CREDENTIAL_GT]: Localized field key 'shipping_credential_gt' for country Guatemala.}
 {- [`TAX_CREDENTIAL_ID]: Localized field key 'tax_credential_id' for country Indonesia.}
 {- [`SHIPPING_CREDENTIAL_ID]: Localized field key 'shipping_credential_id' for country Indonesia.}
 {- [`TAX_CREDENTIAL_IT]: Localized field key 'tax_credential_it' for country Italy.}
 {- [`TAX_EMAIL_IT]: Localized field key 'tax_email_it' for country Italy.}
 {- [`TAX_CREDENTIAL_MY]: Localized field key 'tax_credential_my' for country Malaysia.}
 {- [`SHIPPING_CREDENTIAL_MY]: Localized field key 'shipping_credential_my' for country Malaysia.}
 {- [`SHIPPING_CREDENTIAL_MX]: Localized field key 'shipping_credential_mx' for country Mexico.}
 {- [`TAX_CREDENTIAL_MX]: Localized field key 'tax_credential_mx' for country Mexico.}
 {- [`TAX_CREDENTIAL_TYPE_MX]: Localized field key 'tax_credential_type_mx' for country Mexico.}
 {- [`TAX_CREDENTIAL_USE_MX]: Localized field key 'tax_credential_use_mx' for country Mexico.}
 {- [`TAX_CREDENTIAL_PY]: Localized field key 'tax_credential_py' for country Paraguay.}
 {- [`SHIPPING_CREDENTIAL_PY]: Localized field key 'shipping_credential_py' for country Paraguay.}
 {- [`TAX_CREDENTIAL_PE]: Localized field key 'tax_credential_pe' for country Peru.}
 {- [`SHIPPING_CREDENTIAL_PE]: Localized field key 'shipping_credential_pe' for country Peru.}
 {- [`TAX_CREDENTIAL_PT]: Localized field key 'tax_credential_pt' for country Portugal.}
 {- [`SHIPPING_CREDENTIAL_PT]: Localized field key 'shipping_credential_pt' for country Portugal.}
 {- [`SHIPPING_CREDENTIAL_KR]: Localized field key 'shipping_credential_kr' for country South Korea.}
 {- [`TAX_CREDENTIAL_ES]: Localized field key 'tax_credential_es' for country Spain.}
 {- [`SHIPPING_CREDENTIAL_ES]: Localized field key 'shipping_credential_es' for country Spain.}
 {- [`SHIPPING_CREDENTIAL_TW]: Localized field key 'shipping_credential_tw' for country Taiwan.}
 {- [`TAX_CREDENTIAL_TR]: Localized field key 'tax_credential_tr' for country Turkey.}
 {- [`SHIPPING_CREDENTIAL_TR]: Localized field key 'shipping_credential_tr' for country Turkey.}} *)

type t = Types.localized_field_key

let to_string : t -> string = function
  | `TAX_CREDENTIAL_BR -> "TAX_CREDENTIAL_BR"
  | `SHIPPING_CREDENTIAL_BR -> "SHIPPING_CREDENTIAL_BR"
  | `TAX_CREDENTIAL_CL -> "TAX_CREDENTIAL_CL"
  | `SHIPPING_CREDENTIAL_CL -> "SHIPPING_CREDENTIAL_CL"
  | `SHIPPING_CREDENTIAL_CN -> "SHIPPING_CREDENTIAL_CN"
  | `TAX_CREDENTIAL_CO -> "TAX_CREDENTIAL_CO"
  | `TAX_CREDENTIAL_TYPE_CO -> "TAX_CREDENTIAL_TYPE_CO"
  | `SHIPPING_CREDENTIAL_CO -> "SHIPPING_CREDENTIAL_CO"
  | `SHIPPING_CREDENTIAL_TYPE_CO -> "SHIPPING_CREDENTIAL_TYPE_CO"
  | `TAX_CREDENTIAL_CR -> "TAX_CREDENTIAL_CR"
  | `SHIPPING_CREDENTIAL_CR -> "SHIPPING_CREDENTIAL_CR"
  | `TAX_CREDENTIAL_EC -> "TAX_CREDENTIAL_EC"
  | `SHIPPING_CREDENTIAL_EC -> "SHIPPING_CREDENTIAL_EC"
  | `TAX_CREDENTIAL_GT -> "TAX_CREDENTIAL_GT"
  | `SHIPPING_CREDENTIAL_GT -> "SHIPPING_CREDENTIAL_GT"
  | `TAX_CREDENTIAL_ID -> "TAX_CREDENTIAL_ID"
  | `SHIPPING_CREDENTIAL_ID -> "SHIPPING_CREDENTIAL_ID"
  | `TAX_CREDENTIAL_IT -> "TAX_CREDENTIAL_IT"
  | `TAX_EMAIL_IT -> "TAX_EMAIL_IT"
  | `TAX_CREDENTIAL_MY -> "TAX_CREDENTIAL_MY"
  | `SHIPPING_CREDENTIAL_MY -> "SHIPPING_CREDENTIAL_MY"
  | `SHIPPING_CREDENTIAL_MX -> "SHIPPING_CREDENTIAL_MX"
  | `TAX_CREDENTIAL_MX -> "TAX_CREDENTIAL_MX"
  | `TAX_CREDENTIAL_TYPE_MX -> "TAX_CREDENTIAL_TYPE_MX"
  | `TAX_CREDENTIAL_USE_MX -> "TAX_CREDENTIAL_USE_MX"
  | `TAX_CREDENTIAL_PY -> "TAX_CREDENTIAL_PY"
  | `SHIPPING_CREDENTIAL_PY -> "SHIPPING_CREDENTIAL_PY"
  | `TAX_CREDENTIAL_PE -> "TAX_CREDENTIAL_PE"
  | `SHIPPING_CREDENTIAL_PE -> "SHIPPING_CREDENTIAL_PE"
  | `TAX_CREDENTIAL_PT -> "TAX_CREDENTIAL_PT"
  | `SHIPPING_CREDENTIAL_PT -> "SHIPPING_CREDENTIAL_PT"
  | `SHIPPING_CREDENTIAL_KR -> "SHIPPING_CREDENTIAL_KR"
  | `TAX_CREDENTIAL_ES -> "TAX_CREDENTIAL_ES"
  | `SHIPPING_CREDENTIAL_ES -> "SHIPPING_CREDENTIAL_ES"
  | `SHIPPING_CREDENTIAL_TW -> "SHIPPING_CREDENTIAL_TW"
  | `TAX_CREDENTIAL_TR -> "TAX_CREDENTIAL_TR"
  | `SHIPPING_CREDENTIAL_TR -> "SHIPPING_CREDENTIAL_TR"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TAX_CREDENTIAL_BR" -> `TAX_CREDENTIAL_BR
  | "SHIPPING_CREDENTIAL_BR" -> `SHIPPING_CREDENTIAL_BR
  | "TAX_CREDENTIAL_CL" -> `TAX_CREDENTIAL_CL
  | "SHIPPING_CREDENTIAL_CL" -> `SHIPPING_CREDENTIAL_CL
  | "SHIPPING_CREDENTIAL_CN" -> `SHIPPING_CREDENTIAL_CN
  | "TAX_CREDENTIAL_CO" -> `TAX_CREDENTIAL_CO
  | "TAX_CREDENTIAL_TYPE_CO" -> `TAX_CREDENTIAL_TYPE_CO
  | "SHIPPING_CREDENTIAL_CO" -> `SHIPPING_CREDENTIAL_CO
  | "SHIPPING_CREDENTIAL_TYPE_CO" -> `SHIPPING_CREDENTIAL_TYPE_CO
  | "TAX_CREDENTIAL_CR" -> `TAX_CREDENTIAL_CR
  | "SHIPPING_CREDENTIAL_CR" -> `SHIPPING_CREDENTIAL_CR
  | "TAX_CREDENTIAL_EC" -> `TAX_CREDENTIAL_EC
  | "SHIPPING_CREDENTIAL_EC" -> `SHIPPING_CREDENTIAL_EC
  | "TAX_CREDENTIAL_GT" -> `TAX_CREDENTIAL_GT
  | "SHIPPING_CREDENTIAL_GT" -> `SHIPPING_CREDENTIAL_GT
  | "TAX_CREDENTIAL_ID" -> `TAX_CREDENTIAL_ID
  | "SHIPPING_CREDENTIAL_ID" -> `SHIPPING_CREDENTIAL_ID
  | "TAX_CREDENTIAL_IT" -> `TAX_CREDENTIAL_IT
  | "TAX_EMAIL_IT" -> `TAX_EMAIL_IT
  | "TAX_CREDENTIAL_MY" -> `TAX_CREDENTIAL_MY
  | "SHIPPING_CREDENTIAL_MY" -> `SHIPPING_CREDENTIAL_MY
  | "SHIPPING_CREDENTIAL_MX" -> `SHIPPING_CREDENTIAL_MX
  | "TAX_CREDENTIAL_MX" -> `TAX_CREDENTIAL_MX
  | "TAX_CREDENTIAL_TYPE_MX" -> `TAX_CREDENTIAL_TYPE_MX
  | "TAX_CREDENTIAL_USE_MX" -> `TAX_CREDENTIAL_USE_MX
  | "TAX_CREDENTIAL_PY" -> `TAX_CREDENTIAL_PY
  | "SHIPPING_CREDENTIAL_PY" -> `SHIPPING_CREDENTIAL_PY
  | "TAX_CREDENTIAL_PE" -> `TAX_CREDENTIAL_PE
  | "SHIPPING_CREDENTIAL_PE" -> `SHIPPING_CREDENTIAL_PE
  | "TAX_CREDENTIAL_PT" -> `TAX_CREDENTIAL_PT
  | "SHIPPING_CREDENTIAL_PT" -> `SHIPPING_CREDENTIAL_PT
  | "SHIPPING_CREDENTIAL_KR" -> `SHIPPING_CREDENTIAL_KR
  | "TAX_CREDENTIAL_ES" -> `TAX_CREDENTIAL_ES
  | "SHIPPING_CREDENTIAL_ES" -> `SHIPPING_CREDENTIAL_ES
  | "SHIPPING_CREDENTIAL_TW" -> `SHIPPING_CREDENTIAL_TW
  | "TAX_CREDENTIAL_TR" -> `TAX_CREDENTIAL_TR
  | "SHIPPING_CREDENTIAL_TR" -> `SHIPPING_CREDENTIAL_TR
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"LocalizedFieldKey" ~dec:of_string ~enc:to_string
         Jsont.string))
