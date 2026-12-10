(** The object type [TaxLine].

A tax applied to a {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/LineItem} [LineItem]} or {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ShippingLine} [ShippingLine]}. Includes the tax amount, rate, title, and whether the channel that submitted the tax is liable for remitting it.

The tax amount in both shop and presentment currencies after applying discounts. Includes information about the tax rate, whether the channel is liable for remitting the tax, and other tax-related details. *)

open Graphql_select

type t = Types.tax_line

(** The amount of tax, in shop and presentment currencies, after discounts and before returns. *)
let price_set (sel : ('a, Types.money_bag) Selection.t) : ('a, t) Selection.t =
  Field.obj "priceSet" "MoneyBag" Field.(non_null named) sel

(** The proportion of the line item price that the tax represents as a decimal. *)
let rate : (float option, t) Selection.t =
  Field.scalar "rate" "Float" Field.named Jsont.number

(** The proportion of the line item price that the tax represents as a percentage. *)
let rate_percentage : (float option, t) Selection.t =
  Field.scalar "ratePercentage" "Float" Field.named Jsont.number

(** The name of the tax. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string
