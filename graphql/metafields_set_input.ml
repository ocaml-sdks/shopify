(** The input object [MetafieldsSetInput].

The input fields for a metafield value to set. *)

open Graphql_select

type t = Types.metafields_set_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~owner_id ~key ~value () |> clear_namespace]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [owner_id]: The unique ID of the resource that the metafield is attached to.}
 {- [namespace]: The container for a group of metafields that the metafield is or will be associated with. Used in tandem with [key] to lookup a metafield on a resource, preventing conflicts with other metafields with the same [key]. If omitted the app-reserved namespace will be used.

Must be 3-255 characters long and can contain alphanumeric, hyphen, and underscore characters.}
 {- [key]: The unique identifier for a metafield within its namespace.

Must be 2-64 characters long and can contain alphanumeric, hyphen, and underscore characters.}
 {- [value]: The data stored in the metafield. Always stored as a string, regardless of the metafield's type.}
 {- [compare_digest]: The [compareDigest] value obtained from a previous query. Provide this with updates to ensure the metafield is modified safely.}
 {- [type_]: The type of data that's stored in the metafield. The type must be one of the {{:https://shopify.dev/apps/metafields/types} supported types}.

Required when there's no corresponding definition for the given [namespace], [key], and owner resource type (derived from [ownerId]).}} *)
let make ~owner_id ?namespace ~key ~value ?compare_digest ?type_ () : t =
  Input.make
    [
      Input.field "ownerId" Id.jsont owner_id;
      Input.opt "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
      Input.field "value" Jsont.string value;
      Input.opt "compareDigest" Jsont.string compare_digest;
      Input.opt "type" Jsont.string type_;
    ]

(** [clear_namespace t] is [t] with the field [namespace] set to [null], whatever [make] gave it. This is not the same as leaving [~namespace] out of [make]: see {!make}. *)
let clear_namespace (t : t) : t = Input.clear "namespace" t

(** [clear_compare_digest t] is [t] with the field [compareDigest] set to [null], whatever [make] gave it. This is not the same as leaving [~compare_digest] out of [make]: see {!make}. *)
let clear_compare_digest (t : t) : t = Input.clear "compareDigest" t

(** [clear_type_ t] is [t] with the field [type] set to [null], whatever [make] gave it. This is not the same as leaving [~type_] out of [make]: see {!make}. *)
let clear_type_ (t : t) : t = Input.clear "type" t
