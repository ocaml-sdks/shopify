(** The object type [Shop].

The central hub for store-wide settings and information accessible through the Storefront API. Provides the shop's name, description, and branding configuration including logos and colors through the {{:https://shopify.dev/docs/api/storefront/current/objects/Brand} [Brand]} object.

Access store policies such as privacy, refund, shipping, and terms of service via {{:https://shopify.dev/docs/api/storefront/current/objects/ShopPolicy} [ShopPolicy]}, and the subscription policy via {{:https://shopify.dev/docs/api/storefront/current/objects/ShopPolicyWithDefault} [ShopPolicyWithDefault]}. {{:https://shopify.dev/docs/api/storefront/current/objects/PaymentSettings} [PaymentSettings]} expose accepted card brands, supported digital wallets, and enabled presentment currencies. The object also includes the primary {{:https://shopify.dev/docs/api/storefront/current/objects/Domain} [Domain]}, countries the shop ships to, {{:https://shopify.dev/docs/api/storefront/current/objects/ShopPayInstallmentsPricing} [ShopPayInstallmentsPricing]}, and {{:https://shopify.dev/docs/api/storefront/current/objects/SocialLoginProvider} [SocialLoginProvider]} options for customer accounts. *)

open Graphql_select

type t = Types.shop

(** The shop's branding configuration. *)
let brand (sel : ('a, Types.brand) Selection.t) : ('a option, t) Selection.t =
  Field.obj "brand" "Brand" Field.named sel

(** The shop's contact information. *)
let contact_information (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "contactInformation" "ShopPolicy" Field.named sel

(** Translations for customer accounts. *)
let customer_account_translations (sel : ('a, Types.translation) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "customerAccountTranslations" "Translation"
    Field.(list (non_null named))
    sel

(** The URL for the customer account (only present if shop has a customer account vanity domain). *)
let customer_account_url : (string option, t) Selection.t =
  Field.scalar "customerAccountUrl" "String" Field.named Jsont.string

(** A description of the shop. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The shop's legal notice. *)
let legal_notice (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "legalNotice" "ShopPolicy" Field.named sel

(** A {{:https://shopify.dev/docs/apps/build/custom-data} custom field}, including its [namespace] and [key], that's associated with a Shopify resource for the purposes of adding and storing additional information.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The identifier for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [identifiers]: The list of metafields to retrieve by namespace and key.

The input must not contain more than [250] values.}} *)
let metafields ~(identifiers : Types.has_metafields_identifier list)
    (sel : ('a, Types.metafield) Selection.t) : ('a option list, t) Selection.t
    =
  Field.obj "metafields" "Metafield"
    Field.(non_null (list named))
    ~args:
      [
        Field.arg "identifiers" "[HasMetafieldsIdentifier!]!"
          (Jsont.list Input.jsont) identifiers;
      ]
    sel

(** A string representing the way currency is formatted when the currency isn’t specified. *)
let money_format : (string, t) Selection.t =
  Field.scalar "moneyFormat" "String" Field.(non_null named) Jsont.string

(** The shop’s name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Settings related to payments. *)
let payment_settings (sel : ('a, Types.payment_settings) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "paymentSettings" "PaymentSettings" Field.(non_null named) sel

(** The primary domain of the shop’s Online Store. *)
let primary_domain (sel : ('a, Types.domain) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "primaryDomain" "Domain" Field.(non_null named) sel

(** The shop’s privacy policy. *)
let privacy_policy (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "privacyPolicy" "ShopPolicy" Field.named sel

(** The shop’s refund policy. *)
let refund_policy (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "refundPolicy" "ShopPolicy" Field.named sel

(** The shop’s shipping policy. *)
let shipping_policy (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "shippingPolicy" "ShopPolicy" Field.named sel

(** Countries that the shop ships to. *)
let ships_to_countries : (Types.country_code list, t) Selection.t =
  Field.scalar "shipsToCountries" "CountryCode"
    Field.(non_null (list (non_null named)))
    Country_code.jsont

(** The Shop Pay Installments pricing information for the shop. *)
let shop_pay_installments_pricing
    (sel : ('a, Types.shop_pay_installments_pricing) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "shopPayInstallmentsPricing" "ShopPayInstallmentsPricing"
    Field.named sel

(** The social login providers for customer accounts. *)
let social_login_providers (sel : ('a, Types.social_login_provider) Selection.t)
    : ('a list, t) Selection.t =
  Field.obj "socialLoginProviders" "SocialLoginProvider"
    Field.(non_null (list (non_null named)))
    sel

(** The shop’s subscription policy. *)
let subscription_policy (sel : ('a, Types.shop_policy_with_default) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "subscriptionPolicy" "ShopPolicyWithDefault" Field.named sel

(** The shop's terms of sale. *)
let terms_of_sale (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "termsOfSale" "ShopPolicy" Field.named sel

(** The shop’s terms of service. *)
let terms_of_service (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "termsOfService" "ShopPolicy" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [Shop] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Shop" sel ids
