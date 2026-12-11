(** The enum [CountryCode].

The code designating a country/region, which generally follows ISO 3166-1 alpha-2 guidelines. If a territory doesn't have a country code value in the [CountryCode] enum, then it might be considered a subdivision of another country. For example, the territories associated with Spain are represented by the country code [ES], and the territories associated with the United States of America are represented by the country code [US].

{ul
 {- [`AF]: Afghanistan.}
 {- [`AX]: Åland Islands.}
 {- [`AL]: Albania.}
 {- [`DZ]: Algeria.}
 {- [`AD]: Andorra.}
 {- [`AO]: Angola.}
 {- [`AI]: Anguilla.}
 {- [`AG]: Antigua & Barbuda.}
 {- [`AR]: Argentina.}
 {- [`AM]: Armenia.}
 {- [`AW]: Aruba.}
 {- [`AC]: Ascension Island.}
 {- [`AU]: Australia.}
 {- [`AT]: Austria.}
 {- [`AZ]: Azerbaijan.}
 {- [`BS]: Bahamas.}
 {- [`BH]: Bahrain.}
 {- [`BD]: Bangladesh.}
 {- [`BB]: Barbados.}
 {- [`BY]: Belarus.}
 {- [`BE]: Belgium.}
 {- [`BZ]: Belize.}
 {- [`BJ]: Benin.}
 {- [`BM]: Bermuda.}
 {- [`BT]: Bhutan.}
 {- [`BO]: Bolivia.}
 {- [`BA]: Bosnia & Herzegovina.}
 {- [`BW]: Botswana.}
 {- [`BV]: Bouvet Island.}
 {- [`BR]: Brazil.}
 {- [`IO]: British Indian Ocean Territory.}
 {- [`BN]: Brunei.}
 {- [`BG]: Bulgaria.}
 {- [`BF]: Burkina Faso.}
 {- [`BI]: Burundi.}
 {- [`KH]: Cambodia.}
 {- [`CA]: Canada.}
 {- [`CV]: Cape Verde.}
 {- [`BQ]: Caribbean Netherlands.}
 {- [`KY]: Cayman Islands.}
 {- [`CF]: Central African Republic.}
 {- [`TD]: Chad.}
 {- [`CL]: Chile.}
 {- [`CN]: China.}
 {- [`CX]: Christmas Island.}
 {- [`CC]: Cocos (Keeling) Islands.}
 {- [`CO]: Colombia.}
 {- [`KM]: Comoros.}
 {- [`CG]: Congo - Brazzaville.}
 {- [`CD]: Congo - Kinshasa.}
 {- [`CK]: Cook Islands.}
 {- [`CR]: Costa Rica.}
 {- [`HR]: Croatia.}
 {- [`CU]: Cuba.}
 {- [`CW]: Curaçao.}
 {- [`CY]: Cyprus.}
 {- [`CZ]: Czechia.}
 {- [`CI]: Côte d’Ivoire.}
 {- [`DK]: Denmark.}
 {- [`DJ]: Djibouti.}
 {- [`DM]: Dominica.}
 {- [`DO]: Dominican Republic.}
 {- [`EC]: Ecuador.}
 {- [`EG]: Egypt.}
 {- [`SV]: El Salvador.}
 {- [`GQ]: Equatorial Guinea.}
 {- [`ER]: Eritrea.}
 {- [`EE]: Estonia.}
 {- [`SZ]: Eswatini.}
 {- [`ET]: Ethiopia.}
 {- [`FK]: Falkland Islands.}
 {- [`FO]: Faroe Islands.}
 {- [`FJ]: Fiji.}
 {- [`FI]: Finland.}
 {- [`FR]: France.}
 {- [`GF]: French Guiana.}
 {- [`PF]: French Polynesia.}
 {- [`TF]: French Southern Territories.}
 {- [`GA]: Gabon.}
 {- [`GM]: Gambia.}
 {- [`GE]: Georgia.}
 {- [`DE]: Germany.}
 {- [`GH]: Ghana.}
 {- [`GI]: Gibraltar.}
 {- [`GR]: Greece.}
 {- [`GL]: Greenland.}
 {- [`GD]: Grenada.}
 {- [`GP]: Guadeloupe.}
 {- [`GT]: Guatemala.}
 {- [`GG]: Guernsey.}
 {- [`GN]: Guinea.}
 {- [`GW]: Guinea-Bissau.}
 {- [`GY]: Guyana.}
 {- [`HT]: Haiti.}
 {- [`HM]: Heard & McDonald Islands.}
 {- [`VA]: Vatican City.}
 {- [`HN]: Honduras.}
 {- [`HK]: Hong Kong SAR.}
 {- [`HU]: Hungary.}
 {- [`IS]: Iceland.}
 {- [`IN]: India.}
 {- [`ID]: Indonesia.}
 {- [`IR]: Iran.}
 {- [`IQ]: Iraq.}
 {- [`IE]: Ireland.}
 {- [`IM]: Isle of Man.}
 {- [`IL]: Israel.}
 {- [`IT]: Italy.}
 {- [`JM]: Jamaica.}
 {- [`JP]: Japan.}
 {- [`JE]: Jersey.}
 {- [`JO]: Jordan.}
 {- [`KZ]: Kazakhstan.}
 {- [`KE]: Kenya.}
 {- [`KI]: Kiribati.}
 {- [`KP]: North Korea.}
 {- [`XK]: Kosovo.}
 {- [`KW]: Kuwait.}
 {- [`KG]: Kyrgyzstan.}
 {- [`LA]: Laos.}
 {- [`LV]: Latvia.}
 {- [`LB]: Lebanon.}
 {- [`LS]: Lesotho.}
 {- [`LR]: Liberia.}
 {- [`LY]: Libya.}
 {- [`LI]: Liechtenstein.}
 {- [`LT]: Lithuania.}
 {- [`LU]: Luxembourg.}
 {- [`MO]: Macao SAR.}
 {- [`MG]: Madagascar.}
 {- [`MW]: Malawi.}
 {- [`MY]: Malaysia.}
 {- [`MV]: Maldives.}
 {- [`ML]: Mali.}
 {- [`MT]: Malta.}
 {- [`MQ]: Martinique.}
 {- [`MR]: Mauritania.}
 {- [`MU]: Mauritius.}
 {- [`YT]: Mayotte.}
 {- [`MX]: Mexico.}
 {- [`MD]: Moldova.}
 {- [`MC]: Monaco.}
 {- [`MN]: Mongolia.}
 {- [`ME]: Montenegro.}
 {- [`MS]: Montserrat.}
 {- [`MA]: Morocco.}
 {- [`MZ]: Mozambique.}
 {- [`MM]: Myanmar (Burma).}
 {- [`NA]: Namibia.}
 {- [`NR]: Nauru.}
 {- [`NP]: Nepal.}
 {- [`NL]: Netherlands.}
 {- [`AN]: Netherlands Antilles.}
 {- [`NC]: New Caledonia.}
 {- [`NZ]: New Zealand.}
 {- [`NI]: Nicaragua.}
 {- [`NE]: Niger.}
 {- [`NG]: Nigeria.}
 {- [`NU]: Niue.}
 {- [`NF]: Norfolk Island.}
 {- [`MK]: North Macedonia.}
 {- [`NO]: Norway.}
 {- [`OM]: Oman.}
 {- [`PK]: Pakistan.}
 {- [`PS]: Palestinian Territories.}
 {- [`PA]: Panama.}
 {- [`PG]: Papua New Guinea.}
 {- [`PY]: Paraguay.}
 {- [`PE]: Peru.}
 {- [`PH]: Philippines.}
 {- [`PN]: Pitcairn Islands.}
 {- [`PL]: Poland.}
 {- [`PT]: Portugal.}
 {- [`QA]: Qatar.}
 {- [`CM]: Cameroon.}
 {- [`RE]: Réunion.}
 {- [`RO]: Romania.}
 {- [`RU]: Russia.}
 {- [`RW]: Rwanda.}
 {- [`BL]: St. Barthélemy.}
 {- [`SH]: St. Helena.}
 {- [`KN]: St. Kitts & Nevis.}
 {- [`LC]: St. Lucia.}
 {- [`MF]: St. Martin.}
 {- [`PM]: St. Pierre & Miquelon.}
 {- [`WS]: Samoa.}
 {- [`SM]: San Marino.}
 {- [`ST]: São Tomé & Príncipe.}
 {- [`SA]: Saudi Arabia.}
 {- [`SN]: Senegal.}
 {- [`RS]: Serbia.}
 {- [`SC]: Seychelles.}
 {- [`SL]: Sierra Leone.}
 {- [`SG]: Singapore.}
 {- [`SX]: Sint Maarten.}
 {- [`SK]: Slovakia.}
 {- [`SI]: Slovenia.}
 {- [`SB]: Solomon Islands.}
 {- [`SO]: Somalia.}
 {- [`ZA]: South Africa.}
 {- [`GS]: South Georgia & South Sandwich Islands.}
 {- [`KR]: South Korea.}
 {- [`SS]: South Sudan.}
 {- [`ES]: Spain.}
 {- [`LK]: Sri Lanka.}
 {- [`VC]: St. Vincent & Grenadines.}
 {- [`SD]: Sudan.}
 {- [`SR]: Suriname.}
 {- [`SJ]: Svalbard & Jan Mayen.}
 {- [`SE]: Sweden.}
 {- [`CH]: Switzerland.}
 {- [`SY]: Syria.}
 {- [`TW]: Taiwan.}
 {- [`TJ]: Tajikistan.}
 {- [`TZ]: Tanzania.}
 {- [`TH]: Thailand.}
 {- [`TL]: Timor-Leste.}
 {- [`TG]: Togo.}
 {- [`TK]: Tokelau.}
 {- [`TO]: Tonga.}
 {- [`TT]: Trinidad & Tobago.}
 {- [`TA]: Tristan da Cunha.}
 {- [`TN]: Tunisia.}
 {- [`TR]: Türkiye.}
 {- [`TM]: Turkmenistan.}
 {- [`TC]: Turks & Caicos Islands.}
 {- [`TV]: Tuvalu.}
 {- [`UG]: Uganda.}
 {- [`UA]: Ukraine.}
 {- [`AE]: United Arab Emirates.}
 {- [`GB]: United Kingdom.}
 {- [`US]: United States.}
 {- [`UM]: U.S. Outlying Islands.}
 {- [`UY]: Uruguay.}
 {- [`UZ]: Uzbekistan.}
 {- [`VU]: Vanuatu.}
 {- [`VE]: Venezuela.}
 {- [`VN]: Vietnam.}
 {- [`VG]: British Virgin Islands.}
 {- [`WF]: Wallis & Futuna.}
 {- [`EH]: Western Sahara.}
 {- [`YE]: Yemen.}
 {- [`ZM]: Zambia.}
 {- [`ZW]: Zimbabwe.}
 {- [`ZZ]: Unknown Region.}} *)

type t = Types.country_code

let to_string : t -> string = function
  | `AF -> "AF"
  | `AX -> "AX"
  | `AL -> "AL"
  | `DZ -> "DZ"
  | `AD -> "AD"
  | `AO -> "AO"
  | `AI -> "AI"
  | `AG -> "AG"
  | `AR -> "AR"
  | `AM -> "AM"
  | `AW -> "AW"
  | `AC -> "AC"
  | `AU -> "AU"
  | `AT -> "AT"
  | `AZ -> "AZ"
  | `BS -> "BS"
  | `BH -> "BH"
  | `BD -> "BD"
  | `BB -> "BB"
  | `BY -> "BY"
  | `BE -> "BE"
  | `BZ -> "BZ"
  | `BJ -> "BJ"
  | `BM -> "BM"
  | `BT -> "BT"
  | `BO -> "BO"
  | `BA -> "BA"
  | `BW -> "BW"
  | `BV -> "BV"
  | `BR -> "BR"
  | `IO -> "IO"
  | `BN -> "BN"
  | `BG -> "BG"
  | `BF -> "BF"
  | `BI -> "BI"
  | `KH -> "KH"
  | `CA -> "CA"
  | `CV -> "CV"
  | `BQ -> "BQ"
  | `KY -> "KY"
  | `CF -> "CF"
  | `TD -> "TD"
  | `CL -> "CL"
  | `CN -> "CN"
  | `CX -> "CX"
  | `CC -> "CC"
  | `CO -> "CO"
  | `KM -> "KM"
  | `CG -> "CG"
  | `CD -> "CD"
  | `CK -> "CK"
  | `CR -> "CR"
  | `HR -> "HR"
  | `CU -> "CU"
  | `CW -> "CW"
  | `CY -> "CY"
  | `CZ -> "CZ"
  | `CI -> "CI"
  | `DK -> "DK"
  | `DJ -> "DJ"
  | `DM -> "DM"
  | `DO -> "DO"
  | `EC -> "EC"
  | `EG -> "EG"
  | `SV -> "SV"
  | `GQ -> "GQ"
  | `ER -> "ER"
  | `EE -> "EE"
  | `SZ -> "SZ"
  | `ET -> "ET"
  | `FK -> "FK"
  | `FO -> "FO"
  | `FJ -> "FJ"
  | `FI -> "FI"
  | `FR -> "FR"
  | `GF -> "GF"
  | `PF -> "PF"
  | `TF -> "TF"
  | `GA -> "GA"
  | `GM -> "GM"
  | `GE -> "GE"
  | `DE -> "DE"
  | `GH -> "GH"
  | `GI -> "GI"
  | `GR -> "GR"
  | `GL -> "GL"
  | `GD -> "GD"
  | `GP -> "GP"
  | `GT -> "GT"
  | `GG -> "GG"
  | `GN -> "GN"
  | `GW -> "GW"
  | `GY -> "GY"
  | `HT -> "HT"
  | `HM -> "HM"
  | `VA -> "VA"
  | `HN -> "HN"
  | `HK -> "HK"
  | `HU -> "HU"
  | `IS -> "IS"
  | `IN -> "IN"
  | `ID -> "ID"
  | `IR -> "IR"
  | `IQ -> "IQ"
  | `IE -> "IE"
  | `IM -> "IM"
  | `IL -> "IL"
  | `IT -> "IT"
  | `JM -> "JM"
  | `JP -> "JP"
  | `JE -> "JE"
  | `JO -> "JO"
  | `KZ -> "KZ"
  | `KE -> "KE"
  | `KI -> "KI"
  | `KP -> "KP"
  | `XK -> "XK"
  | `KW -> "KW"
  | `KG -> "KG"
  | `LA -> "LA"
  | `LV -> "LV"
  | `LB -> "LB"
  | `LS -> "LS"
  | `LR -> "LR"
  | `LY -> "LY"
  | `LI -> "LI"
  | `LT -> "LT"
  | `LU -> "LU"
  | `MO -> "MO"
  | `MG -> "MG"
  | `MW -> "MW"
  | `MY -> "MY"
  | `MV -> "MV"
  | `ML -> "ML"
  | `MT -> "MT"
  | `MQ -> "MQ"
  | `MR -> "MR"
  | `MU -> "MU"
  | `YT -> "YT"
  | `MX -> "MX"
  | `MD -> "MD"
  | `MC -> "MC"
  | `MN -> "MN"
  | `ME -> "ME"
  | `MS -> "MS"
  | `MA -> "MA"
  | `MZ -> "MZ"
  | `MM -> "MM"
  | `NA -> "NA"
  | `NR -> "NR"
  | `NP -> "NP"
  | `NL -> "NL"
  | `AN -> "AN"
  | `NC -> "NC"
  | `NZ -> "NZ"
  | `NI -> "NI"
  | `NE -> "NE"
  | `NG -> "NG"
  | `NU -> "NU"
  | `NF -> "NF"
  | `MK -> "MK"
  | `NO -> "NO"
  | `OM -> "OM"
  | `PK -> "PK"
  | `PS -> "PS"
  | `PA -> "PA"
  | `PG -> "PG"
  | `PY -> "PY"
  | `PE -> "PE"
  | `PH -> "PH"
  | `PN -> "PN"
  | `PL -> "PL"
  | `PT -> "PT"
  | `QA -> "QA"
  | `CM -> "CM"
  | `RE -> "RE"
  | `RO -> "RO"
  | `RU -> "RU"
  | `RW -> "RW"
  | `BL -> "BL"
  | `SH -> "SH"
  | `KN -> "KN"
  | `LC -> "LC"
  | `MF -> "MF"
  | `PM -> "PM"
  | `WS -> "WS"
  | `SM -> "SM"
  | `ST -> "ST"
  | `SA -> "SA"
  | `SN -> "SN"
  | `RS -> "RS"
  | `SC -> "SC"
  | `SL -> "SL"
  | `SG -> "SG"
  | `SX -> "SX"
  | `SK -> "SK"
  | `SI -> "SI"
  | `SB -> "SB"
  | `SO -> "SO"
  | `ZA -> "ZA"
  | `GS -> "GS"
  | `KR -> "KR"
  | `SS -> "SS"
  | `ES -> "ES"
  | `LK -> "LK"
  | `VC -> "VC"
  | `SD -> "SD"
  | `SR -> "SR"
  | `SJ -> "SJ"
  | `SE -> "SE"
  | `CH -> "CH"
  | `SY -> "SY"
  | `TW -> "TW"
  | `TJ -> "TJ"
  | `TZ -> "TZ"
  | `TH -> "TH"
  | `TL -> "TL"
  | `TG -> "TG"
  | `TK -> "TK"
  | `TO -> "TO"
  | `TT -> "TT"
  | `TA -> "TA"
  | `TN -> "TN"
  | `TR -> "TR"
  | `TM -> "TM"
  | `TC -> "TC"
  | `TV -> "TV"
  | `UG -> "UG"
  | `UA -> "UA"
  | `AE -> "AE"
  | `GB -> "GB"
  | `US -> "US"
  | `UM -> "UM"
  | `UY -> "UY"
  | `UZ -> "UZ"
  | `VU -> "VU"
  | `VE -> "VE"
  | `VN -> "VN"
  | `VG -> "VG"
  | `WF -> "WF"
  | `EH -> "EH"
  | `YE -> "YE"
  | `ZM -> "ZM"
  | `ZW -> "ZW"
  | `ZZ -> "ZZ"
  | `Unknown s -> s

let of_string : string -> t = function
  | "AF" -> `AF
  | "AX" -> `AX
  | "AL" -> `AL
  | "DZ" -> `DZ
  | "AD" -> `AD
  | "AO" -> `AO
  | "AI" -> `AI
  | "AG" -> `AG
  | "AR" -> `AR
  | "AM" -> `AM
  | "AW" -> `AW
  | "AC" -> `AC
  | "AU" -> `AU
  | "AT" -> `AT
  | "AZ" -> `AZ
  | "BS" -> `BS
  | "BH" -> `BH
  | "BD" -> `BD
  | "BB" -> `BB
  | "BY" -> `BY
  | "BE" -> `BE
  | "BZ" -> `BZ
  | "BJ" -> `BJ
  | "BM" -> `BM
  | "BT" -> `BT
  | "BO" -> `BO
  | "BA" -> `BA
  | "BW" -> `BW
  | "BV" -> `BV
  | "BR" -> `BR
  | "IO" -> `IO
  | "BN" -> `BN
  | "BG" -> `BG
  | "BF" -> `BF
  | "BI" -> `BI
  | "KH" -> `KH
  | "CA" -> `CA
  | "CV" -> `CV
  | "BQ" -> `BQ
  | "KY" -> `KY
  | "CF" -> `CF
  | "TD" -> `TD
  | "CL" -> `CL
  | "CN" -> `CN
  | "CX" -> `CX
  | "CC" -> `CC
  | "CO" -> `CO
  | "KM" -> `KM
  | "CG" -> `CG
  | "CD" -> `CD
  | "CK" -> `CK
  | "CR" -> `CR
  | "HR" -> `HR
  | "CU" -> `CU
  | "CW" -> `CW
  | "CY" -> `CY
  | "CZ" -> `CZ
  | "CI" -> `CI
  | "DK" -> `DK
  | "DJ" -> `DJ
  | "DM" -> `DM
  | "DO" -> `DO
  | "EC" -> `EC
  | "EG" -> `EG
  | "SV" -> `SV
  | "GQ" -> `GQ
  | "ER" -> `ER
  | "EE" -> `EE
  | "SZ" -> `SZ
  | "ET" -> `ET
  | "FK" -> `FK
  | "FO" -> `FO
  | "FJ" -> `FJ
  | "FI" -> `FI
  | "FR" -> `FR
  | "GF" -> `GF
  | "PF" -> `PF
  | "TF" -> `TF
  | "GA" -> `GA
  | "GM" -> `GM
  | "GE" -> `GE
  | "DE" -> `DE
  | "GH" -> `GH
  | "GI" -> `GI
  | "GR" -> `GR
  | "GL" -> `GL
  | "GD" -> `GD
  | "GP" -> `GP
  | "GT" -> `GT
  | "GG" -> `GG
  | "GN" -> `GN
  | "GW" -> `GW
  | "GY" -> `GY
  | "HT" -> `HT
  | "HM" -> `HM
  | "VA" -> `VA
  | "HN" -> `HN
  | "HK" -> `HK
  | "HU" -> `HU
  | "IS" -> `IS
  | "IN" -> `IN
  | "ID" -> `ID
  | "IR" -> `IR
  | "IQ" -> `IQ
  | "IE" -> `IE
  | "IM" -> `IM
  | "IL" -> `IL
  | "IT" -> `IT
  | "JM" -> `JM
  | "JP" -> `JP
  | "JE" -> `JE
  | "JO" -> `JO
  | "KZ" -> `KZ
  | "KE" -> `KE
  | "KI" -> `KI
  | "KP" -> `KP
  | "XK" -> `XK
  | "KW" -> `KW
  | "KG" -> `KG
  | "LA" -> `LA
  | "LV" -> `LV
  | "LB" -> `LB
  | "LS" -> `LS
  | "LR" -> `LR
  | "LY" -> `LY
  | "LI" -> `LI
  | "LT" -> `LT
  | "LU" -> `LU
  | "MO" -> `MO
  | "MG" -> `MG
  | "MW" -> `MW
  | "MY" -> `MY
  | "MV" -> `MV
  | "ML" -> `ML
  | "MT" -> `MT
  | "MQ" -> `MQ
  | "MR" -> `MR
  | "MU" -> `MU
  | "YT" -> `YT
  | "MX" -> `MX
  | "MD" -> `MD
  | "MC" -> `MC
  | "MN" -> `MN
  | "ME" -> `ME
  | "MS" -> `MS
  | "MA" -> `MA
  | "MZ" -> `MZ
  | "MM" -> `MM
  | "NA" -> `NA
  | "NR" -> `NR
  | "NP" -> `NP
  | "NL" -> `NL
  | "AN" -> `AN
  | "NC" -> `NC
  | "NZ" -> `NZ
  | "NI" -> `NI
  | "NE" -> `NE
  | "NG" -> `NG
  | "NU" -> `NU
  | "NF" -> `NF
  | "MK" -> `MK
  | "NO" -> `NO
  | "OM" -> `OM
  | "PK" -> `PK
  | "PS" -> `PS
  | "PA" -> `PA
  | "PG" -> `PG
  | "PY" -> `PY
  | "PE" -> `PE
  | "PH" -> `PH
  | "PN" -> `PN
  | "PL" -> `PL
  | "PT" -> `PT
  | "QA" -> `QA
  | "CM" -> `CM
  | "RE" -> `RE
  | "RO" -> `RO
  | "RU" -> `RU
  | "RW" -> `RW
  | "BL" -> `BL
  | "SH" -> `SH
  | "KN" -> `KN
  | "LC" -> `LC
  | "MF" -> `MF
  | "PM" -> `PM
  | "WS" -> `WS
  | "SM" -> `SM
  | "ST" -> `ST
  | "SA" -> `SA
  | "SN" -> `SN
  | "RS" -> `RS
  | "SC" -> `SC
  | "SL" -> `SL
  | "SG" -> `SG
  | "SX" -> `SX
  | "SK" -> `SK
  | "SI" -> `SI
  | "SB" -> `SB
  | "SO" -> `SO
  | "ZA" -> `ZA
  | "GS" -> `GS
  | "KR" -> `KR
  | "SS" -> `SS
  | "ES" -> `ES
  | "LK" -> `LK
  | "VC" -> `VC
  | "SD" -> `SD
  | "SR" -> `SR
  | "SJ" -> `SJ
  | "SE" -> `SE
  | "CH" -> `CH
  | "SY" -> `SY
  | "TW" -> `TW
  | "TJ" -> `TJ
  | "TZ" -> `TZ
  | "TH" -> `TH
  | "TL" -> `TL
  | "TG" -> `TG
  | "TK" -> `TK
  | "TO" -> `TO
  | "TT" -> `TT
  | "TA" -> `TA
  | "TN" -> `TN
  | "TR" -> `TR
  | "TM" -> `TM
  | "TC" -> `TC
  | "TV" -> `TV
  | "UG" -> `UG
  | "UA" -> `UA
  | "AE" -> `AE
  | "GB" -> `GB
  | "US" -> `US
  | "UM" -> `UM
  | "UY" -> `UY
  | "UZ" -> `UZ
  | "VU" -> `VU
  | "VE" -> `VE
  | "VN" -> `VN
  | "VG" -> `VG
  | "WF" -> `WF
  | "EH" -> `EH
  | "YE" -> `YE
  | "ZM" -> `ZM
  | "ZW" -> `ZW
  | "ZZ" -> `ZZ
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CountryCode" ~dec:of_string ~enc:to_string Jsont.string))
