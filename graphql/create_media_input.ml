(** The input object [CreateMediaInput].

The input fields required to create a media object. *)

open Graphql_select

type t = Types.create_media_input

(** [make ()] is the input object with the fields given.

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

(** [clear_alt t] is [t] with [alt] set to [null]. *)
let clear_alt (t : t) : t = Input.clear "alt" t
