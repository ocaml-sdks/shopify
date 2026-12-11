(** The union [MenuItemResource].

The list of possible resources a [MenuItem] can reference. *)

open Graphql_select

type t = Types.menu_item_resource

(** [on_article sel] is [sel] on the objects of type [Article], and [None] on the others. *)
let on_article (sel : ('a, Types.article) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Article" [ "Article" ] sel

(** [on_blog sel] is [sel] on the objects of type [Blog], and [None] on the others. *)
let on_blog (sel : ('a, Types.blog) Selection.t) : ('a option, t) Selection.t =
  Field.on "Blog" [ "Blog" ] sel

(** [on_collection sel] is [sel] on the objects of type [Collection], and [None] on the others. *)
let on_collection (sel : ('a, Types.collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Collection" [ "Collection" ] sel

(** [on_metaobject sel] is [sel] on the objects of type [Metaobject], and [None] on the others. *)
let on_metaobject (sel : ('a, Types.metaobject) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Metaobject" [ "Metaobject" ] sel

(** [on_page sel] is [sel] on the objects of type [Page], and [None] on the others. *)
let on_page (sel : ('a, Types.page) Selection.t) : ('a option, t) Selection.t =
  Field.on "Page" [ "Page" ] sel

(** [on_product sel] is [sel] on the objects of type [Product], and [None] on the others. *)
let on_product (sel : ('a, Types.product) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Product" [ "Product" ] sel

(** [on_shop_policy sel] is [sel] on the objects of type [ShopPolicy], and [None] on the others. *)
let on_shop_policy (sel : ('a, Types.shop_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ShopPolicy" [ "ShopPolicy" ] sel

(** [on_has_metafields sel] is [sel] on the objects that implement [HasMetafields], and [None] on the others. *)
let on_has_metafields (sel : ('a, Types.has_metafields) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HasMetafields"
    [ "Article"; "Blog"; "Collection"; "Page"; "Product" ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "Article";
      "Blog";
      "Collection";
      "Metaobject";
      "Page";
      "Product";
      "ShopPolicy";
    ]
    sel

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

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(article : ('a, Types.article) Selection.t option)
    ?(blog : ('a, Types.blog) Selection.t option)
    ?(collection : ('a, Types.collection) Selection.t option)
    ?(metaobject : ('a, Types.metaobject) Selection.t option)
    ?(page : ('a, Types.page) Selection.t option)
    ?(product : ('a, Types.product) Selection.t option)
    ?(shop_policy : ('a, Types.shop_policy) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Article" [ "Article" ]) article;
      Option.map (Field.case "Blog" [ "Blog" ]) blog;
      Option.map (Field.case "Collection" [ "Collection" ]) collection;
      Option.map (Field.case "Metaobject" [ "Metaobject" ]) metaobject;
      Option.map (Field.case "Page" [ "Page" ]) page;
      Option.map (Field.case "Product" [ "Product" ]) product;
      Option.map (Field.case "ShopPolicy" [ "ShopPolicy" ]) shop_policy;
    ]
