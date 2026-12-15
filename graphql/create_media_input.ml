(** The input object [CreateMediaInput].

The input fields required to create a media object. *)

open Graphql_select

type t = Types.create_media_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~original_source ~media_content_type () |> clear_alt]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [original_source]: The original source of the media object. This might be an external URL or a staged upload URL.}
 {- [alt]: The alt text associated with the media.}
 {- [media_content_type]: The media content type.}} *)
let make ~original_source ?alt ~media_content_type () : t =
  Input.make
    [
      Input.field "originalSource" Jsont.string original_source;
      Input.opt "alt" Jsont.string alt;
      Input.field "mediaContentType" Media_content_type.jsont media_content_type;
    ]

(** [clear_alt t] is [t] with the field [alt] set to [null], whatever [make] gave it. This is not the same as leaving [~alt] out of [make]: see {!make}. *)
let clear_alt (t : t) : t = Input.clear "alt" t
