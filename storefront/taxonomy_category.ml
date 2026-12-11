(** The object type [TaxonomyCategory].

A category from Shopify's {{:https://shopify.github.io/product-taxonomy/releases/unstable/?categoryId=sg-4-17-2-17} Standard Product Taxonomy} assigned to a {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]}. Categories provide hierarchical classification through the [ancestors] field.

The {{:https://shopify.dev/docs/api/storefront/current/objects/TaxonomyCategory#field-TaxonomyCategory.fields.ancestors} [ancestors]} field returns the parent chain from the immediate parent up to the root. Each ancestor category also includes its own [ancestors].

The {{:https://shopify.dev/docs/api/storefront/latest/objects/TaxonomyCategory#field-TaxonomyCategory.fields.name} [name]} field returns the localized category name based on the storefront's request language with shop locale fallbacks. If a translation isn't available for the resolved locale, the English taxonomy name is returned. *)

open Graphql_select

type t = Types.taxonomy_category

(** All parent nodes of the current taxonomy category. *)
let ancestors (sel : ('a, Types.taxonomy_category) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "ancestors" "TaxonomyCategory"
    Field.(non_null (list (non_null named)))
    sel

(** A static identifier for the taxonomy category. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The localized name of the taxonomy category. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [TaxonomyCategory] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"TaxonomyCategory" sel ids
