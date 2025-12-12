open Asm

(* for register coalescing *)
(* [XXX] Callがあったら、そこから先は無意味というか逆効果なので追わない。
         そのために「Callがあったかどうか」を返り値の第1要素に含める。 *)
let rec target_exp src (dest, t) = function
  | Mr(x) when x = src && is_reg dest ->
      assert (t <> Type.Unit);
      assert (t <> Type.Float);
      false, [dest]
  | FMr(x) when x = src && is_reg dest ->
      assert (t = Type.Float);
      false, [dest]
  | IfEq(_, _, e1, e2) | IfLE(_, _, e1, e2) | IfGE(_, _, e1, e2)
  | IfFEq(_, _, e1, e2) | IfFLE(_, _, e1, e2) ->
      let c1, rs1 = target_t src (dest, t) e1 in
      let c2, rs2 = target_t src (dest, t) e2 in
      c1 && c2, rs1 @ rs2
  | CallCls(x, ys, zs) ->
      true, (target_args src regs 0 ys @
             target_args src fregs 0 zs @
             if x = src then [reg_cl] else [])
  | CallDir(_, ys, zs) ->
      true, (target_args src regs 0 ys @
             target_args src fregs 0 zs)
  | _ -> false, []
and target_node src dest = function
  | Loc(e, _, _) -> target_exp src dest e
and target_t src dest = function (* register targeting (caml2html: regalloc_target) *)
  | Ans(node) -> target_node src dest node
  | Let(xt, node, e) ->
      let c1, rs1 = target_node src dest node in
      if c1 then true, rs1 else
      let c2, rs2 = target_t src dest e in
      c2, rs1 @ rs2
and target_args src all n = function (* auxiliary function for Call *)
  | [] -> []
  | y :: ys when src = y -> all.(n) :: target_args src all (n + 1) ys
  | _ :: ys -> target_args src all (n + 1) ys

type alloc_status = (* allocにおいてspillingがあったかどうかを表すデータ型 *)
  | Alloc of Id.t (* allocated register *)
  | Spill of Id.t (* spilled variable *)
let rec alloc dest cont regenv x t =
  (* allocate a register or spill a variable *)
  assert (not (M.mem x regenv));
  let all =
    match t with
    | Type.Unit -> ["%x0"] (* dummy *)
    | Type.Float -> allfregs
    | _ -> allregs in
  if all = ["%x0"] then Alloc("%x0") else (* [XX] ad hoc optimization *)
  if is_reg x then Alloc(x) else
  let free = fv cont in
  try
    let (c, prefer) = target_t x dest cont in
    let live = (* 生きているレジスタ *)
      List.fold_left
        (fun live y ->
          if is_reg y then S.add y live else
          try S.add (M.find y regenv) live
          with Not_found -> live)
        S.empty
        free in
    let r = (* そうでないレジスタを探す *)
      List.find
        (fun r -> not (S.mem r live))
        (prefer @ all) in
    (* Format.eprintf "allocated %s to %s@." x r; *)
    Alloc(r)
  with Not_found ->
    Format.eprintf "register allocation failed for %s@." x;
    let y = (* 型の合うレジスタ変数を探す *)
      List.find
        (fun y ->
          not (is_reg y) &&
          try List.mem (M.find y regenv) all
          with Not_found -> false)
        (List.rev free) in
    Format.eprintf "spilling %s from %s@." y (M.find y regenv);
    Spill(y)

