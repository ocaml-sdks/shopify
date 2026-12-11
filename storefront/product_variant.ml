(** The object type [ProductVariant].

A specific version of a {{:https://shopify.dev/docs/api/storefront/current/objects/Product} product} available for sale, differentiated by options like size or color. For example, a small blue t-shirt and a large blue t-shirt are separate variants of the same product. For more information, see the docs on {{:https://shopify.dev/docs/apps/build/product-merchandising/products-and-collections} Shopify's product model}.

For products with quantity rules, variants enforce minimum, maximum, and increment constraints on purchases.

Variants also support subscriptions and pre-orders through {{:https://shopify.dev/docs/api/storefront/current/objects/SellingPlanAllocation} selling plan allocations} objects, bundle configurations through {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariantComponent} product variant components} objects, and {{:https://shopify.dev/docs/api/storefront/current/objects/ShopPayInstallmentsPricing} shop pay installments pricing} for flexible payment options. *)

open Graphql_select

type t = Types.product_variant

(** Indicates if the product variant is available for sale. The value doesn't separate delivery methods: with an [@inContext] country, it can be [true] when only local pickup can fulfill the variant. *)
let available_for_sale : (bool, t) Selection.t =
  Field.scalar "availableForSale" "Boolean" Field.(non_null named) Jsont.bool

(** The barcode (for example, ISBN, UPC, or GTIN) associated with the variant. *)
let barcode : (string option, t) Selection.t =
  Field.scalar "barcode" "String" Field.named Jsont.string

(** The compare at price of the variant. This can be used to mark a variant as on sale, when [compareAtPrice] is higher than [price]. *)
let compare_at_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "compareAtPrice" "MoneyV2" Field.named sel

include (
  struct
    let compare_at_price_v2 (sel : ('a, Types.money_v2) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "compareAtPriceV2" "MoneyV2" Field.named sel
  end :
    sig
      val compare_at_price_v2 :
        ('a, Types.money_v2) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated "Use `compareAtPrice` instead."]
      (** The compare at price of the variant. This can be used to mark a variant as on sale, when [compareAtPriceV2] is higher than [priceV2]. *)
    end)

(** List of bundles components included in the variant considering only fixed bundles.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}} *)
let components ?first ?after ?last ?before
    (sel : ('a, Types.product_variant_component_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "components" "ProductVariantComponentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
      ]
    sel

(** Whether a product is out of stock but still available for purchase (used for backorders). *)
let currently_not_in_stock : (bool, t) Selection.t =
  Field.scalar "currentlyNotInStock" "Boolean" Field.(non_null named) Jsont.bool

(** List of bundles that include this variant considering only fixed bundles.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}} *)
let grouped_by ?first ?after ?last ?before
    (sel : ('a, Types.product_variant_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "groupedBy" "ProductVariantConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
      ]
    sel

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Image associated with the product variant. This field falls back to the product image if no image is available. *)
let image (sel : ('a, Types.image) Selection.t) : ('a option, t) Selection.t =
  Field.obj "image" "Image" Field.named sel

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

(** The product variant’s price. *)
let price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "price" "MoneyV2" Field.(non_null named) sel

include (
  struct
    let price_v2 (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t
        =
      Field.obj "priceV2" "MoneyV2" Field.(non_null named) sel
  end :
    sig
      val price_v2 : ('a, Types.money_v2) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `price` instead."]
      (** The product variant’s price. *)
    end)

(** The product object that the product variant belongs to. *)
let product (sel : ('a, Types.product) Selection.t) : ('a, t) Selection.t =
  Field.obj "product" "Product" Field.(non_null named) sel

(** The sellable quantity of the variant for online sales channels. The quantity doesn't separate delivery methods: with an [@inContext] country, it can count one location's stock instead of the total across locations. *)
let quantity_available : (int option, t) Selection.t =
  Field.scalar "quantityAvailable" "Int" Field.named Scalar.small_int

(** A list of quantity breaks for the product variant.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}} *)
let quantity_price_breaks ?first ?after ?last ?before
    (sel : ('a, Types.quantity_price_break_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "quantityPriceBreaks" "QuantityPriceBreakConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
      ]
    sel

(** The quantity rule for the product variant in a given context. *)
let quantity_rule (sel : ('a, Types.quantity_rule) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "quantityRule" "QuantityRule" Field.(non_null named) sel

(** Whether a product variant requires components. The default value is [false]. If [true], then the product variant can only be purchased as a parent bundle with components. *)
let requires_components : (bool, t) Selection.t =
  Field.scalar "requiresComponents" "Boolean" Field.(non_null named) Jsont.bool

(** Whether a customer needs to provide a shipping address when placing an order for the product variant. *)
let requires_shipping : (bool, t) Selection.t =
  Field.scalar "requiresShipping" "Boolean" Field.(non_null named) Jsont.bool

(** List of product options applied to the variant. *)
let selected_options (sel : ('a, Types.selected_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "selectedOptions" "SelectedOption"
    Field.(non_null (list (non_null named)))
    sel

(** Represents an association between a variant and a selling plan. Selling plan allocations describe which selling plans are available for each variant, and what their impact is on pricing.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let selling_plan_allocations ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.selling_plan_allocation_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sellingPlanAllocations" "SellingPlanAllocationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The Shop Pay Installments pricing information for the product variant. *)
let shop_pay_installments_pricing
    (sel :
      ('a, Types.shop_pay_installments_product_variant_pricing) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "shopPayInstallmentsPricing"
    "ShopPayInstallmentsProductVariantPricing" Field.named sel

(** The SKU (stock keeping unit) associated with the variant. *)
let sku : (string option, t) Selection.t =
  Field.scalar "sku" "String" Field.named Jsont.string

(** The in-store pickup availability of this variant by location.

{ul
 {- [near]: Used to sort results based on proximity to the provided location.}
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let store_availability ?near ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.store_availability_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "storeAvailability" "StoreAvailabilityConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "near" "GeoCoordinateInput" Input.jsont
          (near : Types.geo_coordinate_input option);
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** Whether tax is charged when the product variant is sold. *)
let taxable : (bool, t) Selection.t =
  Field.scalar "taxable" "Boolean" Field.(non_null named) Jsont.bool

(** The product variant’s title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The unit price value for the variant based on the variant's measurement. *)
let unit_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "unitPrice" "MoneyV2" Field.named sel

(** The unit price measurement for the variant. *)
let unit_price_measurement
    (sel : ('a, Types.unit_price_measurement) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "unitPriceMeasurement" "UnitPriceMeasurement" Field.named sel

(** The weight of the product variant in the unit system specified with [weight_unit]. *)
let weight : (float option, t) Selection.t =
  Field.scalar "weight" "Float" Field.named Jsont.number

(** Unit of measurement for weight. *)
let weight_unit : (Types.weight_unit, t) Selection.t =
  Field.scalar "weightUnit" "WeightUnit"
    Field.(non_null named)
    Weight_unit.jsont

(** [components] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}} *)
let components_paged ?first ?after
    (sel : ('a, Types.product_variant_component) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProductVariant"
    (fun after -> components ?first ?after (Connection.page sel))
    after

(** [grouped_by] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}} *)
let grouped_by_paged ?first ?after
    (sel : ('a, Types.product_variant) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"ProductVariant"
    (fun after -> grouped_by ?first ?after (Connection.page sel))
    after

(** [quantity_price_breaks] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}} *)
let quantity_price_breaks_paged ?first ?after
    (sel : ('a, Types.quantity_price_break) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProductVariant"
    (fun after -> quantity_price_breaks ?first ?after (Connection.page sel))
    after

(** [selling_plan_allocations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let selling_plan_allocations_paged ?first ?after ?reverse
    (sel : ('a, Types.selling_plan_allocation) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProductVariant"
    (fun after ->
      selling_plan_allocations ?first ?after ?reverse (Connection.page sel))
    after

(** [store_availability] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [near]: Used to sort results based on proximity to the provided location.}
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let store_availability_paged ?near ?first ?after ?reverse
    (sel : ('a, Types.store_availability) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProductVariant"
    (fun after ->
      store_availability ?near ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [ProductVariant] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProductVariant" sel ids
