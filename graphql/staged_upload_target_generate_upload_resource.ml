(** The enum [StagedUploadTargetGenerateUploadResource].

The resource type to receive.

{ul
 {- [`COLLECTION_IMAGE]: An image associated with a collection.

For example, after uploading an image, you can use the {{:https://shopify.dev/api/admin-graphql/latest/mutations/collectionUpdate} collectionUpdate mutation} to add the image to a collection.}
 {- [`FILE]: Represents any file other than HTML.

For example, after uploading the file, you can add the file to the {{:https://shopify.com/admin/settings/files} Files page} in Shopify admin using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fileCreate} fileCreate mutation}.}
 {- [`IMAGE]: An image.

For example, after uploading an image, you can add the image to a product using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/productCreateMedia} productCreateMedia mutation} or to the {{:https://shopify.com/admin/settings/files} Files page} in Shopify admin using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fileCreate} fileCreate mutation}.}
 {- [`MODEL_3D]: A Shopify hosted 3d model.

For example, after uploading the 3d model, you can add the 3d model to a product using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/productCreateMedia} productCreateMedia mutation}.}
 {- [`PRODUCT_IMAGE]: An image that's associated with a product.

For example, after uploading the image, you can add the image to a product using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/productCreateMedia} productCreateMedia mutation}.}
 {- [`SHOP_IMAGE]: An image.

For example, after uploading the image, you can add the image to the {{:https://shopify.com/admin/settings/files} Files page} in Shopify admin using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fileCreate} fileCreate mutation}.}
 {- [`VIDEO]: A Shopify-hosted video.

For example, after uploading the video, you can add the video to a product using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/productCreateMedia} productCreateMedia mutation} or to the {{:https://shopify.com/admin/settings/files} Files page} in Shopify admin using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/fileCreate} fileCreate mutation}.}
 {- [`BULK_MUTATION_VARIABLES]: Represents bulk mutation variables.

For example, bulk mutation variables can be used for bulk operations using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/bulkOperationRunMutation} bulkOperationRunMutation mutation}.}
 {- [`RETURN_LABEL]: Represents a label associated with a return.

For example, once uploaded, this resource can be used to {{:https://shopify.dev/api/admin-graphql/unstable/mutations/reverseDeliveryCreateWithShipping} create a ReverseDelivery}.}
 {- [`URL_REDIRECT_IMPORT]: Represents a redirect CSV file.

Example usage: This resource can be used for creating a {{:https://shopify.dev/api/admin-graphql/2022-04/objects/UrlRedirectImport} UrlRedirectImport} object for use in the {{:https://shopify.dev/api/admin-graphql/latest/mutations/urlRedirectImportCreate} urlRedirectImportCreate mutation}.}
 {- [`DISPUTE_FILE_UPLOAD]: Represents a file associated with a dispute.

For example, after uploading the file, you can add the file to a dispute using the {{:https://shopify.dev/api/admin-graphql/latest/mutations/disputeEvidenceUpdate} disputeEvidenceUpdate mutation}.}} *)

type t = Types.staged_upload_target_generate_upload_resource

let to_string : t -> string = function
  | `COLLECTION_IMAGE -> "COLLECTION_IMAGE"
  | `FILE -> "FILE"
  | `IMAGE -> "IMAGE"
  | `MODEL_3D -> "MODEL_3D"
  | `PRODUCT_IMAGE -> "PRODUCT_IMAGE"
  | `SHOP_IMAGE -> "SHOP_IMAGE"
  | `VIDEO -> "VIDEO"
  | `BULK_MUTATION_VARIABLES -> "BULK_MUTATION_VARIABLES"
  | `RETURN_LABEL -> "RETURN_LABEL"
  | `URL_REDIRECT_IMPORT -> "URL_REDIRECT_IMPORT"
  | `DISPUTE_FILE_UPLOAD -> "DISPUTE_FILE_UPLOAD"
  | `Unknown s -> s

let of_string : string -> t = function
  | "COLLECTION_IMAGE" -> `COLLECTION_IMAGE
  | "FILE" -> `FILE
  | "IMAGE" -> `IMAGE
  | "MODEL_3D" -> `MODEL_3D
  | "PRODUCT_IMAGE" -> `PRODUCT_IMAGE
  | "SHOP_IMAGE" -> `SHOP_IMAGE
  | "VIDEO" -> `VIDEO
  | "BULK_MUTATION_VARIABLES" -> `BULK_MUTATION_VARIABLES
  | "RETURN_LABEL" -> `RETURN_LABEL
  | "URL_REDIRECT_IMPORT" -> `URL_REDIRECT_IMPORT
  | "DISPUTE_FILE_UPLOAD" -> `DISPUTE_FILE_UPLOAD
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"StagedUploadTargetGenerateUploadResource" ~dec:of_string
         ~enc:to_string Jsont.string))
