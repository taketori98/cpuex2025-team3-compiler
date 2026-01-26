open KNormal
open Type

module IdxMap = Map.Make
    (struct
      type t = int
      let compare = compare
    end)

(* 展開する引数の上限 *)
let max_expand_args = 5

let make_knode_base expr pos_start pos_end = Loc(expr, pos_start, pos_end)
let get_kexpr node =
    match node with
    | Loc(e, _, _) -> e

let rec arg_wrapper env subst app_idx = function
    | Loc(e, pos_start, pos_end) ->
        let (e', new_subst) = arg_flatter env subst app_idx pos_start pos_end e in
        (Loc(e', pos_start, pos_end), new_subst)
(* env: () *)
and arg_flatter env subst app_idx pos_start pos_end expr =
  let make_knode expr = make_knode_base expr pos_start pos_end in
  match expr with
  | IfEq (x, y, e1, e2) ->
    let (new_subnode1, subst1) = arg_wrapper env subst app_idx e1 in
    let (new_subnode2, subst2) = arg_wrapper env subst1 app_idx e2 in
    let new_expr = IfEq(x, y, new_subnode1, new_subnode2) in
    (new_expr, subst2)
  | IfLE (x, y, e1, e2) ->
    let (new_subnode1, subst1) = arg_wrapper env subst app_idx e1 in
    let (new_subnode2, subst2) = arg_wrapper env subst1 app_idx e2 in
    let new_expr = IfLE(x, y, new_subnode1, new_subnode2) in
    (new_expr, subst2)
  | Let((x, t), e1, e2) ->
    let (new_e1, subst1) = arg_wrapper env subst app_idx e1 in
    let (new_e2, subst2) = arg_wrapper env subst1 app_idx e2 in
    (Let((x, t), new_e1, new_e2), subst2)
  | LetRec({ name = (x, t); args = yts; body = e1 }, e2) ->
    let new_env = M.add_list yts env in
    let (new_e1, new_subst) = arg_wrapper new_env subst app_idx e1 in
    (* ここでargsの置換作業・xの型の更新 *)
    (* app_idxをつくる。yargsの各キーについてnew_substにあるかチェック、あるやつのインデックスだけ *)
    (* todo: これとargsの置換作業を統合 *)
    let (new_args, current_app_idx, new_e1') =
      List.fold_right
        (fun (i, id, y_t) (args_acc, idx_map, e1_acc) ->
          match M.find_opt id new_subst with
          | Some list ->
            let Tuple(y_ts) = y_t in
            let tuple_content = make_knode (Tuple (List.map (fun (x, _) -> x) list)) in
            (list @ args_acc, IdxMap.add i y_ts idx_map, make_knode (Let((id, y_t), tuple_content, e1_acc)))
          | None ->
            ((id, y_t) :: args_acc, idx_map, e1_acc))
        (List.mapi (fun i (id, y_t) -> (i, id, y_t)) yts)
        ([], IdxMap.empty, new_e1)
    in
    let Fun(_, old_x_t2) = t in
    let new_x_t = Fun ((List.map (fun (_, t) -> t) new_args), old_x_t2) in
    let new_app_idx = M.add x current_app_idx app_idx in
    let (new_e2, _) = arg_wrapper new_env new_subst new_app_idx e2 in
    (LetRec({ name = (x, new_x_t); args = new_args; body = new_e1' }, new_e2), new_subst)
    (* yts: (x, t) list *)
    (* e1に対してとりあえず何について変換したかの情報をもらってくる *)
    (* e2についてはf (1, 2)をf 1 2のように変換 *)
    (* f aとなっていた場合どうするか? let (tmp1, tmp2) = aを挟むしか無いかも *)
  | LetTuple(xts, y, e) ->
      (match (M.find_opt y env, List.length xts) with
      | Some _, z when z <= max_expand_args ->
        (match M.find_opt y subst with
        | Some list ->
          (* xts: [(x, t); (y, t)] *)
          (* Let((x, t), list[0], Let((y, t), list[1]))というように展開 *)
          let new_node =
            List.fold_right2
            (fun (x, t) target acc -> make_knode (Let((x, t), make_knode (Var(fst target)), acc)))
            xts list e
          in (get_kexpr new_node, subst)
        | None ->
          (* 保守的にletを挿入した後gentmp *)
          (* 最後にsubstを更新 *)
          let target =
            List.map (fun (_, t) -> (Id.gentmp t, t)) xts
          in
          let new_subst = M.add y target subst in
          let new_node =
            List.fold_right2
            (fun (x, t) target acc -> make_knode (Let((x, t), make_knode (Var(fst target)), acc)))
            xts target e
          in (get_kexpr new_node, new_subst)
        )
      | _, _ ->
        let (new_subnode, _) = arg_wrapper env subst app_idx e in
        let new_expr = LetTuple(xts, y, new_subnode) in
        (new_expr, subst)
      )
      (*
      引数たちの中にyと一致するものがあるかを見る
      もしあったらxtsの数だけId.gentmpする(yに対応するtはytsから取得可能)
      保守的にlet y = (つくったタプルたち)を入れておく?(これはemitで消される)
        let xts1 = y1 in xts2 = y2 inというように
       *)
       (* あとは関数適用のケースをかく *)
  | App (x, ys) as old_expr ->
    (match (M.find_opt x app_idx) with
    | Some idxmap ->
      (* 0: [int, int]のようになっているはず *)
      (* appの定義から必ずysは変数列だった *)
      (* まず見るべきidをとってくる? *)
      (* find_optして型情報を取得してまずgentmpする必要があるかも *)
      let ys_with_ty_info = List.mapi (fun i id -> (id, IdxMap.find_opt i idxmap)) ys in
      (* Some [int, int]かNone *)
      (* (gentmp, ty)の組をつくる、該当なしはNoneのまま *)
      (* そしたらlet (つくた組) = (当該id) in ...とする *)
      (* 最後はysたちについてSomeのものたちだけつくった組でflattern *)
      let newargs = List.map (fun (id, value) ->
        (match value with
        | Some list -> (id, Some(List.map(fun ty -> (Id.gentmp ty, ty)) list))
        | None -> (id, None)
        )
      ) ys_with_ty_info
      in
      let appargs =
        List.fold_right
        (fun (id, value) acc ->
          (match value with
          | Some list -> (List.map(fun (xid, _) -> xid) list) @ acc
          | None -> id :: acc))
        newargs []
      in
      let appexpr = App(x, appargs) in
      let new_expr =
        List.fold_right
        (fun (id, value) acc ->
          (match value with
          | Some list -> LetTuple(list, id, make_knode acc)
          | None -> acc)
          )
          newargs appexpr
      in
      (new_expr, subst)
    | None -> (old_expr, subst))
  | e -> (e, subst)

let f = fun e -> fst (arg_wrapper M.empty M.empty M.empty e)

(*
    環境としてfのyargsの情報たちをもっておく
    変換したら(y: [(xx, t); (yy, t)])のようにsubstをつくる。もとのyは[t1, t2]
    二度目以降はsubstに登録があればそれを用いる
    xの型情報を修正。listで管理されているので、yargsについて対応表に登録があるものを登録する
    ([a; b; y]なら[a; b; xx; yy]のように)
    →それをもとに(タプルで合成して)xの型情報を再構成
    →このときに変更があった部分のidxをとってくる
    呼び出すときはfに一致するappを探す
    →f (1,2) 3のときはidx=0が登録されていたとして[[1;2];3]->[1;2;3]
    f aの場合はlet (tmp1, tmp2) = a in ...とする。app_idxは(0: [int, int])というように
*)

(*
let rec f x = x + 1 in
(let rec g x = f x + 2 in
f 2)
*)

(*
let rec f x =
  let rec g y =
    x + y
  in g 2
in f 1
*)