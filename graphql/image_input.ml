(** The input object [ImageInput].

The input fields for an image. *)

open Graphql_select

type t = Types.image_input

(** [make ()] is the input object with the fields given.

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

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_alt_text t] is [t] with [altText] set to [null]. *)
let clear_alt_text (t : t) : t = Input.clear "altText" t

(** [clear_src t] is [t] with [src] set to [null]. *)
let clear_src (t : t) : t = Input.clear "src" t
