(** The input object [TaxonomyMetafieldFilter].

A filter used to view a subset of products in a collection matching a specific taxonomy metafield value. *)

open Graphql_select

type t = Types.taxonomy_metafield_filter

(** [make ()] is the input object with the fields given.

{ul
 {- [namespace]: The namespace of the metafield to filter on.}
 {- [key]: The key of the metafield to filter on.}
 {- [value]: The value of the metafield.}} *)
let make ~namespace ~key ~value () : t =
  Input.make
    [
      Input.field "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
      Input.field "value" Jsont.string value;
    ]
