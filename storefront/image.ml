(** The object type [Image].

An image resource with URL, dimensions, and transformation options. Used for product images, collection images, media previews, and other visual content throughout the storefront.

The {{:https://shopify.dev/docs/api/storefront/current/objects/Image#field-Image.fields.url} [url]} field accepts an {{:https://shopify.dev/docs/api/storefront/current/input-objects/ImageTransformInput} [ImageTransformInput]} argument for resizing, cropping, scaling for retina displays, and converting between image formats. Use the {{:https://shopify.dev/docs/api/storefront/current/objects/Image#field-Image.fields.thumbhash} [thumbhash]} field to display lightweight placeholders while images load. *)

open Graphql_select

type t = Types.image

(** A word or phrase to share the nature or contents of an image. *)
let alt_text : (string option, t) Selection.t =
  Field.scalar "altText" "String" Field.named Jsont.string

(** The date and time when the image was created. Returns [null] for an image that Shopify doesn't store, such as an image that comes only from a URL. *)
let created_at : (Ptime.t option, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.named Scalar.date_time

(** The original height of the image in pixels. Returns [null] if the image isn't hosted by Shopify. *)
let height : (int option, t) Selection.t =
  Field.scalar "height" "Int" Field.named Scalar.small_int

(** A unique ID for the image. *)
let id : (t Id.t option, t) Selection.t =
  Field.scalar "id" "ID" Field.named Id.jsont

include (
  struct
    let original_src : (Types.url, t) Selection.t =
      Field.scalar "originalSrc" "URL" Field.(non_null named) Url.jsont
  end :
    sig
      val original_src : (Types.url, t) Selection.t
      [@@ocaml.deprecated "Use `url` instead."]
      (** The location of the original image as a URL.

If there are any existing transformations in the original source URL, they will remain and not be stripped. *)
    end)

include (
  struct
    let src : (Types.url, t) Selection.t =
      Field.scalar "src" "URL" Field.(non_null named) Url.jsont
  end :
    sig
      val src : (Types.url, t) Selection.t
      [@@ocaml.deprecated "Use `url` instead."]
      (** The location of the image as a URL. *)
    end)

(** The ThumbHash of the image.

Useful to display placeholder images while the original image is loading.

See https://evanw.github.io/thumbhash/ for details on how to use it. *)
let thumbhash : (string option, t) Selection.t =
  Field.scalar "thumbhash" "String" Field.named Jsont.string

include (
  struct
    let transformed_src ?max_width ?max_height ?crop ?scale
        ?preferred_content_type () : (Types.url, t) Selection.t =
      Field.scalar "transformedSrc" "URL"
        Field.(non_null named)
        ~args:
          [
            Field.opt "maxWidth" "Int" Scalar.small_int max_width;
            Field.opt "maxHeight" "Int" Scalar.small_int max_height;
            Field.opt "crop" "CropRegion" Crop_region.jsont crop;
            Field.opt "scale" "Int" Scalar.small_int scale;
            Field.opt "preferredContentType" "ImageContentType"
              Image_content_type.jsont preferred_content_type;
          ]
        Url.jsont
  end :
    sig
      val transformed_src :
        ?max_width:int ->
        ?max_height:int ->
        ?crop:Types.crop_region ->
        ?scale:int ->
        ?preferred_content_type:Types.image_content_type ->
        unit ->
        (Types.url, t) Selection.t
      [@@ocaml.deprecated "Use `url(transform:)` instead"]
      (** The location of the transformed image as a URL.

All transformation arguments are considered "best-effort". If they can be applied to an image, they will be. Otherwise any transformations which an image type doesn't support will be ignored.

{ul
 {- [max_width]: Image width in pixels between 1 and 5760.}
 {- [max_height]: Image height in pixels between 1 and 5760.}
 {- [crop]: Crops the image according to the specified region.}
 {- [scale]: Image size multiplier for high-resolution retina displays. Must be between 1 and 3.}
 {- [preferred_content_type]: Best effort conversion of image into content type (SVG -> PNG, Anything -> JPG, Anything -> WEBP are supported).}} *)
    end)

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
