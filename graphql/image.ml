(** The object type [Image].

Represents an image resource. *)

open Graphql_select

type t = Types.image

(** A word or phrase to share the nature or contents of an image. *)
let alt_text : (string option, t) Selection.t =
  Field.scalar "altText" "String" Field.named Jsont.string

(** The original height of the image in pixels. Returns [null] if the image isn't hosted by Shopify. *)
let height : (int option, t) Selection.t =
  Field.scalar "height" "Int" Field.named Scalar.small_int

(** A unique ID for the image. *)
let id : (t Id.t option, t) Selection.t =
  Field.scalar "id" "ID" Field.named Id.jsont

(** The location of the image as a URL.

If no transform options are specified, then the original image will be preserved including any pre-applied transforms.

All transformation options are considered "best-effort". Any transformation that the original image type doesn't support will be ignored.

If you need multiple variations of the same image, then you can use {{:https://graphql.org/learn/queries/#aliases} GraphQL aliases}.

{ul
 {- [transform]: A set of options to transform the original image.}} *)
let url ?transform () : (Types.url, t) Selection.t =
  Field.scalar "url" "URL"
    Field.(non_null named)
    ~args:
      [
        Field.opt "transform" "ImageTransformInput" Input.jsont
          (transform : Types.image_transform_input option);
      ]
    Url.jsont

(** The original width of the image in pixels. Returns [null] if the image isn't hosted by Shopify. *)
let width : (int option, t) Selection.t =
  Field.scalar "width" "Int" Field.named Scalar.small_int
