open Asm
open SimmCommon
open Address

(* 即値最適化ルーチンはSimmCommonに統合 *)
(* Lw/Sw のためのアドレス調整はAddressCommon経由で行う *)
let simm_t = simm_t_if

let h { name = l; args = xs; fargs = ys; body = t; ret = ty } = (* トップレベル関数の10bit即値最適化 *)
  { name = l; args = xs; fargs = ys; body = convert_t (simm_t M.empty t); ret = ty }

let f (Prog(globs, data, fundefs, t)) =
  Prog(globs, data, List.map h fundefs, convert_t (simm_t M.empty t))
