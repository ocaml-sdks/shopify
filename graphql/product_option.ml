(** The object type [ProductOption].

A product attribute that customers can choose from, such as "Size", "Color", or "Material". {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Product} [Product]} objects use options to define the different variations available for purchase. Each option has a name and a set of possible values that combine to create {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariant} [ProductVariant]} objects.

The option includes its display position, associated values, and optional {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/LinkedMetafield} [LinkedMetafield]} for structured data. Options support translations for international selling and track which {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductOptionValue} [ProductOptionValue]} objects that variants actively use versus unused values that exist without associated variants. *)

open Graphql_select

type t = Types.product_option

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The product option’s name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Similar to values, option_values returns all the corresponding option value objects to the product option, including values not assigned to any variants. *)
let option_values (sel : ('a, Types.product_option_value) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "optionValues" "ProductOptionValue"
    Field.(non_null (list (non_null named)))
    sel

(** The product option's position. *)
let position : (int, t) Selection.t =
  Field.scalar "position" "Int" Field.(non_null named) Scalar.small_int

(** The corresponding value to the product option name. *)
let values : (string list, t) Selection.t =
  Field.scalar "values" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [ProductOption] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProductOption" sel ids
