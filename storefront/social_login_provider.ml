(** The object type [SocialLoginProvider].

A social login provider for customer accounts. *)

open Graphql_select

type t = Types.social_login_provider

(** The handle of the social login provider. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string
