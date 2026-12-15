(** The input object [OrderInput].

The input fields for specifying the information to be updated on an order when using the orderUpdate mutation. *)

open Graphql_select

type t = Types.order_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~id () |> clear_email]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: The ID of the order to update.}
 {- [email]: A new customer email address for the order. Overwrites the existing email address.}
 {- [phone]: A new customer phone number for the order. Overwrites the existing phone number.}
 {- [note]: The new contents for the note associated with the order. Overwrites the existing note.}
 {- [tags]: A new list of tags for the order. Overwrites the existing tags.}
 {- [shipping_address]: The new shipping address for the order. Overwrites the existing shipping address.}
 {- [custom_attributes]: A new list of custom attributes for the order. Overwrites the existing custom attributes.}
 {- [metafields]: A list of new metafields to add to the existing metafields for the order.}
 {- [localized_fields]: A list of new {{:https://shopify.dev/api/admin-graphql/latest/objects/localizedfield} localized fields} to add to the existing list of localized fields for the order.}
 {- [po_number]: The new purchase order number for the order.}} *)
let make ~id ?email ?phone ?note ?tags ?shipping_address ?custom_attributes
    ?metafields ?localized_fields ?po_number () : t =
  Input.make
    [
      Input.field "id" Id.jsont id;
      Input.opt "email" Jsont.string email;
      Input.opt "phone" Jsont.string phone;
      Input.opt "note" Jsont.string note;
      Input.opt "tags" (Jsont.list Jsont.string) tags;
      Input.opt "shippingAddress" Input.jsont
        (shipping_address : Types.mailing_address_input option);
      Input.opt "customAttributes" (Jsont.list Input.jsont)
        (custom_attributes : Types.attribute_input list option);
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields : Types.metafield_input list option);
      Input.opt "localizedFields" (Jsont.list Input.jsont)
        (localized_fields : Types.localized_field_input list option);
      Input.opt "poNumber" Jsont.string po_number;
    ]

(** [clear_email t] is [t] with the field [email] set to [null], whatever [make] gave it. This is not the same as leaving [~email] out of [make]: see {!make}. *)
let clear_email (t : t) : t = Input.clear "email" t

(** [clear_phone t] is [t] with the field [phone] set to [null], whatever [make] gave it. This is not the same as leaving [~phone] out of [make]: see {!make}. *)
let clear_phone (t : t) : t = Input.clear "phone" t

(** [clear_note t] is [t] with the field [note] set to [null], whatever [make] gave it. This is not the same as leaving [~note] out of [make]: see {!make}. *)
let clear_note (t : t) : t = Input.clear "note" t

(** [clear_tags t] is [t] with the field [tags] set to [null], whatever [make] gave it. This is not the same as leaving [~tags] out of [make]: see {!make}. *)
let clear_tags (t : t) : t = Input.clear "tags" t

(** [clear_shipping_address t] is [t] with the field [shippingAddress] set to [null], whatever [make] gave it. This is not the same as leaving [~shipping_address] out of [make]: see {!make}. *)
let clear_shipping_address (t : t) : t = Input.clear "shippingAddress" t

(** [clear_custom_attributes t] is [t] with the field [customAttributes] set to [null], whatever [make] gave it. This is not the same as leaving [~custom_attributes] out of [make]: see {!make}. *)
let clear_custom_attributes (t : t) : t = Input.clear "customAttributes" t

(** [clear_metafields t] is [t] with the field [metafields] set to [null], whatever [make] gave it. This is not the same as leaving [~metafields] out of [make]: see {!make}. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_localized_fields t] is [t] with the field [localizedFields] set to [null], whatever [make] gave it. This is not the same as leaving [~localized_fields] out of [make]: see {!make}. *)
let clear_localized_fields (t : t) : t = Input.clear "localizedFields" t

(** [clear_po_number t] is [t] with the field [poNumber] set to [null], whatever [make] gave it. This is not the same as leaving [~po_number] out of [make]: see {!make}. *)
let clear_po_number (t : t) : t = Input.clear "poNumber" t
