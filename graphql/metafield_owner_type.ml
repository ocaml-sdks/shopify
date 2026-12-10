(** The enum [MetafieldOwnerType].

Possible types of a metafield's owner resource.

{ul
 {- [`API_PERMISSION]: The Api Permission metafield owner type.}
 {- [`COMPANY]: The Company metafield owner type.}
 {- [`COMPANY_LOCATION]: The Company Location metafield owner type.}
 {- [`PAYMENT_CUSTOMIZATION]: The Payment Customization metafield owner type.}
 {- [`VALIDATION]: The Validation metafield owner type.}
 {- [`CUSTOMER]: The Customer metafield owner type.}
 {- [`DELIVERY_CUSTOMIZATION]: The Delivery Customization metafield owner type.}
 {- [`DRAFTORDER]: The draft order metafield owner type.}
 {- [`GIFT_CARD_TRANSACTION]: The GiftCardTransaction metafield owner type.}
 {- [`TRANSFER]: The Transfer metafield owner type.}
 {- [`MARKET]: The Market metafield owner type.}
 {- [`CARTTRANSFORM]: The Cart Transform metafield owner type.}
 {- [`COLLECTION]: The Collection metafield owner type.}
 {- [`MEDIA_IMAGE]: The Media Image metafield owner type.}
 {- [`PRODUCT]: The Product metafield owner type.}
 {- [`PRODUCTVARIANT]: The Product Variant metafield owner type.}
 {- [`SELLING_PLAN]: The Selling Plan metafield owner type.}
 {- [`ARTICLE]: The Article metafield owner type.}
 {- [`BLOG]: The Blog metafield owner type.}
 {- [`PAGE]: The Page metafield owner type.}
 {- [`FULFILLMENT_CONSTRAINT_RULE]: The Fulfillment Constraint Rule metafield owner type.}
 {- [`ORDER_ROUTING_LOCATION_RULE]: The Order Routing Location Rule metafield owner type.}
 {- [`DISCOUNT]: The Discount metafield owner type.}
 {- [`ORDER]: The Order metafield owner type.}
 {- [`LOCATION]: The Location metafield owner type.}
 {- [`SHOP]: The Shop metafield owner type.}} *)

type t = Types.metafield_owner_type

let to_string : t -> string = function
  | `API_PERMISSION -> "API_PERMISSION"
  | `COMPANY -> "COMPANY"
  | `COMPANY_LOCATION -> "COMPANY_LOCATION"
  | `PAYMENT_CUSTOMIZATION -> "PAYMENT_CUSTOMIZATION"
  | `VALIDATION -> "VALIDATION"
  | `CUSTOMER -> "CUSTOMER"
  | `DELIVERY_CUSTOMIZATION -> "DELIVERY_CUSTOMIZATION"
  | `DRAFTORDER -> "DRAFTORDER"
  | `GIFT_CARD_TRANSACTION -> "GIFT_CARD_TRANSACTION"
  | `TRANSFER -> "TRANSFER"
  | `MARKET -> "MARKET"
  | `CARTTRANSFORM -> "CARTTRANSFORM"
  | `COLLECTION -> "COLLECTION"
  | `MEDIA_IMAGE -> "MEDIA_IMAGE"
  | `PRODUCT -> "PRODUCT"
  | `PRODUCTVARIANT -> "PRODUCTVARIANT"
  | `SELLING_PLAN -> "SELLING_PLAN"
  | `ARTICLE -> "ARTICLE"
  | `BLOG -> "BLOG"
  | `PAGE -> "PAGE"
  | `FULFILLMENT_CONSTRAINT_RULE -> "FULFILLMENT_CONSTRAINT_RULE"
  | `ORDER_ROUTING_LOCATION_RULE -> "ORDER_ROUTING_LOCATION_RULE"
  | `DISCOUNT -> "DISCOUNT"
  | `ORDER -> "ORDER"
  | `LOCATION -> "LOCATION"
  | `SHOP -> "SHOP"
  | `Unknown s -> s

let of_string : string -> t = function
  | "API_PERMISSION" -> `API_PERMISSION
  | "COMPANY" -> `COMPANY
  | "COMPANY_LOCATION" -> `COMPANY_LOCATION
  | "PAYMENT_CUSTOMIZATION" -> `PAYMENT_CUSTOMIZATION
  | "VALIDATION" -> `VALIDATION
  | "CUSTOMER" -> `CUSTOMER
  | "DELIVERY_CUSTOMIZATION" -> `DELIVERY_CUSTOMIZATION
  | "DRAFTORDER" -> `DRAFTORDER
  | "GIFT_CARD_TRANSACTION" -> `GIFT_CARD_TRANSACTION
  | "TRANSFER" -> `TRANSFER
  | "MARKET" -> `MARKET
  | "CARTTRANSFORM" -> `CARTTRANSFORM
  | "COLLECTION" -> `COLLECTION
  | "MEDIA_IMAGE" -> `MEDIA_IMAGE
  | "PRODUCT" -> `PRODUCT
  | "PRODUCTVARIANT" -> `PRODUCTVARIANT
  | "SELLING_PLAN" -> `SELLING_PLAN
  | "ARTICLE" -> `ARTICLE
  | "BLOG" -> `BLOG
  | "PAGE" -> `PAGE
  | "FULFILLMENT_CONSTRAINT_RULE" -> `FULFILLMENT_CONSTRAINT_RULE
  | "ORDER_ROUTING_LOCATION_RULE" -> `ORDER_ROUTING_LOCATION_RULE
  | "DISCOUNT" -> `DISCOUNT
  | "ORDER" -> `ORDER
  | "LOCATION" -> `LOCATION
  | "SHOP" -> `SHOP
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MetafieldOwnerType" ~dec:of_string ~enc:to_string
         Jsont.string))
