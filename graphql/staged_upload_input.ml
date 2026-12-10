(** The input object [StagedUploadInput].

The input fields for generating staged upload targets. *)

open Graphql_select

type t = Types.staged_upload_input

(** [make ()] is the input object with the fields given.

{ul
 {- [resource]: The file's intended Shopify resource type.}
 {- [filename]: The file's name and extension.}
 {- [mime_type]: The file's MIME type.}
 {- [http_method]: The HTTP method to be used when sending a request to upload the file using the returned staged upload target.}
 {- [file_size]: The size of the file to upload, in bytes. This is required when the request's resource property is set to {{:https://shopify.dev/api/admin-graphql/latest/enums/StagedUploadTargetGenerateUploadResource#value-video} VIDEO} or {{:https://shopify.dev/api/admin-graphql/latest/enums/StagedUploadTargetGenerateUploadResource#value-model3d} MODEL_3D}.}} *)
let make ~resource ~filename ~mime_type ?http_method ?file_size () : t =
  Input.make
    [
      Input.field "resource" Staged_upload_target_generate_upload_resource.jsont
        resource;
      Input.field "filename" Jsont.string filename;
      Input.field "mimeType" Jsont.string mime_type;
      Input.opt "httpMethod" Staged_upload_http_method_type.jsont http_method;
      Input.opt "fileSize" Unsigned_int64.jsont file_size;
    ]

(** [clear_http_method t] is [t] with [httpMethod] set to [null]. *)
let clear_http_method (t : t) : t = Input.clear "httpMethod" t

(** [clear_file_size t] is [t] with [fileSize] set to [null]. *)
let clear_file_size (t : t) : t = Input.clear "fileSize" t
