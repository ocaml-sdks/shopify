(** The object type [StagedMediaUploadTarget].

Information about a staged upload target, which should be used to send a request to upload the file.

For more information on the upload process, refer to {{:https://shopify.dev/apps/online-store/media/products#step-1-upload-media-to-shopify} Upload media to Shopify}. *)

open Graphql_select

type t = Types.staged_media_upload_target

(** Parameters needed to authenticate a request to upload the file. *)
let parameters (sel : ('a, Types.staged_upload_parameter) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "parameters" "StagedUploadParameter"
    Field.(non_null (list (non_null named)))
    sel

(** The URL to be passed as [originalSource] in {{:https://shopify.dev/api/admin-graphql/latest/input-objects/CreateMediaInput} CreateMediaInput} and {{:https://shopify.dev/api/admin-graphql/2022-04/input-objects/FileCreateInput} FileCreateInput} for the {{:https://shopify.dev/api/admin-graphql/2022-04/mutations/productCreateMedia} productCreateMedia} and {{:https://shopify.dev/api/admin-graphql/2022-04/mutations/fileCreate} fileCreate} mutations. *)
let resource_url : (Types.url option, t) Selection.t =
  Field.scalar "resourceUrl" "URL" Field.named Url.jsont

(** The URL to use when sending a request to upload the file. Should be used in conjunction with the parameters field. *)
let url : (Types.url option, t) Selection.t =
  Field.scalar "url" "URL" Field.named Url.jsont
