(** The object type [BrandColorGroup].

A group of related colors for the shop's brand. *)

open Graphql_select

type t = Types.brand_color_group

(** The background color. *)
let background : (Types.color option, t) Selection.t =
  Field.scalar "background" "Color" Field.named Color.jsont

(** The foreground color. *)
let foreground : (Types.color option, t) Selection.t =
  Field.scalar "foreground" "Color" Field.named Color.jsont
