(** The object type [BulkOperation].

An asynchronous operation that exports large datasets or imports data in bulk. Create bulk operations using {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/bulkOperationRunQuery} bulkOperationRunQuery} to export data or {{:https://shopify.dev/docs/api/admin-graphql/latest/mutations/bulkOperationRunMutation} bulkOperationRunMutation} to import data.

After creation, check the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/BulkOperation#field-BulkOperation.fields.status} [status]} field to track progress. When completed, the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/BulkOperation#field-BulkOperation.fields.url} [url]} field contains a link to download results in {{:http://jsonlines.org/} JSONL} format. The {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/BulkOperation#field-BulkOperation.fields.objectCount} [objectCount]} field shows the running total of processed objects, while {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/BulkOperation#field-BulkOperation.fields.rootObjectCount} [rootObjectCount]} tracks only root-level objects in nested queries.

If an operation fails but retrieves partial data, then the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/BulkOperation#field-BulkOperation.fields.partialDataUrl} [partialDataUrl]} field provides access to incomplete results.

Note: [url] and [partialDataUrl] values expire after seven days.

Learn more about {{:https://shopify.dev/docs/api/usage/bulk-operations/queries} exporting} and {{:https://shopify.dev/docs/api/usage/bulk-operations/imports} importing} data in bulk. *)

open Graphql_select

type t = Types.bulk_operation

(** When the bulk operation was successfully completed. *)
let completed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "completedAt" "DateTime" Field.named Scalar.date_time

(** When the bulk operation was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Error code for failed operations. *)
let error_code : (Types.bulk_operation_error_code option, t) Selection.t =
  Field.scalar "errorCode" "BulkOperationErrorCode" Field.named
    Bulk_operation_error_code.jsont

(** File size in bytes of the file in the [url] field. *)
let file_size : (Types.unsigned_int64 option, t) Selection.t =
  Field.scalar "fileSize" "UnsignedInt64" Field.named Unsigned_int64.jsont

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A running count of all the objects processed. For example, when fetching all the products and their variants, this field counts both products and variants. This field can be used to track operation progress. *)
let object_count : (Types.unsigned_int64, t) Selection.t =
  Field.scalar "objectCount" "UnsignedInt64"
    Field.(non_null named)
    Unsigned_int64.jsont

(** The URL that points to the partial or incomplete response data (in {{:http://jsonlines.org/} JSONL} format) that was returned by a failed operation. The URL expires 7 days after the operation fails. Returns [null] when there's no data available. *)
let partial_data_url : (Types.url option, t) Selection.t =
  Field.scalar "partialDataUrl" "URL" Field.named Url.jsont

(** GraphQL query document specified in [bulkOperationRunQuery]. *)
let query : (string, t) Selection.t =
  Field.scalar "query" "String" Field.(non_null named) Jsont.string

(** A running count of all the objects that are processed at the root of the query. For example, when fetching all the products and their variants, this field only counts products. This field can be used to track operation progress. *)
let root_object_count : (Types.unsigned_int64, t) Selection.t =
  Field.scalar "rootObjectCount" "UnsignedInt64"
    Field.(non_null named)
    Unsigned_int64.jsont

(** Status of the bulk operation. *)
let status : (Types.bulk_operation_status, t) Selection.t =
  Field.scalar "status" "BulkOperationStatus"
    Field.(non_null named)
    Bulk_operation_status.jsont

(** The bulk operation's type. *)
let type_ : (Types.bulk_operation_type, t) Selection.t =
  Field.scalar "type" "BulkOperationType"
    Field.(non_null named)
    Bulk_operation_type.jsont

(** The URL that points to the response data in {{:http://jsonlines.org/} JSONL} format. The URL expires 7 days after the operation completes. *)
let url : (Types.url option, t) Selection.t =
  Field.scalar "url" "URL" Field.named Url.jsont

(** [lookup sel ids] is [sel] on the objects of type [BulkOperation] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"BulkOperation" sel ids
