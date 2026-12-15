(** The input object [HasMetafieldsIdentifier].

The input fields to identify a {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [Metafield]} on an owner resource by namespace and key. Used as an argument to the {{:https://shopify.dev/docs/api/storefront/current/interfaces/HasMetafields#fields-metafields} [metafields]} field of the [HasMetafields] interface to retrieve multiple metafields in a single request.

If you omit the namespace, then the {{:https://shopify.dev/docs/apps/build/metafields#app-owned-metafields} app-reserved namespace} is used by default. *)

open Graphql_select

type t = Types.has_metafields_identifier

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~key () |> clear_namespace]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The identifier for the metafield.}} *)
let make ?namespace ~key () : t =
  Input.make
    [
      Input.opt "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
    ]

(** [clear_namespace t] is [t] with the field [namespace] set to [null], whatever [make] gave it. This is not the same as leaving [~namespace] out of [make]: see {!make}. *)
let clear_namespace (t : t) : t = Input.clear "namespace" t
