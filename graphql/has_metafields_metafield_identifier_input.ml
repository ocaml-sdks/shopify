(** The input object [HasMetafieldsMetafieldIdentifierInput].

The input fields that identify metafield definitions. *)

open Graphql_select

type t = Types.has_metafields_metafield_identifier_input

(** [make ()] is the input object with the fields given.

{ul
 {- [namespace]: The container for a group of metafields that the metafield definition will be associated with. If omitted, the app-reserved namespace will be used.}
 {- [key]: The unique identifier for the metafield definition within its namespace.}} *)
let make ?namespace ~key () : t =
  Input.make
    [
      Input.opt "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
    ]

(** [clear_namespace t] is [t] with [namespace] set to [null]. *)
let clear_namespace (t : t) : t = Input.clear "namespace" t
