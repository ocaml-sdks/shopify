(** The enum [CurrencyCode].

The three-letter currency codes that represent the world currencies used in stores. These include standard ISO 4217 codes, legacy codes, and non-standard codes.

{ul
 {- [`USD]: United States Dollars (USD).}
 {- [`EUR]: Euro (EUR).}
 {- [`GBP]: United Kingdom Pounds (GBP).}
 {- [`CAD]: Canadian Dollars (CAD).}
 {- [`AFN]: Afghan Afghani (AFN).}
 {- [`ALL]: Albanian Lek (ALL).}
 {- [`DZD]: Algerian Dinar (DZD).}
 {- [`AOA]: Angolan Kwanza (AOA).}
 {- [`ARS]: Argentine Pesos (ARS).}
 {- [`AMD]: Armenian Dram (AMD).}
 {- [`AWG]: Aruban Florin (AWG).}
 {- [`AUD]: Australian Dollars (AUD).}
 {- [`BBD]: Barbadian Dollar (BBD).}
 {- [`AZN]: Azerbaijani Manat (AZN).}
 {- [`BDT]: Bangladesh Taka (BDT).}
 {- [`BSD]: Bahamian Dollar (BSD).}
 {- [`BHD]: Bahraini Dinar (BHD).}
 {- [`BIF]: Burundian Franc (BIF).}
 {- [`BZD]: Belize Dollar (BZD).}
 {- [`BMD]: Bermudian Dollar (BMD).}
 {- [`BTN]: Bhutanese Ngultrum (BTN).}
 {- [`BAM]: Bosnia and Herzegovina Convertible Mark (BAM).}
 {- [`BRL]: Brazilian Real (BRL).}
 {- [`BOB]: Bolivian Boliviano (BOB).}
 {- [`BWP]: Botswana Pula (BWP).}
 {- [`BND]: Brunei Dollar (BND).}
 {- [`BGN]: Bulgarian Lev (BGN).}
 {- [`MMK]: Burmese Kyat (MMK).}
 {- [`KHR]: Cambodian Riel.}
 {- [`CVE]: Cape Verdean escudo (CVE).}
 {- [`XCG]: Caribbean Guilder (XCG).}
 {- [`KYD]: Cayman Dollars (KYD).}
 {- [`XAF]: Central African CFA Franc (XAF).}
 {- [`CLP]: Chilean Peso (CLP).}
 {- [`CNY]: Chinese Yuan Renminbi (CNY).}
 {- [`COP]: Colombian Peso (COP).}
 {- [`KMF]: Comorian Franc (KMF).}
 {- [`CDF]: Congolese franc (CDF).}
 {- [`CRC]: Costa Rican Colones (CRC).}
 {- [`HRK]: Croatian Kuna (HRK).}
 {- [`CZK]: Czech Koruny (CZK).}
 {- [`DKK]: Danish Kroner (DKK).}
 {- [`DOP]: Dominican Peso (DOP).}
 {- [`XCD]: East Caribbean Dollar (XCD).}
 {- [`EGP]: Egyptian Pound (EGP).}
 {- [`ERN]: Eritrean Nakfa (ERN).}
 {- [`ETB]: Ethiopian Birr (ETB).}
 {- [`FKP]: Falkland Islands Pounds (FKP).}
 {- [`XPF]: CFP Franc (XPF).}
 {- [`FJD]: Fijian Dollars (FJD).}
 {- [`GIP]: Gibraltar Pounds (GIP).}
 {- [`GMD]: Gambian Dalasi (GMD).}
 {- [`GHS]: Ghanaian Cedi (GHS).}
 {- [`GTQ]: Guatemalan Quetzal (GTQ).}
 {- [`GYD]: Guyanese Dollar (GYD).}
 {- [`GEL]: Georgian Lari (GEL).}
 {- [`HTG]: Haitian Gourde (HTG).}
 {- [`HNL]: Honduran Lempira (HNL).}
 {- [`HKD]: Hong Kong Dollars (HKD).}
 {- [`HUF]: Hungarian Forint (HUF).}
 {- [`ISK]: Icelandic Kronur (ISK).}
 {- [`INR]: Indian Rupees (INR).}
 {- [`IDR]: Indonesian Rupiah (IDR).}
 {- [`ILS]: Israeli New Shekel (NIS).}
 {- [`IQD]: Iraqi Dinar (IQD).}
 {- [`JMD]: Jamaican Dollars (JMD).}
 {- [`JPY]: Japanese Yen (JPY).}
 {- [`JEP]: Jersey Pound.}
 {- [`JOD]: Jordanian Dinar (JOD).}
 {- [`KZT]: Kazakhstani Tenge (KZT).}
 {- [`KES]: Kenyan Shilling (KES).}
 {- [`KID]: Kiribati Dollar (KID).}
 {- [`KWD]: Kuwaiti Dinar (KWD).}
 {- [`KGS]: Kyrgyzstani Som (KGS).}
 {- [`LAK]: Laotian Kip (LAK).}
 {- [`LVL]: Latvian Lati (LVL).}
 {- [`LBP]: Lebanese Pounds (LBP).}
 {- [`LSL]: Lesotho Loti (LSL).}
 {- [`LRD]: Liberian Dollar (LRD).}
 {- [`LTL]: Lithuanian Litai (LTL).}
 {- [`MGA]: Malagasy Ariary (MGA).}
 {- [`MKD]: Macedonia Denar (MKD).}
 {- [`MOP]: Macanese Pataca (MOP).}
 {- [`MWK]: Malawian Kwacha (MWK).}
 {- [`MVR]: Maldivian Rufiyaa (MVR).}
 {- [`MRU]: Mauritanian Ouguiya (MRU).}
 {- [`MXN]: Mexican Pesos (MXN).}
 {- [`MYR]: Malaysian Ringgits (MYR).}
 {- [`MUR]: Mauritian Rupee (MUR).}
 {- [`MDL]: Moldovan Leu (MDL).}
 {- [`MAD]: Moroccan Dirham.}
 {- [`MNT]: Mongolian Tugrik.}
 {- [`MZN]: Mozambican Metical.}
 {- [`NAD]: Namibian Dollar.}
 {- [`NPR]: Nepalese Rupee (NPR).}
 {- [`ANG]: Netherlands Antillean Guilder.}
 {- [`NZD]: New Zealand Dollars (NZD).}
 {- [`NIO]: Nicaraguan Córdoba (NIO).}
 {- [`NGN]: Nigerian Naira (NGN).}
 {- [`NOK]: Norwegian Kroner (NOK).}
 {- [`OMR]: Omani Rial (OMR).}
 {- [`PAB]: Panamian Balboa (PAB).}
 {- [`PKR]: Pakistani Rupee (PKR).}
 {- [`PGK]: Papua New Guinean Kina (PGK).}
 {- [`PYG]: Paraguayan Guarani (PYG).}
 {- [`PEN]: Peruvian Nuevo Sol (PEN).}
 {- [`PHP]: Philippine Peso (PHP).}
 {- [`PLN]: Polish Zlotych (PLN).}
 {- [`QAR]: Qatari Rial (QAR).}
 {- [`RON]: Romanian Lei (RON).}
 {- [`RUB]: Russian Rubles (RUB).}
 {- [`RWF]: Rwandan Franc (RWF).}
 {- [`WST]: Samoan Tala (WST).}
 {- [`SHP]: Saint Helena Pounds (SHP).}
 {- [`SAR]: Saudi Riyal (SAR).}
 {- [`RSD]: Serbian dinar (RSD).}
 {- [`SCR]: Seychellois Rupee (SCR).}
 {- [`SGD]: Singapore Dollars (SGD).}
 {- [`SDG]: Sudanese Pound (SDG).}
 {- [`SOS]: Somali Shilling (SOS).}
 {- [`SYP]: Syrian Pound (SYP).}
 {- [`ZAR]: South African Rand (ZAR).}
 {- [`KRW]: South Korean Won (KRW).}
 {- [`SSP]: South Sudanese Pound (SSP).}
 {- [`SBD]: Solomon Islands Dollar (SBD).}
 {- [`LKR]: Sri Lankan Rupees (LKR).}
 {- [`SRD]: Surinamese Dollar (SRD).}
 {- [`SZL]: Swazi Lilangeni (SZL).}
 {- [`SEK]: Swedish Kronor (SEK).}
 {- [`CHF]: Swiss Francs (CHF).}
 {- [`TWD]: Taiwan Dollars (TWD).}
 {- [`THB]: Thai baht (THB).}
 {- [`TZS]: Tanzanian Shilling (TZS).}
 {- [`TTD]: Trinidad and Tobago Dollars (TTD).}
 {- [`TND]: Tunisian Dinar (TND).}
 {- [`TRY]: Turkish Lira (TRY).}
 {- [`TMT]: Turkmenistani Manat (TMT).}
 {- [`UGX]: Ugandan Shilling (UGX).}
 {- [`UAH]: Ukrainian Hryvnia (UAH).}
 {- [`AED]: United Arab Emirates Dirham (AED).}
 {- [`UYU]: Uruguayan Pesos (UYU).}
 {- [`UZS]: Uzbekistan som (UZS).}
 {- [`VUV]: Vanuatu Vatu (VUV).}
 {- [`VES]: Venezuelan Bolivares Soberanos (VES).}
 {- [`VND]: Vietnamese đồng (VND).}
 {- [`XOF]: West African CFA franc (XOF).}
 {- [`YER]: Yemeni Rial (YER).}
 {- [`ZMW]: Zambian Kwacha (ZMW).}
 {- [`BYN]: Belarusian Ruble (BYN).}
 {- [`BYR]: Belarusian Ruble (BYR).}
 {- [`DJF]: Djiboutian Franc (DJF).}
 {- [`GNF]: Guinean Franc (GNF).}
 {- [`IRR]: Iranian Rial (IRR).}
 {- [`LYD]: Libyan Dinar (LYD).}
 {- [`SLL]: Sierra Leonean Leone (SLL).}
 {- [`STD]: Sao Tome And Principe Dobra (STD).}
 {- [`STN]: Sao Tome And Principe Dobra (STN).}
 {- [`TJS]: Tajikistani Somoni (TJS).}
 {- [`TOP]: Tongan Pa'anga (TOP).}
 {- [`VED]: Venezuelan Bolivares (VED).}
 {- [`VEF]: Venezuelan Bolivares (VEF).}
 {- [`XXX]: Unrecognized currency.}} *)

