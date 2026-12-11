(** The enum [SitemapType].

The types of resources potentially present in a sitemap.

{ul
 {- [`PRODUCT]: Products present in the sitemap.}
 {- [`COLLECTION]: Collections present in the sitemap.}
 {- [`PAGE]: Pages present in the sitemap.}
 {- [`METAOBJECT]: Metaobjects present in the sitemap. Only metaobject types with the {{:https://shopify.dev/docs/apps/build/custom-data/metaobjects/use-metaobject-capabilities#render-metaobjects-as-web-pages} [renderable] capability} are included in sitemap.}
 {- [`BLOG]: Blogs present in the sitemap.}
 {- [`ARTICLE]: Articles present in the sitemap.}} *)

type t = Types.sitemap_type

let to_string : t -> string = function
  | `PRODUCT -> "PRODUCT"
  | `COLLECTION -> "COLLECTION"
  | `PAGE -> "PAGE"
  | `METAOBJECT -> "METAOBJECT"
  | `BLOG -> "BLOG"
  | `ARTICLE -> "ARTICLE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PRODUCT" -> `PRODUCT
  | "COLLECTION" -> `COLLECTION
  | "PAGE" -> `PAGE
  | "METAOBJECT" -> `METAOBJECT
  | "BLOG" -> `BLOG
  | "ARTICLE" -> `ARTICLE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SitemapType" ~dec:of_string ~enc:to_string Jsont.string))
