exception TyErr of Syntax.node * string
val extenv : Type.t M.t ref
val f : Syntax.node -> Syntax.node