type t = Types.currency_code

let to_string : t -> string = function
  | `USD -> "USD"
  | `EUR -> "EUR"
  | `GBP -> "GBP"
  | `CAD -> "CAD"
  | `AFN -> "AFN"
  | `ALL -> "ALL"
  | `DZD -> "DZD"
  | `AOA -> "AOA"
  | `ARS -> "ARS"
  | `AMD -> "AMD"
  | `AWG -> "AWG"
  | `AUD -> "AUD"
  | `BBD -> "BBD"
  | `AZN -> "AZN"
  | `BDT -> "BDT"
  | `BSD -> "BSD"
  | `BHD -> "BHD"
  | `BIF -> "BIF"
  | `BZD -> "BZD"
  | `BMD -> "BMD"
  | `BTN -> "BTN"
  | `BAM -> "BAM"
  | `BRL -> "BRL"
  | `BOB -> "BOB"
  | `BWP -> "BWP"
  | `BND -> "BND"
  | `BGN -> "BGN"
  | `MMK -> "MMK"
  | `KHR -> "KHR"
  | `CVE -> "CVE"
  | `XCG -> "XCG"
  | `KYD -> "KYD"
  | `XAF -> "XAF"
  | `CLP -> "CLP"
  | `CNY -> "CNY"
  | `COP -> "COP"
  | `KMF -> "KMF"
  | `CDF -> "CDF"
  | `CRC -> "CRC"
  | `HRK -> "HRK"
  | `CZK -> "CZK"
  | `DKK -> "DKK"
  | `DOP -> "DOP"
  | `XCD -> "XCD"
  | `EGP -> "EGP"
  | `ERN -> "ERN"
  | `ETB -> "ETB"
  | `FKP -> "FKP"
  | `XPF -> "XPF"
  | `FJD -> "FJD"
  | `GIP -> "GIP"
  | `GMD -> "GMD"
  | `GHS -> "GHS"
  | `GTQ -> "GTQ"
  | `GYD -> "GYD"
  | `GEL -> "GEL"
  | `HTG -> "HTG"
  | `HNL -> "HNL"
  | `HKD -> "HKD"
  | `HUF -> "HUF"
  | `ISK -> "ISK"
  | `INR -> "INR"
  | `IDR -> "IDR"
  | `ILS -> "ILS"
  | `IQD -> "IQD"
  | `JMD -> "JMD"
  | `JPY -> "JPY"
  | `JEP -> "JEP"
  | `JOD -> "JOD"
  | `KZT -> "KZT"
  | `KES -> "KES"
  | `KID -> "KID"
  | `KWD -> "KWD"
  | `KGS -> "KGS"
  | `LAK -> "LAK"
  | `LVL -> "LVL"
  | `LBP -> "LBP"
  | `LSL -> "LSL"
  | `LRD -> "LRD"
  | `LTL -> "LTL"
  | `MGA -> "MGA"
  | `MKD -> "MKD"
  | `MOP -> "MOP"
  | `MWK -> "MWK"
  | `MVR -> "MVR"
  | `MRU -> "MRU"
  | `MXN -> "MXN"
  | `MYR -> "MYR"
  | `MUR -> "MUR"
  | `MDL -> "MDL"
  | `MAD -> "MAD"
  | `MNT -> "MNT"
  | `MZN -> "MZN"
  | `NAD -> "NAD"
  | `NPR -> "NPR"
  | `ANG -> "ANG"
  | `NZD -> "NZD"
  | `NIO -> "NIO"
  | `NGN -> "NGN"
  | `NOK -> "NOK"
  | `OMR -> "OMR"
  | `PAB -> "PAB"
  | `PKR -> "PKR"
  | `PGK -> "PGK"
  | `PYG -> "PYG"
  | `PEN -> "PEN"
  | `PHP -> "PHP"
  | `PLN -> "PLN"
  | `QAR -> "QAR"
  | `RON -> "RON"
  | `RUB -> "RUB"
  | `RWF -> "RWF"
  | `WST -> "WST"
  | `SHP -> "SHP"
  | `SAR -> "SAR"
  | `RSD -> "RSD"
  | `SCR -> "SCR"
  | `SGD -> "SGD"
  | `SDG -> "SDG"
  | `SOS -> "SOS"
  | `SYP -> "SYP"
  | `ZAR -> "ZAR"
  | `KRW -> "KRW"
  | `SSP -> "SSP"
  | `SBD -> "SBD"
  | `LKR -> "LKR"
  | `SRD -> "SRD"
  | `SZL -> "SZL"
  | `SEK -> "SEK"
  | `CHF -> "CHF"
  | `TWD -> "TWD"
  | `THB -> "THB"
  | `TZS -> "TZS"
  | `TTD -> "TTD"
  | `TND -> "TND"
  | `TRY -> "TRY"
  | `TMT -> "TMT"
  | `UGX -> "UGX"
  | `UAH -> "UAH"
  | `AED -> "AED"
  | `UYU -> "UYU"
  | `UZS -> "UZS"
  | `VUV -> "VUV"
  | `VES -> "VES"
  | `VND -> "VND"
  | `XOF -> "XOF"
  | `YER -> "YER"
  | `ZMW -> "ZMW"
  | `BYN -> "BYN"
  | `BYR -> "BYR"
  | `DJF -> "DJF"
  | `GNF -> "GNF"
  | `IRR -> "IRR"
  | `LYD -> "LYD"
  | `SLL -> "SLL"
  | `STD -> "STD"
  | `STN -> "STN"
  | `TJS -> "TJS"
  | `TOP -> "TOP"
  | `VED -> "VED"
  | `VEF -> "VEF"
  | `XXX -> "XXX"
  | `Unknown s -> s

let of_string : string -> t = function
  | "USD" -> `USD
  | "EUR" -> `EUR
  | "GBP" -> `GBP
  | "CAD" -> `CAD
  | "AFN" -> `AFN
  | "ALL" -> `ALL
  | "DZD" -> `DZD
  | "AOA" -> `AOA
  | "ARS" -> `ARS
  | "AMD" -> `AMD
  | "AWG" -> `AWG
  | "AUD" -> `AUD
  | "BBD" -> `BBD
  | "AZN" -> `AZN
  | "BDT" -> `BDT
  | "BSD" -> `BSD
  | "BHD" -> `BHD
  | "BIF" -> `BIF
  | "BZD" -> `BZD
  | "BMD" -> `BMD
  | "BTN" -> `BTN
  | "BAM" -> `BAM
  | "BRL" -> `BRL
  | "BOB" -> `BOB
  | "BWP" -> `BWP
  | "BND" -> `BND
  | "BGN" -> `BGN
  | "MMK" -> `MMK
  | "KHR" -> `KHR
  | "CVE" -> `CVE
  | "XCG" -> `XCG
  | "KYD" -> `KYD
  | "XAF" -> `XAF
  | "CLP" -> `CLP
  | "CNY" -> `CNY
  | "COP" -> `COP
  | "KMF" -> `KMF
  | "CDF" -> `CDF
  | "CRC" -> `CRC
  | "HRK" -> `HRK
  | "CZK" -> `CZK
  | "DKK" -> `DKK
  | "DOP" -> `DOP
  | "XCD" -> `XCD
  | "EGP" -> `EGP
  | "ERN" -> `ERN
  | "ETB" -> `ETB
  | "FKP" -> `FKP
  | "XPF" -> `XPF
  | "FJD" -> `FJD
  | "GIP" -> `GIP
  | "GMD" -> `GMD
  | "GHS" -> `GHS
  | "GTQ" -> `GTQ
  | "GYD" -> `GYD
  | "GEL" -> `GEL
  | "HTG" -> `HTG
  | "HNL" -> `HNL
  | "HKD" -> `HKD
  | "HUF" -> `HUF
  | "ISK" -> `ISK
  | "INR" -> `INR
  | "IDR" -> `IDR
  | "ILS" -> `ILS
  | "IQD" -> `IQD
  | "JMD" -> `JMD
  | "JPY" -> `JPY
  | "JEP" -> `JEP
  | "JOD" -> `JOD
  | "KZT" -> `KZT
  | "KES" -> `KES
  | "KID" -> `KID
  | "KWD" -> `KWD
  | "KGS" -> `KGS
  | "LAK" -> `LAK
  | "LVL" -> `LVL
  | "LBP" -> `LBP
  | "LSL" -> `LSL
  | "LRD" -> `LRD
  | "LTL" -> `LTL
  | "MGA" -> `MGA
  | "MKD" -> `MKD
  | "MOP" -> `MOP
  | "MWK" -> `MWK
  | "MVR" -> `MVR
  | "MRU" -> `MRU
  | "MXN" -> `MXN
  | "MYR" -> `MYR
  | "MUR" -> `MUR
  | "MDL" -> `MDL
  | "MAD" -> `MAD
  | "MNT" -> `MNT
  | "MZN" -> `MZN
  | "NAD" -> `NAD
  | "NPR" -> `NPR
  | "ANG" -> `ANG
  | "NZD" -> `NZD
  | "NIO" -> `NIO
  | "NGN" -> `NGN
  | "NOK" -> `NOK
  | "OMR" -> `OMR
  | "PAB" -> `PAB
  | "PKR" -> `PKR
  | "PGK" -> `PGK
  | "PYG" -> `PYG
  | "PEN" -> `PEN
  | "PHP" -> `PHP
  | "PLN" -> `PLN
  | "QAR" -> `QAR
  | "RON" -> `RON
  | "RUB" -> `RUB
  | "RWF" -> `RWF
  | "WST" -> `WST
  | "SHP" -> `SHP
  | "SAR" -> `SAR
  | "RSD" -> `RSD
  | "SCR" -> `SCR
  | "SGD" -> `SGD
  | "SDG" -> `SDG
  | "SOS" -> `SOS
  | "SYP" -> `SYP
  | "ZAR" -> `ZAR
  | "KRW" -> `KRW
  | "SSP" -> `SSP
  | "SBD" -> `SBD
  | "LKR" -> `LKR
  | "SRD" -> `SRD
  | "SZL" -> `SZL
  | "SEK" -> `SEK
  | "CHF" -> `CHF
  | "TWD" -> `TWD
  | "THB" -> `THB
  | "TZS" -> `TZS
  | "TTD" -> `TTD
  | "TND" -> `TND
  | "TRY" -> `TRY
  | "TMT" -> `TMT
  | "UGX" -> `UGX
  | "UAH" -> `UAH
  | "AED" -> `AED
  | "UYU" -> `UYU
  | "UZS" -> `UZS
  | "VUV" -> `VUV
  | "VES" -> `VES
  | "VND" -> `VND
  | "XOF" -> `XOF
  | "YER" -> `YER
  | "ZMW" -> `ZMW
  | "BYN" -> `BYN
  | "BYR" -> `BYR
  | "DJF" -> `DJF
  | "GNF" -> `GNF
  | "IRR" -> `IRR
  | "LYD" -> `LYD
  | "SLL" -> `SLL
  | "STD" -> `STD
  | "STN" -> `STN
  | "TJS" -> `TJS
  | "TOP" -> `TOP
  | "VED" -> `VED
  | "VEF" -> `VEF
  | "XXX" -> `XXX
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CurrencyCode" ~dec:of_string ~enc:to_string Jsont.string))
