(** The object type [AppliedGiftCard].

Details about the gift card used on the checkout. *)

open Graphql_select

type t = Types.applied_gift_card

(** The amount that was taken from the gift card by applying it. *)
let amount_used (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "amountUsed" "MoneyV2" Field.(non_null named) sel

include (
  struct
    let amount_used_v2 (sel : ('a, Types.money_v2) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "amountUsedV2" "MoneyV2" Field.(non_null named) sel
  end :
    sig
      val amount_used_v2 :
        ('a, Types.money_v2) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `amountUsed` instead."]
      (** The amount that was taken from the gift card by applying it. *)
    end)

(** The amount left on the gift card. *)
let balance (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "balance" "MoneyV2" Field.(non_null named) sel

include (
  struct
    let balance_v2 (sel : ('a, Types.money_v2) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "balanceV2" "MoneyV2" Field.(non_null named) sel
  end :
    sig
      val balance_v2 : ('a, Types.money_v2) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `balance` instead."]
      (** The amount left on the gift card. *)
    end)

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The last characters of the gift card. *)
let last_characters : (string, t) Selection.t =
  Field.scalar "lastCharacters" "String" Field.(non_null named) Jsont.string

(** The amount that was applied to the checkout in its currency. *)
let presentment_amount_used (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "presentmentAmountUsed" "MoneyV2" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [AppliedGiftCard] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"AppliedGiftCard" sel ids
