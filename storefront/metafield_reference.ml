(** The union [MetafieldReference].

The resource that a metafield points to when its type is a resource reference. Metafields can store references to other Shopify resources, and this union provides access to the actual referenced object.

Returned by the [Metafield] object's {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield#field-Metafield.fields.reference} [reference]} field for single references or the {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield#field-Metafield.fields.references} [references]} field for lists. *)

open Graphql_select

type t = Types.metafield_reference

(** [on_article sel] is [sel] on the objects of type [Article], and [None] on the others. *)
let on_article (sel : ('a, Types.article) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Article" [ "Article" ] sel

(** [on_collection sel] is [sel] on the objects of type [Collection], and [None] on the others. *)
let on_collection (sel : ('a, Types.collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Collection" [ "Collection" ] sel

(** [on_generic_file sel] is [sel] on the objects of type [GenericFile], and [None] on the others. *)
let on_generic_file (sel : ('a, Types.generic_file) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GenericFile" [ "GenericFile" ] sel

(** [on_media_image sel] is [sel] on the objects of type [MediaImage], and [None] on the others. *)
let on_media_image (sel : ('a, Types.media_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MediaImage" [ "MediaImage" ] sel

(** [on_metaobject sel] is [sel] on the objects of type [Metaobject], and [None] on the others. *)
let on_metaobject (sel : ('a, Types.metaobject) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Metaobject" [ "Metaobject" ] sel

(** [on_model3d sel] is [sel] on the objects of type [Model3d], and [None] on the others. *)
let on_model3d (sel : ('a, Types.model3d) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Model3d" [ "Model3d" ] sel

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

(** [on_video sel] is [sel] on the objects of type [Video], and [None] on the others. *)
let on_video (sel : ('a, Types.video) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Video" [ "Video" ] sel

(** [on_has_metafields sel] is [sel] on the objects that implement [HasMetafields], and [None] on the others. *)
let on_has_metafields (sel : ('a, Types.has_metafields) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HasMetafields"
    [ "Article"; "Collection"; "Page"; "Product"; "ProductVariant" ]
    sel

(** [on_media sel] is [sel] on the objects that implement [Media], and [None] on the others. *)
let on_media (sel : ('a, Types.media) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Media" [ "MediaImage"; "Model3d"; "Video" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "Article";
      "Collection";
      "GenericFile";
      "MediaImage";
      "Metaobject";
      "Model3d";
      "Page";
      "Product";
      "ProductVariant";
      "Video";
    ]
    sel

(** [on_online_store_publishable sel] is [sel] on the objects that implement [OnlineStorePublishable], and [None] on the others. *)
let on_online_store_publishable
    (sel : ('a, Types.online_store_publishable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OnlineStorePublishable"
    [ "Article"; "Collection"; "Metaobject"; "Page"; "Product" ]
    sel

(** [on_trackable sel] is [sel] on the objects that implement [Trackable], and [None] on the others. *)
let on_trackable (sel : ('a, Types.trackable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Trackable" [ "Article"; "Collection"; "Page"; "Product" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(article : ('a, Types.article) Selection.t option)
    ?(collection : ('a, Types.collection) Selection.t option)
    ?(generic_file : ('a, Types.generic_file) Selection.t option)
    ?(media_image : ('a, Types.media_image) Selection.t option)
    ?(metaobject : ('a, Types.metaobject) Selection.t option)
    ?(model3d : ('a, Types.model3d) Selection.t option)
    ?(page : ('a, Types.page) Selection.t option)
    ?(product : ('a, Types.product) Selection.t option)
    ?(product_variant : ('a, Types.product_variant) Selection.t option)
    ?(video : ('a, Types.video) Selection.t option) ~(other : string -> 'a) () :
    ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Article" [ "Article" ]) article;
      Option.map (Field.case "Collection" [ "Collection" ]) collection;
      Option.map (Field.case "GenericFile" [ "GenericFile" ]) generic_file;
      Option.map (Field.case "MediaImage" [ "MediaImage" ]) media_image;
      Option.map (Field.case "Metaobject" [ "Metaobject" ]) metaobject;
      Option.map (Field.case "Model3d" [ "Model3d" ]) model3d;
      Option.map (Field.case "Page" [ "Page" ]) page;
      Option.map (Field.case "Product" [ "Product" ]) product;
      Option.map
        (Field.case "ProductVariant" [ "ProductVariant" ])
        product_variant;
      Option.map (Field.case "Video" [ "Video" ]) video;
    ]
