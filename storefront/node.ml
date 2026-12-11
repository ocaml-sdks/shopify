(** The interface [Node].

Enables global object identification following the {{:https://relay.dev/graphql/objectidentification.htm#sec-Node-Interface} Relay specification}. Any type implementing this interface has a globally-unique [id] field and can be fetched directly using the {{:https://shopify.dev/docs/api/storefront/current/queries/node} [node]} or {{:https://shopify.dev/docs/api/storefront/current/queries/nodes} [nodes]} queries. *)

open Graphql_select

type t = Types.node

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** [on_applied_gift_card sel] is [sel] on the objects of type [AppliedGiftCard], and [None] on the others. *)
let on_applied_gift_card (sel : ('a, Types.applied_gift_card) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AppliedGiftCard" [ "AppliedGiftCard" ] sel

(** [on_article sel] is [sel] on the objects of type [Article], and [None] on the others. *)
let on_article (sel : ('a, Types.article) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Article" [ "Article" ] sel

(** [on_blog sel] is [sel] on the objects of type [Blog], and [None] on the others. *)
let on_blog (sel : ('a, Types.blog) Selection.t) : ('a option, t) Selection.t =
  Field.on "Blog" [ "Blog" ] sel

(** [on_cart sel] is [sel] on the objects of type [Cart], and [None] on the others. *)
let on_cart (sel : ('a, Types.cart) Selection.t) : ('a option, t) Selection.t =
  Field.on "Cart" [ "Cart" ] sel

(** [on_cart_line sel] is [sel] on the objects of type [CartLine], and [None] on the others. *)
let on_cart_line (sel : ('a, Types.cart_line) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartLine" [ "CartLine" ] sel

(** [on_collection sel] is [sel] on the objects of type [Collection], and [None] on the others. *)
let on_collection (sel : ('a, Types.collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Collection" [ "Collection" ] sel

(** [on_comment sel] is [sel] on the objects of type [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment" [ "Comment" ] sel

(** [on_company sel] is [sel] on the objects of type [Company], and [None] on the others. *)
let on_company (sel : ('a, Types.company) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Company" [ "Company" ] sel

(** [on_company_contact sel] is [sel] on the objects of type [CompanyContact], and [None] on the others. *)
let on_company_contact (sel : ('a, Types.company_contact) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CompanyContact" [ "CompanyContact" ] sel

(** [on_company_location sel] is [sel] on the objects of type [CompanyLocation], and [None] on the others. *)
let on_company_location (sel : ('a, Types.company_location) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CompanyLocation" [ "CompanyLocation" ] sel

(** [on_componentizable_cart_line sel] is [sel] on the objects of type [ComponentizableCartLine], and [None] on the others. *)
let on_componentizable_cart_line
    (sel : ('a, Types.componentizable_cart_line) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ComponentizableCartLine" [ "ComponentizableCartLine" ] sel

(** [on_external_video sel] is [sel] on the objects of type [ExternalVideo], and [None] on the others. *)
let on_external_video (sel : ('a, Types.external_video) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ExternalVideo" [ "ExternalVideo" ] sel

(** [on_generic_file sel] is [sel] on the objects of type [GenericFile], and [None] on the others. *)
let on_generic_file (sel : ('a, Types.generic_file) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GenericFile" [ "GenericFile" ] sel

(** [on_location sel] is [sel] on the objects of type [Location], and [None] on the others. *)
let on_location (sel : ('a, Types.location) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Location" [ "Location" ] sel

(** [on_mailing_address sel] is [sel] on the objects of type [MailingAddress], and [None] on the others. *)
let on_mailing_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MailingAddress" [ "MailingAddress" ] sel

(** [on_market sel] is [sel] on the objects of type [Market], and [None] on the others. *)
let on_market (sel : ('a, Types.market) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Market" [ "Market" ] sel

(** [on_media_image sel] is [sel] on the objects of type [MediaImage], and [None] on the others. *)
let on_media_image (sel : ('a, Types.media_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MediaImage" [ "MediaImage" ] sel

(** [on_media_presentation sel] is [sel] on the objects of type [MediaPresentation], and [None] on the others. *)
let on_media_presentation (sel : ('a, Types.media_presentation) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MediaPresentation" [ "MediaPresentation" ] sel

(** [on_menu sel] is [sel] on the objects of type [Menu], and [None] on the others. *)
let on_menu (sel : ('a, Types.menu) Selection.t) : ('a option, t) Selection.t =
  Field.on "Menu" [ "Menu" ] sel

(** [on_menu_item sel] is [sel] on the objects of type [MenuItem], and [None] on the others. *)
let on_menu_item (sel : ('a, Types.menu_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MenuItem" [ "MenuItem" ] sel

(** [on_metafield sel] is [sel] on the objects of type [Metafield], and [None] on the others. *)
let on_metafield (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Metafield" [ "Metafield" ] sel

(** [on_metaobject sel] is [sel] on the objects of type [Metaobject], and [None] on the others. *)
let on_metaobject (sel : ('a, Types.metaobject) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Metaobject" [ "Metaobject" ] sel

(** [on_model3d sel] is [sel] on the objects of type [Model3d], and [None] on the others. *)
let on_model3d (sel : ('a, Types.model3d) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Model3d" [ "Model3d" ] sel

(** [on_order sel] is [sel] on the objects of type [Order], and [None] on the others. *)
let on_order (sel : ('a, Types.order) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Order" [ "Order" ] sel

(** [on_page sel] is [sel] on the objects of type [Page], and [None] on the others. *)
let on_page (sel : ('a, Types.page) Selection.t) : ('a option, t) Selection.t =
  Field.on "Page" [ "Page" ] sel

(** [on_product sel] is [sel] on the objects of type [Product], and [None] on the others. *)
let on_product (sel : ('a, Types.product) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Product" [ "Product" ] sel

(** [on_product_option sel] is [sel] on the objects of type [ProductOption], and [None] on the others. *)
let on_product_option (sel : ('a, Types.product_option) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProductOption" [ "ProductOption" ] sel

(** [on_product_option_value sel] is [sel] on the objects of type [ProductOptionValue], and [None] on the others. *)
let on_product_option_value (sel : ('a, Types.product_option_value) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "ProductOptionValue" [ "ProductOptionValue" ] sel

(** [on_product_variant sel] is [sel] on the objects of type [ProductVariant], and [None] on the others. *)
let on_product_variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProductVariant" [ "ProductVariant" ] sel

(** [on_shop sel] is [sel] on the objects of type [Shop], and [None] on the others. *)
let on_shop (sel : ('a, Types.shop) Selection.t) : ('a option, t) Selection.t =
  Field.on "Shop" [ "Shop" ] sel

(** [on_shop_pay_installments_financing_plan sel] is [sel] on the objects of type [ShopPayInstallmentsFinancingPlan], and [None] on the others. *)
let on_shop_pay_installments_financing_plan
    (sel : ('a, Types.shop_pay_installments_financing_plan) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ShopPayInstallmentsFinancingPlan"
    [ "ShopPayInstallmentsFinancingPlan" ]
    sel

(** [on_shop_pay_installments_financing_plan_term sel] is [sel] on the objects of type [ShopPayInstallmentsFinancingPlanTerm], and [None] on the others. *)
let on_shop_pay_installments_financing_plan_term
    (sel : ('a, Types.shop_pay_installments_financing_plan_term) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ShopPayInstallmentsFinancingPlanTerm"
    [ "ShopPayInstallmentsFinancingPlanTerm" ]
    sel

(** [on_shop_pay_installments_product_variant_pricing sel] is [sel] on the objects of type [ShopPayInstallmentsProductVariantPricing], and [None] on the others. *)
let on_shop_pay_installments_product_variant_pricing
    (sel :
      ('a, Types.shop_pay_installments_product_variant_pricing) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ShopPayInstallmentsProductVariantPricing"
    [ "ShopPayInstallmentsProductVariantPricing" ]
    sel

(** [on_shop_policy sel] is [sel] on the objects of type [ShopPolicy], and [None] on the others. *)
let on_shop_policy (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ShopPolicy" [ "ShopPolicy" ] sel

(** [on_taxonomy_category sel] is [sel] on the objects of type [TaxonomyCategory], and [None] on the others. *)
let on_taxonomy_category (sel : ('a, Types.taxonomy_category) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TaxonomyCategory" [ "TaxonomyCategory" ] sel

(** [on_url_redirect sel] is [sel] on the objects of type [UrlRedirect], and [None] on the others. *)
let on_url_redirect (sel : ('a, Types.url_redirect) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UrlRedirect" [ "UrlRedirect" ] sel

(** [on_video sel] is [sel] on the objects of type [Video], and [None] on the others. *)
let on_video (sel : ('a, Types.video) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Video" [ "Video" ] sel

(** [on_base_cart_line sel] is [sel] on the objects that implement [BaseCartLine], and [None] on the others. *)
let on_base_cart_line (sel : ('a, Types.base_cart_line) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "BaseCartLine" [ "CartLine"; "ComponentizableCartLine" ] sel

(** [on_has_metafields sel] is [sel] on the objects that implement [HasMetafields], and [None] on the others. *)
let on_has_metafields (sel : ('a, Types.has_metafields) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HasMetafields"
    [
      "Article";
      "Blog";
      "Cart";
      "Collection";
      "Company";
      "CompanyLocation";
      "Location";
      "Market";
      "Order";
      "Page";
      "Product";
      "ProductVariant";
      "Shop";
    ]
    sel

(** [on_media sel] is [sel] on the objects that implement [Media], and [None] on the others. *)
let on_media (sel : ('a, Types.media) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Media" [ "ExternalVideo"; "MediaImage"; "Model3d"; "Video" ] sel

(** [on_online_store_publishable sel] is [sel] on the objects that implement [OnlineStorePublishable], and [None] on the others. *)
let on_online_store_publishable
    (sel : ('a, Types.online_store_publishable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OnlineStorePublishable"
    [ "Article"; "Blog"; "Collection"; "Metaobject"; "Page"; "Product" ]
    sel

(** [on_trackable sel] is [sel] on the objects that implement [Trackable], and [None] on the others. *)
let on_trackable (sel : ('a, Types.trackable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Trackable" [ "Article"; "Collection"; "Page"; "Product" ] sel
