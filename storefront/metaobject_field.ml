(** The object type [MetaobjectField].

The value of a field within a {{:https://shopify.dev/docs/api/storefront/current/objects/Metaobject} [Metaobject]}. For fields that reference other resources, use the {{:https://shopify.dev/docs/api/storefront/current/objects/MetaobjectField#field-MetaobjectField.fields.reference} [reference]} field for single references or {{:https://shopify.dev/docs/api/storefront/current/objects/MetaobjectField#field-MetaobjectField.fields.references} [references]} for lists. *)

open Graphql_select

type t = Types.metaobject_field

(** The field key. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** A referenced object if the field type is a resource reference. *)
let reference (sel : ('a, Types.metafield_reference) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "reference" "MetafieldReference" Field.named sel

(** A list of referenced objects if the field type is a resource reference list.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}} *)
let references ?first ?after ?last ?before
    (sel : ('a, Types.metafield_reference_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "references" "MetafieldReferenceConnection" Field.named
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
      ]
    sel

(** The type name of the field. See the list of {{:https://shopify.dev/apps/metafields/definitions/types} supported types}. *)
let type_ : (string, t) Selection.t =
  Field.scalar "type" "String" Field.(non_null named) Jsont.string

(** The field value. *)
let value : (string option, t) Selection.t =
  Field.scalar "value" "String" Field.named Jsont.string
