(** The input object [UniqueMetafieldValueInput].

The input fields that identify a unique valued metafield. *)

open Graphql_select

type t = Types.unique_metafield_value_input

(** [make ()] is the input object with the fields given.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The key for the metafield.}
 {- [value]: The value of the metafield.}} *)
let make ?namespace ~key ~value () : t =
  Input.make
    [
      Input.opt "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
      Input.field "value" Jsont.string value;
    ]

(** [clear_namespace t] is [t] with [namespace] set to [null]. *)
let clear_namespace (t : t) : t = Input.clear "namespace" t
