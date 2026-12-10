(** The object type [StagedUploadParameter].

The parameters required to authenticate a file upload request using a {{:https://shopify.dev/api/admin-graphql/latest/objects/StagedMediaUploadTarget#field-stagedmediauploadtarget-url} StagedMediaUploadTarget's url field}.

For more information on the upload process, refer to {{:https://shopify.dev/apps/online-store/media/products#step-1-upload-media-to-shopify} Upload media to Shopify}. *)

open Graphql_select

type t = Types.staged_upload_parameter

(** The parameter's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The parameter's value. *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string
