(** The enum [FulfillmentOrderAction].

The actions that can be taken on a fulfillment order.

{ul
 {- [`CREATE_FULFILLMENT]: Creates a fulfillment for selected line items in the fulfillment order. The corresponding mutation for this action is [fulfillmentCreateV2].}
 {- [`REQUEST_FULFILLMENT]: Sends a request for fulfilling selected line items in a fulfillment order to a fulfillment service. The corresponding mutation for this action is [fulfillmentOrderSubmitFulfillmentRequest].}
 {- [`CANCEL_FULFILLMENT_ORDER]: Cancels a fulfillment order. The corresponding mutation for this action is [fulfillmentOrderCancel].}
 {- [`MOVE]: Moves a fulfillment order. The corresponding mutation for this action is [fulfillmentOrderMove].}
 {- [`REQUEST_CANCELLATION]: Sends a cancellation request to the fulfillment service of a fulfillment order. The corresponding mutation for this action is [fulfillmentOrderSubmitCancellationRequest].}
 {- [`MARK_AS_OPEN]: Marks the fulfillment order as open. The corresponding mutation for this action is [fulfillmentOrderOpen].}
 {- [`RELEASE_HOLD]: Releases the fulfillment hold on the fulfillment order. The corresponding mutation for this action is [fulfillmentOrderReleaseHold].}
 {- [`HOLD]: Applies a fulfillment hold on the fulfillment order. The corresponding mutation for this action is [fulfillmentOrderHold].}
 {- [`EXTERNAL]: Opens an external URL to initiate the fulfillment process outside Shopify. This action should be paired with [FulfillmentOrderSupportedAction.externalUrl].}
 {- [`SPLIT]: Splits a fulfillment order. The corresponding mutation for this action is [fulfillmentOrderSplit].}
 {- [`MERGE]: Merges a fulfillment order. The corresponding mutation for this action is [fulfillmentOrderMerge].}
 {- [`REPORT_PROGRESS]: Report the progress of the fulfillment order, marking as in progress if it's not already in progress.}} *)

type t = Types.fulfillment_order_action

let to_string : t -> string = function
  | `CREATE_FULFILLMENT -> "CREATE_FULFILLMENT"
  | `REQUEST_FULFILLMENT -> "REQUEST_FULFILLMENT"
  | `CANCEL_FULFILLMENT_ORDER -> "CANCEL_FULFILLMENT_ORDER"
  | `MOVE -> "MOVE"
  | `REQUEST_CANCELLATION -> "REQUEST_CANCELLATION"
  | `MARK_AS_OPEN -> "MARK_AS_OPEN"
  | `RELEASE_HOLD -> "RELEASE_HOLD"
  | `HOLD -> "HOLD"
  | `EXTERNAL -> "EXTERNAL"
  | `SPLIT -> "SPLIT"
  | `MERGE -> "MERGE"
  | `REPORT_PROGRESS -> "REPORT_PROGRESS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATE_FULFILLMENT" -> `CREATE_FULFILLMENT
  | "REQUEST_FULFILLMENT" -> `REQUEST_FULFILLMENT
  | "CANCEL_FULFILLMENT_ORDER" -> `CANCEL_FULFILLMENT_ORDER
  | "MOVE" -> `MOVE
  | "REQUEST_CANCELLATION" -> `REQUEST_CANCELLATION
  | "MARK_AS_OPEN" -> `MARK_AS_OPEN
  | "RELEASE_HOLD" -> `RELEASE_HOLD
  | "HOLD" -> `HOLD
  | "EXTERNAL" -> `EXTERNAL
  | "SPLIT" -> `SPLIT
  | "MERGE" -> `MERGE
  | "REPORT_PROGRESS" -> `REPORT_PROGRESS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FulfillmentOrderAction" ~dec:of_string ~enc:to_string
         Jsont.string))
