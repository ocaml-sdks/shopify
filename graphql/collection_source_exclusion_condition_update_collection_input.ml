(** The input object [CollectionSourceExclusionConditionUpdateCollectionInput].

The input fields for updating an exclusion condition based on collections. *)

open Graphql_select

type t = Types.collection_source_exclusion_condition_update_collection_input

(** [make ()] is the input object with the fields given.

{ul
 {- [values]: The collection IDs whose products are excluded.}} *)
let make ~values () : t =
  Input.make [ Input.field "values" (Jsont.list Id.jsont) values ]
