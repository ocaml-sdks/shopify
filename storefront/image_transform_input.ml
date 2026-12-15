(** The input object [ImageTransformInput].

The available options for transforming an image.

All transformation options are considered best effort. Any transformation that the original image type doesn't support will be ignored. *)

open Graphql_select

type t = Types.image_transform_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_crop]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [crop]: The region of the image to remain after cropping. Must be used in conjunction with the [maxWidth] and/or [maxHeight] fields, where the [maxWidth] and [maxHeight] aren't equal. The [crop] argument should coincide with the smaller value. A smaller [maxWidth] indicates a [LEFT] or [RIGHT] crop, while a smaller [maxHeight] indicates a [TOP] or [BOTTOM] crop. For example, [{ maxWidth: 5, maxHeight: 10, crop: LEFT }] will result in an image with a width of 5 and height of 10, where the right side of the image is removed.}
 {- [max_width]: Image width in pixels between 1 and 5760.}
 {- [max_height]: Image height in pixels between 1 and 5760.}
 {- [scale]: Image size multiplier for high-resolution retina displays. Must be within 1..3.}
 {- [preferred_content_type]: Convert the source image into the preferred content type. Supported conversions: [.svg] to [.png], any file type to [.jpg], and any file type to [.webp].}} *)
let make ?crop ?max_width ?max_height ?scale ?preferred_content_type () : t =
  Input.make
    [
      Input.opt "crop" Crop_region.jsont crop;
      Input.opt "maxWidth" Scalar.small_int max_width;
      Input.opt "maxHeight" Scalar.small_int max_height;
      Input.opt "scale" Scalar.small_int scale;
      Input.opt "preferredContentType" Image_content_type.jsont
        preferred_content_type;
    ]

(** [clear_crop t] is [t] with the field [crop] set to [null], whatever [make] gave it. This is not the same as leaving [~crop] out of [make]: see {!make}. *)
let clear_crop (t : t) : t = Input.clear "crop" t

(** [clear_max_width t] is [t] with the field [maxWidth] set to [null], whatever [make] gave it. This is not the same as leaving [~max_width] out of [make]: see {!make}. *)
let clear_max_width (t : t) : t = Input.clear "maxWidth" t

(** [clear_max_height t] is [t] with the field [maxHeight] set to [null], whatever [make] gave it. This is not the same as leaving [~max_height] out of [make]: see {!make}. *)
let clear_max_height (t : t) : t = Input.clear "maxHeight" t

(** [clear_scale t] is [t] with the field [scale] set to [null], whatever [make] gave it. This is not the same as leaving [~scale] out of [make]: see {!make}. *)
let clear_scale (t : t) : t = Input.clear "scale" t

(** [clear_preferred_content_type t] is [t] with the field [preferredContentType] set to [null], whatever [make] gave it. This is not the same as leaving [~preferred_content_type] out of [make]: see {!make}. *)
let clear_preferred_content_type (t : t) : t =
  Input.clear "preferredContentType" t
