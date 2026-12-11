(** The enum [MenuItemType].

A menu item type.

{ul
 {- [`FRONTPAGE]: A frontpage link.}
 {- [`COLLECTION]: A collection link.}
 {- [`COLLECTIONS]: A collection link.}
 {- [`PRODUCT]: A product link.}
 {- [`CATALOG]: A catalog link.}
 {- [`PAGE]: A page link.}
 {- [`BLOG]: A blog link.}
 {- [`ARTICLE]: An article link.}
 {- [`SEARCH]: A search link.}
 {- [`SHOP_POLICY]: A shop policy link.}
 {- [`HTTP]: An http link.}
 {- [`METAOBJECT]: A metaobject page link.}
 {- [`CUSTOMER_ACCOUNT_PAGE]: A customer account page link.}} *)

type t = Types.menu_item_type

let to_string : t -> string = function
  | `FRONTPAGE -> "FRONTPAGE"
  | `COLLECTION -> "COLLECTION"
  | `COLLECTIONS -> "COLLECTIONS"
  | `PRODUCT -> "PRODUCT"
  | `CATALOG -> "CATALOG"
  | `PAGE -> "PAGE"
  | `BLOG -> "BLOG"
  | `ARTICLE -> "ARTICLE"
  | `SEARCH -> "SEARCH"
  | `SHOP_POLICY -> "SHOP_POLICY"
  | `HTTP -> "HTTP"
  | `METAOBJECT -> "METAOBJECT"
  | `CUSTOMER_ACCOUNT_PAGE -> "CUSTOMER_ACCOUNT_PAGE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "FRONTPAGE" -> `FRONTPAGE
  | "COLLECTION" -> `COLLECTION
  | "COLLECTIONS" -> `COLLECTIONS
  | "PRODUCT" -> `PRODUCT
  | "CATALOG" -> `CATALOG
  | "PAGE" -> `PAGE
  | "BLOG" -> `BLOG
  | "ARTICLE" -> `ARTICLE
  | "SEARCH" -> `SEARCH
  | "SHOP_POLICY" -> `SHOP_POLICY
  | "HTTP" -> `HTTP
  | "METAOBJECT" -> `METAOBJECT
  | "CUSTOMER_ACCOUNT_PAGE" -> `CUSTOMER_ACCOUNT_PAGE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MenuItemType" ~dec:of_string ~enc:to_string Jsont.string))
