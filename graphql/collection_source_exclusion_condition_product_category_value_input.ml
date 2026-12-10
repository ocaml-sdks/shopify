(** The input object [CollectionSourceExclusionConditionProductCategoryValueInput].

The input fields for a product category value in an exclusion condition. *)

open Graphql_select

type t =
  Types.collection_source_exclusion_condition_product_category_value_input

(** [make ()] is the input object with the fields given.

{ul
 {- [category_id]: The ID of the product category.}
 {- [include_descendants]: Whether to include descendants of the product category.}} *)
let make ~category_id ?include_descendants () : t =
  Input.make
    [
      Input.field "categoryId" Id.jsont category_id;
      Input.opt "includeDescendants" Jsont.bool include_descendants;
    ]

(** [clear_include_descendants t] is [t] with [includeDescendants] set to [null]. *)
let clear_include_descendants (t : t) : t = Input.clear "includeDescendants" t
