(** The object type [PurchasingCompany].

Represents information about the buyer that is interacting with the cart. *)

open Graphql_select

type t = Types.purchasing_company

(** The company associated to the order or draft order. *)
let company (sel : ('a, Types.company) Selection.t) : ('a, t) Selection.t =
  Field.obj "company" "Company" Field.(non_null named) sel

(** The company contact associated to the order or draft order. *)
let contact (sel : ('a, Types.company_contact) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "contact" "CompanyContact" Field.named sel

(** The company location associated to the order or draft order. *)
let location (sel : ('a, Types.company_location) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "location" "CompanyLocation" Field.(non_null named) sel
