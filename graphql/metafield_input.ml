(** The input object [MetafieldInput].

The input fields to use to create or update a metafield through a mutation on the owning resource. An alternative way to create or update a metafield is by using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/metafieldsSet} metafieldsSet} mutation. *)

open Graphql_select

type t = Types.metafield_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: The unique ID of the metafield. Using [namespace] and [key] is preferred for creating and updating.}
 {- [namespace]: The container for a group of metafields that the metafield is or will be associated with. Used in tandem with [key] to lookup a metafield on a resource, preventing conflicts with other metafields with the same [key].

Required when creating a metafield, but optional when updating. Used to help identify the metafield when updating, but can't be updated itself.

Must be 3-255 characters long and can contain alphanumeric, hyphen, and underscore characters.}
 {- [key]: The unique identifier for a metafield within its namespace.

Required when creating a metafield, but optional when updating. Used to help identify the metafield when updating, but can't be updated itself.

Must be 2-64 characters long and can contain alphanumeric, hyphen, and underscore characters.}
 {- [value]: The data stored in the metafield. Always stored as a string, regardless of the metafield's type.}
 {- [type_]: The type of data that's stored in the metafield. Refer to the list of {{:https://shopify.dev/apps/metafields/types} supported types}.

Required when creating or updating a metafield without a definition.}} *)
let make ?id ?namespace ?key ?value ?type_ () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "namespace" Jsont.string namespace;
      Input.opt "key" Jsont.string key;
      Input.opt "value" Jsont.string value;
      Input.opt "type" Jsont.string type_;
    ]

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_namespace t] is [t] with the field [namespace] set to [null], whatever [make] gave it. This is not the same as leaving [~namespace] out of [make]: see {!make}. *)
let clear_namespace (t : t) : t = Input.clear "namespace" t

(** [clear_key t] is [t] with the field [key] set to [null], whatever [make] gave it. This is not the same as leaving [~key] out of [make]: see {!make}. *)
let clear_key (t : t) : t = Input.clear "key" t

(** [clear_value t] is [t] with the field [value] set to [null], whatever [make] gave it. This is not the same as leaving [~value] out of [make]: see {!make}. *)
let clear_value (t : t) : t = Input.clear "value" t

(** [clear_type_ t] is [t] with the field [type] set to [null], whatever [make] gave it. This is not the same as leaving [~type_] out of [make]: see {!make}. *)
let clear_type_ (t : t) : t = Input.clear "type" t
