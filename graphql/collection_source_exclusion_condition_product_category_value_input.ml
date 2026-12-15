(** The input object [CollectionSourceExclusionConditionProductCategoryValueInput].

The input fields for a product category value in an exclusion condition. *)

open Graphql_select

type t =
  Types.collection_source_exclusion_condition_product_category_value_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~category_id () |> clear_include_descendants]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [category_id]: The ID of the product category.}
 {- [include_descendants]: Whether to include descendants of the product category.}} *)
let make ~category_id ?include_descendants () : t =
  Input.make
    [
      Input.field "categoryId" Id.jsont category_id;
      Input.opt "includeDescendants" Jsont.bool include_descendants;
    ]

(** [clear_include_descendants t] is [t] with the field [includeDescendants] set to [null], whatever [make] gave it. This is not the same as leaving [~include_descendants] out of [make]: see {!make}. *)
let clear_include_descendants (t : t) : t = Input.clear "includeDescendants" t
