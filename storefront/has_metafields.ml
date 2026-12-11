(** The interface [HasMetafields].

Implemented by resources that support custom metadata through {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [Metafield]} objects. Types like {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]}, {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} [Collection]}, and {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} implement this interface to provide consistent access to metafields.

You can retrieve a {{:https://shopify.dev/docs/api/storefront/current/interfaces/HasMetafields#fields-metafield} single metafield} by namespace and key, or fetch {{:https://shopify.dev/docs/api/storefront/current/interfaces/HasMetafields#fields-metafields} multiple metafields} in a single request. If you omit the namespace, then the {{:https://shopify.dev/docs/apps/build/metafields#app-owned-metafields} app-reserved namespace} is used by default. *)

open Graphql_select

type t = Types.has_metafields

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

(** [on_collection sel] is [sel] on the objects of type [Collection], and [None] on the others. *)
let on_collection (sel : ('a, Types.collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Collection" [ "Collection" ] sel

(** [on_company sel] is [sel] on the objects of type [Company], and [None] on the others. *)
let on_company (sel : ('a, Types.company) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Company" [ "Company" ] sel

(** [on_company_location sel] is [sel] on the objects of type [CompanyLocation], and [None] on the others. *)
let on_company_location (sel : ('a, Types.company_location) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CompanyLocation" [ "CompanyLocation" ] sel

(** [on_customer sel] is [sel] on the objects of type [Customer], and [None] on the others. *)
let on_customer (sel : ('a, Types.customer) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Customer" [ "Customer" ] sel

(** [on_location sel] is [sel] on the objects of type [Location], and [None] on the others. *)
let on_location (sel : ('a, Types.location) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Location" [ "Location" ] sel

(** [on_market sel] is [sel] on the objects of type [Market], and [None] on the others. *)
let on_market (sel : ('a, Types.market) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Market" [ "Market" ] sel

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

(** [on_product_variant sel] is [sel] on the objects of type [ProductVariant], and [None] on the others. *)
let on_product_variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProductVariant" [ "ProductVariant" ] sel

(** [on_selling_plan sel] is [sel] on the objects of type [SellingPlan], and [None] on the others. *)
let on_selling_plan (sel : ('a, Types.selling_plan) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SellingPlan" [ "SellingPlan" ] sel

(** [on_shop sel] is [sel] on the objects of type [Shop], and [None] on the others. *)
let on_shop (sel : ('a, Types.shop) Selection.t) : ('a option, t) Selection.t =
  Field.on "Shop" [ "Shop" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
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

(** [on_online_store_publishable sel] is [sel] on the objects that implement [OnlineStorePublishable], and [None] on the others. *)
let on_online_store_publishable
    (sel : ('a, Types.online_store_publishable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OnlineStorePublishable"
    [ "Article"; "Blog"; "Collection"; "Page"; "Product" ]
    sel

(** [on_trackable sel] is [sel] on the objects that implement [Trackable], and [None] on the others. *)
let on_trackable (sel : ('a, Types.trackable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Trackable" [ "Article"; "Collection"; "Page"; "Product" ] sel
