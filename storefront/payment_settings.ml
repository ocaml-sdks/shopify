(** The object type [PaymentSettings].

Settings related to payments. *)

open Graphql_select

type t = Types.payment_settings

(** List of the card brands which the business entity accepts. *)
let accepted_card_brands : (Types.card_brand list, t) Selection.t =
  Field.scalar "acceptedCardBrands" "CardBrand"
    Field.(non_null (list (non_null named)))
    Card_brand.jsont

(** The url pointing to the endpoint to vault credit cards. *)
let card_vault_url : (Types.url, t) Selection.t =
  Field.scalar "cardVaultUrl" "URL" Field.(non_null named) Url.jsont

(** The country where the shop is located. When multiple business entities operate within the shop, then this will represent the country of the business entity that's serving the specified buyer context. *)
let country_code : (Types.country_code, t) Selection.t =
  Field.scalar "countryCode" "CountryCode"
    Field.(non_null named)
    Country_code.jsont

(** The three-letter code for the shop's primary currency. *)
let currency_code : (Types.currency_code, t) Selection.t =
  Field.scalar "currencyCode" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont

(** A list of enabled currencies (ISO 4217 format) that the shop accepts. Merchants can enable currencies from their Shopify Payments settings in the Shopify admin. *)
let enabled_presentment_currencies : (Types.currency_code list, t) Selection.t =
  Field.scalar "enabledPresentmentCurrencies" "CurrencyCode"
    Field.(non_null (list (non_null named)))
    Currency_code.jsont

(** The shop’s Shopify Payments account ID. *)
let shopify_payments_account_id : (string option, t) Selection.t =
  Field.scalar "shopifyPaymentsAccountId" "String" Field.named Jsont.string

(** List of the digital wallets which the business entity supports. *)
let supported_digital_wallets : (Types.digital_wallet list, t) Selection.t =
  Field.scalar "supportedDigitalWallets" "DigitalWallet"
    Field.(non_null (list (non_null named)))
    Digital_wallet.jsont
