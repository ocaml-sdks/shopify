(** The object type [ProductOption].

A customizable product attribute that customers select when purchasing, such as "Size", "Color", or "Material". Each option has a name and a set of {{:https://shopify.dev/docs/api/storefront/current/objects/ProductOptionValue} [ProductOptionValue]} objects representing the available choices.

Different combinations of option values create distinct {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} [ProductVariant]} objects. Option values can include visual swatches that display colors or images to help customers make selections. Option names have a 255-character limit.

Learn more about {{:https://shopify.dev/docs/apps/build/product-merchandising/products-and-collections} Shopify's product model}. *)

open Graphql_select

type t = Types.product_option

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The product option’s name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The corresponding option value to the product option. *)
let option_values (sel : ('a, Types.product_option_value) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "optionValues" "ProductOptionValue"
    Field.(non_null (list (non_null named)))
    sel

include (
  struct
    let values : (string list, t) Selection.t =
      Field.scalar "values" "String"
        Field.(non_null (list (non_null named)))
        Jsont.string
  end :
    sig
      val values : (string list, t) Selection.t
      [@@ocaml.deprecated "Use `optionValues` instead."]
      (** The corresponding value to the product option name. *)
    end)

(** [lookup sel ids] is [sel] on the objects of type [ProductOption] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProductOption" sel ids
