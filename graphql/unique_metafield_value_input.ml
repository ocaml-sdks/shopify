(** The input object [UniqueMetafieldValueInput].

The input fields that identify a unique valued metafield. *)

open Graphql_select

type t = Types.unique_metafield_value_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~key ~value () |> clear_namespace]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_namespace t] is [t] with the field [namespace] set to [null], whatever [make] gave it. This is not the same as leaving [~namespace] out of [make]: see {!make}. *)
let clear_namespace (t : t) : t = Input.clear "namespace" t
