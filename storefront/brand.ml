(** The object type [Brand].

The store's {{:https://help.shopify.com/manual/promoting-marketing/managing-brand-assets} branding configuration}, such as logos, colors, and slogan. Access this through the {{:https://shopify.dev/docs/api/storefront/current/objects/Shop#field-Shop.fields.brand} [Shop]} object to display consistent brand assets across your storefront. *)

open Graphql_select

type t = Types.brand

(** The colors of the store's brand. *)
let colors (sel : ('a, Types.brand_colors) Selection.t) : ('a, t) Selection.t =
  Field.obj "colors" "BrandColors" Field.(non_null named) sel

(** The store's cover image. *)
let cover_image (sel : ('a, Types.media_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "coverImage" "MediaImage" Field.named sel

(** The store's default logo. *)
let logo (sel : ('a, Types.media_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "logo" "MediaImage" Field.named sel

(** The store's short description. *)
let short_description : (string option, t) Selection.t =
  Field.scalar "shortDescription" "String" Field.named Jsont.string

(** The store's slogan. *)
let slogan : (string option, t) Selection.t =
  Field.scalar "slogan" "String" Field.named Jsont.string

(** The store's preferred logo for square UI elements. *)
let square_logo (sel : ('a, Types.media_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "squareLogo" "MediaImage" Field.named sel
