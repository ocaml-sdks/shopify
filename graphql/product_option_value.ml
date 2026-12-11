(** The object type [ProductOptionValue].

A specific value for a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOption} [ProductOption]}, such as "Red" or "Blue" for a "Color" option. Each value can be assigned to {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} [ProductVariant]} objects to create different versions of a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} [Product]}.

The value tracks whether any variants currently use it through the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOptionValue#field-hasVariants} [hasVariants]} field. Values can include visual representations through swatches that display colors or images. When linked to a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Metafield} [Metafield]}, the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOptionValue#field-linkedMetafieldValue} [linkedMetafieldValue]} provides additional structured data for the option value. *)

open Graphql_select

type t = Types.product_option_value

(** Whether the product option value has any linked variants. *)
let has_variants : (bool, t) Selection.t =
  Field.scalar "hasVariants" "Boolean" Field.(non_null named) Jsont.bool

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the product option value. Case-sensitive. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [ProductOptionValue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProductOptionValue" sel ids
