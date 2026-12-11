(** The object type [BrandColors].

The colors of the shop's brand. *)

open Graphql_select

type t = Types.brand_colors

(** The shop's primary brand colors. *)
let primary (sel : ('a, Types.brand_color_group) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "primary" "BrandColorGroup"
    Field.(non_null (list (non_null named)))
    sel

(** The shop's secondary brand colors. *)
let secondary (sel : ('a, Types.brand_color_group) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "secondary" "BrandColorGroup"
    Field.(non_null (list (non_null named)))
    sel