(* auxiliary function for g and g'_and_restore *)
let add x r regenv =
  if is_reg x then (assert (x = r); regenv) else
  M.add x r regenv

(* auxiliary functions for g' *)
exception NoReg of Id.t * Type.t
let find x t regenv =
  if is_reg x then x else
  try M.find x regenv
  with Not_found -> raise (NoReg(x, t))
let find' x' regenv =
  match x' with
  | V(x) -> V(find x Type.Int regenv)
  | c -> c

let rec alloc_t dest cont regenv = function (* 命令列のレジスタ割り当て (caml2html: regalloc_g) *)
  | Ans(node) -> unspill dest cont regenv node
  | Let((x, t) as xt, node, e) ->
      assert (not (M.mem x regenv));
      let cont' = concat e dest cont in
      let (e1', regenv1) = unspill xt cont' regenv node in
      (match alloc dest cont' regenv1 x t with
      | Spill(y) ->
          let r = M.find y regenv1 in
          let (e2', regenv2) = alloc_t dest cont (add x r (M.remove y regenv1)) e in
          let Loc(_, pos_start, pos_end) = node in
          let save =
            try Loc(Save(M.find y regenv, y), pos_start, pos_end)
            with Not_found -> Loc(Nop, pos_start, pos_end) in
          (seq(save, concat e1' (r, t) e2'), regenv2)
      | Alloc(r) ->
          let (e2', regenv2) = alloc_t dest cont (add x r regenv1) e in
          (concat e1' (r, t) e2', regenv2))
and unspill dest cont regenv node = (* 使用される変数をスタックからレジスタへRestore (caml2html: regalloc_unspill) *)
  let Loc(exp, pos_start, pos_end) = node in
  try
    alloc_exp dest cont regenv pos_start pos_end exp
  with NoReg(x, t) ->
    ((* Format.eprintf "restoring %s@." x; *)
     alloc_t dest cont regenv (Let((x, t), Loc(Restore(x), pos_start, pos_end), Ans(node))))
and alloc_exp dest cont regenv pos_start pos_end = (* 各命令のレジスタ割り当て (caml2html: regalloc_gprime) *)
  let make_loc exp = Loc(exp, pos_start, pos_end) in
  function
  | Nop | Li _ | SetL _ | Comment _ | Restore _ | FLi _ | Read | FRead as exp -> (Ans(make_loc exp), regenv)
  | Mr(x) -> (Ans(make_loc (Mr(find x Type.Int regenv))), regenv)
  | Neg(x) -> (Ans(make_loc (Neg(find x Type.Int regenv))), regenv)
  | Add(x, y') -> (Ans(make_loc (Add(find x Type.Int regenv, find' y' regenv))), regenv)
  | Sub(x, y') -> (Ans(make_loc (Sub(find x Type.Int regenv, find' y' regenv))), regenv)
  | Xor(x, y') -> (Ans(make_loc (Xor(find x Type.Int regenv, find' y' regenv))), regenv)
  | Slw(x, y') -> (Ans(make_loc (Slw(find x Type.Int regenv, find' y' regenv))), regenv)
  | Srw(x, y') -> (Ans(make_loc (Srw(find x Type.Int regenv, find' y' regenv))), regenv)
  | Lwz(x, y') -> (Ans(make_loc (Lwz(find x Type.Int regenv, find' y' regenv))), regenv)
  | Stw(x, y, z') -> (Ans(make_loc (Stw(find x Type.Int regenv, find y Type.Int regenv, find' z' regenv))), regenv)
  | FMr(x) -> (Ans(make_loc (FMr(find x Type.Float regenv))), regenv)
  | FNeg(x) -> (Ans(make_loc (FNeg(find x Type.Float regenv))), regenv)
  | FAdd(x, y) -> (Ans(make_loc (FAdd(find x Type.Float regenv, find y Type.Float regenv))), regenv)
  | FSub(x, y) -> (Ans(make_loc (FSub(find x Type.Float regenv, find y Type.Float regenv))), regenv)
  | FMul(x, y) -> (Ans(make_loc (FMul(find x Type.Float regenv, find y Type.Float regenv))), regenv)
  | FDiv(x, y) -> (Ans(make_loc (FDiv(find x Type.Float regenv, find y Type.Float regenv))), regenv)
  | Lfd(x, y') -> (Ans(make_loc (Lfd(find x Type.Int regenv, find' y' regenv))), regenv)
  | Stfd(x, y, z') -> (Ans(make_loc (Stfd(find x Type.Float regenv, find y Type.Int regenv, find' z' regenv))), regenv)
  | IfEq(x, y, e1, e2) as exp -> alloc_exp_if dest cont regenv exp (fun e1' e2' -> IfEq(find x Type.Int regenv, find y Type.Int regenv, e1', e2')) e1 e2 pos_start pos_end
  | IfLE(x, y, e1, e2) as exp -> alloc_exp_if dest cont regenv exp (fun e1' e2' -> IfLE(find x Type.Int regenv, find y Type.Int regenv, e1', e2')) e1 e2 pos_start pos_end
  | IfGE(x, y, e1, e2) as exp -> alloc_exp_if dest cont regenv exp (fun e1' e2' -> IfGE(find x Type.Int regenv, find y Type.Int regenv, e1', e2')) e1 e2 pos_start pos_end
  | IfFEq(x, y, e1, e2) as exp -> alloc_exp_if dest cont regenv exp (fun e1' e2' -> IfFEq(find x Type.Float regenv, find y Type.Float regenv, e1', e2')) e1 e2 pos_start pos_end
  | IfFLE(x, y, e1, e2) as exp -> alloc_exp_if dest cont regenv exp (fun e1' e2' -> IfFLE(find x Type.Float regenv, find y Type.Float regenv, e1', e2')) e1 e2 pos_start pos_end
  | CallCls(x, ys, zs) as exp ->
      if List.length ys > Array.length regs - 2 || List.length zs > Array.length fregs - 1 then
        failwith (Format.sprintf "cannot allocate registers for arugments to %s" x)
      else
        alloc_exp_call dest cont regenv exp (fun ys zs -> CallCls(find x Type.Int regenv, ys, zs)) ys zs pos_start pos_end
  | CallDir(Id.L(x), ys, zs) as exp ->
      if List.length ys > Array.length regs - 1 || List.length zs > Array.length fregs - 1 then
        failwith (Format.sprintf "cannot allocate registers for arugments to %s" x)
      else
        alloc_exp_call dest cont regenv exp (fun ys zs -> CallDir(Id.L(x), ys, zs)) ys zs pos_start pos_end
  | Save(x, y) -> assert false
  | Print(x) -> (Ans(make_loc (Print(find x Type.Int regenv))), regenv)
  | FHalf(x) -> (Ans(make_loc (FHalf(find x Type.Float regenv))), regenv)
  | FSqr(x) -> (Ans(make_loc (FSqr(find x Type.Float regenv))), regenv)
  | FAbs(x) -> (Ans(make_loc (FAbs(find x Type.Float regenv))), regenv)
  | FLess(x) -> (Ans(make_loc (FLess(find x Type.Float regenv))), regenv)
  | FIszero(x) -> (Ans(make_loc (FIszero(find x Type.Float regenv))), regenv)
  | FIspos(x) -> (Ans(make_loc (FIspos(find x Type.Float regenv))), regenv)
  | FIsneg(x) -> (Ans(make_loc (FIsneg(find x Type.Float regenv))), regenv)
  | Floor(x) -> (Ans(make_loc (Floor(find x Type.Float regenv))), regenv)
  | FToi(x) -> (Ans(make_loc (FToi(find x Type.Float regenv))), regenv)
  | ITof(x) -> (Ans(make_loc (ITof(find x Type.Int regenv))), regenv)
and alloc_exp_if dest cont regenv exp constr e1 e2 pos_start pos_end = (* ifのレジスタ割り当て (caml2html: regalloc_if) *)
  let (e1', regenv1) = alloc_t dest cont regenv e1 in
  let (e2', regenv2) = alloc_t dest cont regenv e2 in
  let regenv' = (* 両方に共通のレジスタ変数だけ利用 *)
    List.fold_left
      (fun regenv' x ->
        try
          if is_reg x then regenv' else
          let r1 = M.find x regenv1 in
          let r2 = M.find x regenv2 in
          if r1 <> r2 then regenv' else
          M.add x r1 regenv'
        with Not_found -> regenv')
      M.empty
      (fv cont) in
  (List.fold_left
     (fun e x ->
       if x = fst dest || not (M.mem x regenv) || M.mem x regenv' then e else
       seq(Loc(Save(M.find x regenv, x), pos_start, pos_end), e)) (* そうでない変数は分岐直前にセーブ *)
     (Ans(Loc((constr e1' e2'), pos_start, pos_end)))
     (fv cont),
   regenv')
and alloc_exp_call dest cont regenv exp constr ys zs pos_start pos_end = (* 関数呼び出しのレジスタ割り当て (caml2html: regalloc_call) *)
  (List.fold_left
     (fun e x ->
       if x = fst dest || not (M.mem x regenv) then e else
       seq(Loc(Save(M.find x regenv, x), pos_start, pos_end), e))
     (Ans(Loc((constr
            (List.map (fun y -> find y Type.Int regenv) ys)
            (List.map (fun z -> find z Type.Float regenv) zs)), pos_start, pos_end)))
     (fv cont),
   M.empty)

let alloc_fun { name = Id.L(x); args = ys; fargs = zs; body = e; ret = t } = (* 関数のレジスタ割り当て (caml2html: regalloc_h) *)
  let regenv = M.add x reg_cl M.empty in
  let (i, arg_regs, regenv) =
    List.fold_left
      (fun (i, arg_regs, regenv) y ->
        let r = regs.(i) in
        (i + 1,
         arg_regs @ [r],
         (assert (not (is_reg y));
          M.add y r regenv)))
      (0, [], regenv)
      ys in
  let (d, farg_regs, regenv) =
    List.fold_left
      (fun (d, farg_regs, regenv) z ->
        let fr = fregs.(d) in
        (d + 1,
         farg_regs @ [fr],
         (assert (not (is_reg z));
          M.add z fr regenv)))
      (0, [], regenv)
      zs in
  let a =
    match t with
    | Type.Unit -> Id.gentmp Type.Unit
    | Type.Float -> fregs.(0)
    | _ -> regs.(0) in
  let (e', regenv') = alloc_t (a, t) (Ans(Loc(Mr(a), Lexing.dummy_pos, Lexing.dummy_pos))) regenv e in
  { name = Id.L(x); args = arg_regs; fargs = farg_regs; body = e'; ret = t }

let f (Prog(data, fundefs, e)) = (* プログラム全体のレジスタ割り当て (caml2html: regalloc_f) *)
  Format.eprintf "register allocation: may take some time (up to a few minutes, depending on the size of functions)@.";
  let fundefs' = List.map alloc_fun fundefs in
  let e', regenv' = alloc_t (Id.gentmp Type.Unit, Type.Unit) (Ans(Loc(Nop, Lexing.dummy_pos, Lexing.dummy_pos))) M.empty e in
  Prog(data, fundefs', e')
