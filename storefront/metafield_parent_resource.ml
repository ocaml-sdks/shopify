(** The union [MetafieldParentResource].

The Shopify resource that owns a metafield. Returned by the [Metafield] object's {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield#field-Metafield.fields.parentResource} [parentResource]} field, enabling traversal from a metafield back to the resource it's attached to. *)

open Graphql_select

type t = Types.metafield_parent_resource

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
      "Customer";
      "Location";
      "Market";
      "Order";
      "Page";
      "Product";
      "ProductVariant";
      "SellingPlan";
      "Shop";
    ]
    sel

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

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(article : ('a, Types.article) Selection.t option)
    ?(blog : ('a, Types.blog) Selection.t option)
    ?(cart : ('a, Types.cart) Selection.t option)
    ?(collection : ('a, Types.collection) Selection.t option)
    ?(company : ('a, Types.company) Selection.t option)
    ?(company_location : ('a, Types.company_location) Selection.t option)
    ?(customer : ('a, Types.customer) Selection.t option)
    ?(location : ('a, Types.location) Selection.t option)
    ?(market : ('a, Types.market) Selection.t option)
    ?(order : ('a, Types.order) Selection.t option)
    ?(page : ('a, Types.page) Selection.t option)
    ?(product : ('a, Types.product) Selection.t option)
    ?(product_variant : ('a, Types.product_variant) Selection.t option)
    ?(selling_plan : ('a, Types.selling_plan) Selection.t option)
    ?(shop : ('a, Types.shop) Selection.t option) ~(other : string -> 'a) () :
    ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Article" [ "Article" ]) article;
      Option.map (Field.case "Blog" [ "Blog" ]) blog;
      Option.map (Field.case "Cart" [ "Cart" ]) cart;
      Option.map (Field.case "Collection" [ "Collection" ]) collection;
      Option.map (Field.case "Company" [ "Company" ]) company;
      Option.map
        (Field.case "CompanyLocation" [ "CompanyLocation" ])
        company_location;
      Option.map (Field.case "Customer" [ "Customer" ]) customer;
      Option.map (Field.case "Location" [ "Location" ]) location;
      Option.map (Field.case "Market" [ "Market" ]) market;
      Option.map (Field.case "Order" [ "Order" ]) order;
      Option.map (Field.case "Page" [ "Page" ]) page;
      Option.map (Field.case "Product" [ "Product" ]) product;
      Option.map
        (Field.case "ProductVariant" [ "ProductVariant" ])
        product_variant;
      Option.map (Field.case "SellingPlan" [ "SellingPlan" ]) selling_plan;
      Option.map (Field.case "Shop" [ "Shop" ]) shop;
    ]
