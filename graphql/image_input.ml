(** The input object [ImageInput].

The input fields for an image. *)

open Graphql_select

type t = Types.image_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: A globally-unique ID.}
 {- [alt_text]: A word or phrase to share the nature or contents of an image.}
 {- [src]: The URL of the image. May be a staged upload URL.}} *)
let make ?id ?alt_text ?src () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "altText" Jsont.string alt_text;
      Input.opt "src" Jsont.string src;
    ]

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_alt_text t] is [t] with the field [altText] set to [null], whatever [make] gave it. This is not the same as leaving [~alt_text] out of [make]: see {!make}. *)
let clear_alt_text (t : t) : t = Input.clear "altText" t

(** [clear_src t] is [t] with the field [src] set to [null], whatever [make] gave it. This is not the same as leaving [~src] out of [make]: see {!make}. *)
let clear_src (t : t) : t = Input.clear "src" t
