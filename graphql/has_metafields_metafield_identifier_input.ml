(** The input object [HasMetafieldsMetafieldIdentifierInput].

The input fields that identify metafield definitions. *)

open Graphql_select

type t = Types.has_metafields_metafield_identifier_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~key () |> clear_namespace]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [namespace]: The container for a group of metafields that the metafield definition will be associated with. If omitted, the app-reserved namespace will be used.}
 {- [key]: The unique identifier for the metafield definition within its namespace.}} *)
let make ?namespace ~key () : t =
  Input.make
    [
      Input.opt "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
    ]

(** [clear_namespace t] is [t] with the field [namespace] set to [null], whatever [make] gave it. This is not the same as leaving [~namespace] out of [make]: see {!make}. *)
let clear_namespace (t : t) : t = Input.clear "namespace" t
