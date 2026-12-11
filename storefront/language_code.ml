(** The enum [LanguageCode].

Supported languages for retrieving translated storefront content. Pass a language code to the {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/in-context} [@inContext]} directive to return product titles, descriptions, and other translatable fields in that language.

The {{:https://shopify.dev/docs/api/storefront/current/objects/Localization} [Localization]} object provides the list of available languages for the active country, and each {{:https://shopify.dev/docs/api/storefront/current/objects/Country} [Country]} in {{:https://shopify.dev/docs/api/storefront/current/objects/Localization#field-Localization.fields.availableCountries} [availableCountries]} includes its own available languages.

{ul
 {- [`AF]: Afrikaans.}
 {- [`AK]: Akan.}
 {- [`AM]: Amharic.}
 {- [`AR]: Arabic.}
 {- [`AS]: Assamese.}
 {- [`AZ]: Azerbaijani.}
 {- [`BE]: Belarusian.}
 {- [`BG]: Bulgarian.}
 {- [`BM]: Bambara.}
 {- [`BN]: Bengali.}
 {- [`BO]: Tibetan.}
 {- [`BR]: Breton.}
 {- [`BS]: Bosnian.}
 {- [`CA]: Catalan.}
 {- [`CE]: Chechen.}
 {- [`CKB]: Central Kurdish.}
 {- [`CS]: Czech.}
 {- [`CY]: Welsh.}
 {- [`DA]: Danish.}
 {- [`DE]: German.}
 {- [`DZ]: Dzongkha.}
 {- [`EE]: Ewe.}
 {- [`EL]: Greek.}
 {- [`EN]: English.}
 {- [`EO]: Esperanto.}
 {- [`ES]: Spanish.}
 {- [`ET]: Estonian.}
 {- [`EU]: Basque.}
 {- [`FA]: Persian.}
 {- [`FF]: Fulah.}
 {- [`FI]: Finnish.}
 {- [`FIL]: Filipino.}
 {- [`FO]: Faroese.}
 {- [`FR]: French.}
 {- [`FY]: Western Frisian.}
 {- [`GA]: Irish.}
 {- [`GD]: Scottish Gaelic.}
 {- [`GL]: Galician.}
 {- [`GU]: Gujarati.}
 {- [`GV]: Manx.}
 {- [`HA]: Hausa.}
 {- [`HE]: Hebrew.}
 {- [`HI]: Hindi.}
 {- [`HR]: Croatian.}
 {- [`HU]: Hungarian.}
 {- [`HY]: Armenian.}
 {- [`IA]: Interlingua.}
 {- [`ID]: Indonesian.}
 {- [`IG]: Igbo.}
 {- [`II]: Sichuan Yi.}
 {- [`IS]: Icelandic.}
 {- [`IT]: Italian.}
 {- [`JA]: Japanese.}
 {- [`JV]: Javanese.}
 {- [`KA]: Georgian.}
 {- [`KI]: Kikuyu.}
 {- [`KK]: Kazakh.}
 {- [`KL]: Kalaallisut.}
 {- [`KM]: Khmer.}
 {- [`KN]: Kannada.}
 {- [`KO]: Korean.}
 {- [`KS]: Kashmiri.}
 {- [`KU]: Kurdish.}
 {- [`KW]: Cornish.}
 {- [`KY]: Kyrgyz.}
 {- [`LB]: Luxembourgish.}
 {- [`LG]: Ganda.}
 {- [`LN]: Lingala.}
 {- [`LO]: Lao.}
 {- [`LT]: Lithuanian.}
 {- [`LU]: Luba-Katanga.}
 {- [`LV]: Latvian.}
 {- [`MG]: Malagasy.}
 {- [`MI]: Māori.}
 {- [`MK]: Macedonian.}
 {- [`ML]: Malayalam.}
 {- [`MN]: Mongolian.}
 {- [`MR]: Marathi.}
 {- [`MS]: Malay.}
 {- [`MT]: Maltese.}
 {- [`MY]: Burmese.}
 {- [`NB]: Norwegian (Bokmål).}
 {- [`ND]: North Ndebele.}
 {- [`NE]: Nepali.}
 {- [`NL]: Dutch.}
 {- [`NN]: Norwegian Nynorsk.}
 {- [`NO]: Norwegian.}
 {- [`OM]: Oromo.}
 {- [`OR]: Odia.}
 {- [`OS]: Ossetic.}
 {- [`PA]: Punjabi.}
 {- [`PL]: Polish.}
 {- [`PS]: Pashto.}
 {- [`PT_BR]: Portuguese (Brazil).}
 {- [`PT_PT]: Portuguese (Portugal).}
 {- [`QU]: Quechua.}
 {- [`RM]: Romansh.}
 {- [`RN]: Rundi.}
 {- [`RO]: Romanian.}
 {- [`RU]: Russian.}
 {- [`RW]: Kinyarwanda.}
 {- [`SA]: Sanskrit.}
 {- [`SC]: Sardinian.}
 {- [`SD]: Sindhi.}
 {- [`SE]: Northern Sami.}
 {- [`SG]: Sango.}
 {- [`SI]: Sinhala.}
 {- [`SK]: Slovak.}
 {- [`SL]: Slovenian.}
 {- [`SN]: Shona.}
 {- [`SO]: Somali.}
 {- [`SQ]: Albanian.}
 {- [`SR]: Serbian (Latin).}
 {- [`SU]: Sundanese.}
 {- [`SV]: Swedish.}
 {- [`SW]: Swahili.}
 {- [`TA]: Tamil.}
 {- [`TE]: Telugu.}
 {- [`TG]: Tajik.}
 {- [`TH]: Thai.}
 {- [`TI]: Tigrinya.}
 {- [`TK]: Turkmen.}
 {- [`TO]: Tongan.}
 {- [`TR]: Turkish.}
 {- [`TT]: Tatar.}
 {- [`UG]: Uyghur.}
 {- [`UK]: Ukrainian.}
 {- [`UR]: Urdu.}
 {- [`UZ]: Uzbek.}
 {- [`VI]: Vietnamese.}
 {- [`WO]: Wolof.}
 {- [`XH]: Xhosa.}
 {- [`YI]: Yiddish.}
 {- [`YO]: Yoruba.}
 {- [`ZH_CN]: Chinese (Simplified).}
 {- [`ZH_TW]: Chinese (Traditional).}
 {- [`ZU]: Zulu.}
 {- [`ZH]: Chinese.}
 {- [`PT]: Portuguese.}
 {- [`CU]: Church Slavic.}
 {- [`VO]: Volapük.}
 {- [`LA]: Latin.}
 {- [`SH]: Serbo-Croatian.}
 {- [`MO]: Moldavian.}} *)

type t = Types.language_code

let to_string : t -> string = function
  | `AF -> "AF"
  | `AK -> "AK"
  | `AM -> "AM"
  | `AR -> "AR"
  | `AS -> "AS"
  | `AZ -> "AZ"
  | `BE -> "BE"
  | `BG -> "BG"
  | `BM -> "BM"
  | `BN -> "BN"
  | `BO -> "BO"
  | `BR -> "BR"
  | `BS -> "BS"
  | `CA -> "CA"
  | `CE -> "CE"
  | `CKB -> "CKB"
  | `CS -> "CS"
  | `CY -> "CY"
  | `DA -> "DA"
  | `DE -> "DE"
  | `DZ -> "DZ"
  | `EE -> "EE"
  | `EL -> "EL"
  | `EN -> "EN"
  | `EO -> "EO"
  | `ES -> "ES"
  | `ET -> "ET"
  | `EU -> "EU"
  | `FA -> "FA"
  | `FF -> "FF"
  | `FI -> "FI"
  | `FIL -> "FIL"
  | `FO -> "FO"
  | `FR -> "FR"
  | `FY -> "FY"
  | `GA -> "GA"
  | `GD -> "GD"
  | `GL -> "GL"
  | `GU -> "GU"
  | `GV -> "GV"
  | `HA -> "HA"
  | `HE -> "HE"
  | `HI -> "HI"
  | `HR -> "HR"
  | `HU -> "HU"
  | `HY -> "HY"
  | `IA -> "IA"
  | `ID -> "ID"
  | `IG -> "IG"
  | `II -> "II"
  | `IS -> "IS"
  | `IT -> "IT"
  | `JA -> "JA"
  | `JV -> "JV"
  | `KA -> "KA"
  | `KI -> "KI"
  | `KK -> "KK"
  | `KL -> "KL"
  | `KM -> "KM"
  | `KN -> "KN"
  | `KO -> "KO"
  | `KS -> "KS"
  | `KU -> "KU"
  | `KW -> "KW"
  | `KY -> "KY"
  | `LB -> "LB"
  | `LG -> "LG"
  | `LN -> "LN"
  | `LO -> "LO"
  | `LT -> "LT"
  | `LU -> "LU"
  | `LV -> "LV"
  | `MG -> "MG"
  | `MI -> "MI"
  | `MK -> "MK"
  | `ML -> "ML"
  | `MN -> "MN"
  | `MR -> "MR"
  | `MS -> "MS"
  | `MT -> "MT"
  | `MY -> "MY"
  | `NB -> "NB"
  | `ND -> "ND"
  | `NE -> "NE"
  | `NL -> "NL"
  | `NN -> "NN"
  | `NO -> "NO"
  | `OM -> "OM"
  | `OR -> "OR"
  | `OS -> "OS"
  | `PA -> "PA"
  | `PL -> "PL"
  | `PS -> "PS"
  | `PT_BR -> "PT_BR"
  | `PT_PT -> "PT_PT"
  | `QU -> "QU"
  | `RM -> "RM"
  | `RN -> "RN"
  | `RO -> "RO"
  | `RU -> "RU"
  | `RW -> "RW"
  | `SA -> "SA"
  | `SC -> "SC"
  | `SD -> "SD"
  | `SE -> "SE"
  | `SG -> "SG"
  | `SI -> "SI"
  | `SK -> "SK"
  | `SL -> "SL"
  | `SN -> "SN"
  | `SO -> "SO"
  | `SQ -> "SQ"
  | `SR -> "SR"
  | `SU -> "SU"
  | `SV -> "SV"
  | `SW -> "SW"
  | `TA -> "TA"
  | `TE -> "TE"
  | `TG -> "TG"
  | `TH -> "TH"
  | `TI -> "TI"
  | `TK -> "TK"
  | `TO -> "TO"
  | `TR -> "TR"
  | `TT -> "TT"
  | `UG -> "UG"
  | `UK -> "UK"
  | `UR -> "UR"
  | `UZ -> "UZ"
  | `VI -> "VI"
  | `WO -> "WO"
  | `XH -> "XH"
  | `YI -> "YI"
  | `YO -> "YO"
  | `ZH_CN -> "ZH_CN"
  | `ZH_TW -> "ZH_TW"
  | `ZU -> "ZU"
  | `ZH -> "ZH"
  | `PT -> "PT"
  | `CU -> "CU"
  | `VO -> "VO"
  | `LA -> "LA"
  | `SH -> "SH"
  | `MO -> "MO"
  | `Unknown s -> s

let of_string : string -> t = function
  | "AF" -> `AF
  | "AK" -> `AK
  | "AM" -> `AM
  | "AR" -> `AR
  | "AS" -> `AS
  | "AZ" -> `AZ
  | "BE" -> `BE
  | "BG" -> `BG
  | "BM" -> `BM
  | "BN" -> `BN
  | "BO" -> `BO
  | "BR" -> `BR
  | "BS" -> `BS
  | "CA" -> `CA
  | "CE" -> `CE
  | "CKB" -> `CKB
  | "CS" -> `CS
  | "CY" -> `CY
  | "DA" -> `DA
  | "DE" -> `DE
  | "DZ" -> `DZ
  | "EE" -> `EE
  | "EL" -> `EL
  | "EN" -> `EN
  | "EO" -> `EO
  | "ES" -> `ES
  | "ET" -> `ET
  | "EU" -> `EU
  | "FA" -> `FA
  | "FF" -> `FF
  | "FI" -> `FI
  | "FIL" -> `FIL
  | "FO" -> `FO
  | "FR" -> `FR
  | "FY" -> `FY
  | "GA" -> `GA
  | "GD" -> `GD
  | "GL" -> `GL
  | "GU" -> `GU
  | "GV" -> `GV
  | "HA" -> `HA
  | "HE" -> `HE
  | "HI" -> `HI
  | "HR" -> `HR
  | "HU" -> `HU
  | "HY" -> `HY
  | "IA" -> `IA
  | "ID" -> `ID
  | "IG" -> `IG
  | "II" -> `II
  | "IS" -> `IS
  | "IT" -> `IT
  | "JA" -> `JA
  | "JV" -> `JV
  | "KA" -> `KA
  | "KI" -> `KI
  | "KK" -> `KK
  | "KL" -> `KL
  | "KM" -> `KM
  | "KN" -> `KN
  | "KO" -> `KO
  | "KS" -> `KS
  | "KU" -> `KU
  | "KW" -> `KW
  | "KY" -> `KY
  | "LB" -> `LB
  | "LG" -> `LG
  | "LN" -> `LN
  | "LO" -> `LO
  | "LT" -> `LT
  | "LU" -> `LU
  | "LV" -> `LV
  | "MG" -> `MG
  | "MI" -> `MI
  | "MK" -> `MK
  | "ML" -> `ML
  | "MN" -> `MN
  | "MR" -> `MR
  | "MS" -> `MS
  | "MT" -> `MT
  | "MY" -> `MY
  | "NB" -> `NB
  | "ND" -> `ND
  | "NE" -> `NE
  | "NL" -> `NL
  | "NN" -> `NN
  | "NO" -> `NO
  | "OM" -> `OM
  | "OR" -> `OR
  | "OS" -> `OS
  | "PA" -> `PA
  | "PL" -> `PL
  | "PS" -> `PS
  | "PT_BR" -> `PT_BR
  | "PT_PT" -> `PT_PT
  | "QU" -> `QU
  | "RM" -> `RM
  | "RN" -> `RN
  | "RO" -> `RO
  | "RU" -> `RU
  | "RW" -> `RW
  | "SA" -> `SA
  | "SC" -> `SC
  | "SD" -> `SD
  | "SE" -> `SE
  | "SG" -> `SG
  | "SI" -> `SI
  | "SK" -> `SK
  | "SL" -> `SL
  | "SN" -> `SN
  | "SO" -> `SO
  | "SQ" -> `SQ
  | "SR" -> `SR
  | "SU" -> `SU
  | "SV" -> `SV
  | "SW" -> `SW
  | "TA" -> `TA
  | "TE" -> `TE
  | "TG" -> `TG
  | "TH" -> `TH
  | "TI" -> `TI
  | "TK" -> `TK
  | "TO" -> `TO
  | "TR" -> `TR
  | "TT" -> `TT
  | "UG" -> `UG
  | "UK" -> `UK
  | "UR" -> `UR
  | "UZ" -> `UZ
  | "VI" -> `VI
  | "WO" -> `WO
  | "XH" -> `XH
  | "YI" -> `YI
  | "YO" -> `YO
  | "ZH_CN" -> `ZH_CN
  | "ZH_TW" -> `ZH_TW
  | "ZU" -> `ZU
  | "ZH" -> `ZH
  | "PT" -> `PT
  | "CU" -> `CU
  | "VO" -> `VO
  | "LA" -> `LA
  | "SH" -> `SH
  | "MO" -> `MO
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"LanguageCode" ~dec:of_string ~enc:to_string Jsont.string))
