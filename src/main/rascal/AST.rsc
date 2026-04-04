module AST

data Module =
  verilangModule(str name, list[str] usings, list[Def] defs);

data Def =
    spaceDef     (str name, list[str] parent)
  | operatorDef  (str name, str domain, list[str] chain, list[Attribute] attr)
  | variableDef  (list[VarDecl] decls)
  | ruleDef      (str op1, str p1, str p2, str op2, str p3)
  | expressionDef(LogExpr expr);

data Attribute =
  attribute(str key, list[Domain] val);

data Domain =
    domainName(str name)
  | domainNum (str number)
  | domainBool(bool b);

data VarDecl =
  varDecl(str varName, Domain varType);

data LogExpr =
    quantified(Quantifier q)
  | binary    (LogExpr left, BinOp op, LogExpr right)
  | atom      (str name);

data BinOp =
    andOp()
  | orOp()
  | eqOp()
  | impOp()
  | nameOp(str name);

data Quantifier =
    forallQ(str var, str domain, LogExpr body)
  | existsQ(str var, str domain, LogExpr body);