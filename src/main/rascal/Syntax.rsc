module Syntax

layout Layout = WhitespaceAndComment* !>> [\ \t\n\r];
lexical WhitespaceAndComment = [\ \t\n\r];

start syntax Module =
  verilangModule:
    "defmodule" Name name
    ("using" Name)*
    (SpaceDef | OperatorDef | VariableDef | RuleDef | ExpressionDef)*
    "end";

syntax SpaceDef =
  spaceDef: "defspace" Name name ("\<" Name parent)? "end";

syntax OperatorDef =
  operatorDef:
    "defoperator" Name name
    ":" Name domain
    ArrowChain chain
    Attribute? attr
    "end";

syntax ArrowChain =
  arrowChain: ("-\>" Name)+;

syntax Attribute =
  attribute: "[" Name key (":" Domain val)? "]";

syntax Domain =
    domainName : Name
  | domainNum  : Number
  | domainBool : Boolean;


syntax VariableDef =
  variableDef: "defvar" {VarDecl ","}+ decls "end";

syntax VarDecl =
  varDecl: Name varName ":" Domain varType;

syntax RuleDef =
  ruleDef:
    "defrule"
    "(" Name op1 Name p1 Name p2 ")"
    "-\>"
    "(" Name op2 Name p3 ")"
    "end";

syntax ExpressionDef =
  expressionDef: "defexpression" LogExpr expr "end";

syntax LogExpr =
    quantified: "(" Quantifier q ")"
  | binary    : "(" LogExpr left BinOp op LogExpr right ")"
  | atom      : Name n;

syntax BinOp =
    andOp : "and"
  | orOp  : "or"
  | eqOp  : "="
  | impOp : "=\>"
  | nameOp: Name;

syntax Quantifier =
    forallQ: "forall" Name var "in" Name domain "." LogExpr body
  | existsQ: "exists" Name var "in" Name domain "." LogExpr body;

  keyword Reserved =
  "defmodule" | "using"          | "defspace"        |
  "defoperator"| "defexpression" | "defrule"          |
  "defvar"    | "end"            |
  "forall"    | "exists"         |
  "in"        | "and"            | "or"               |
  "true"      | "false"          ;

lexical Name = [a-zA-Z][a-zA-Z0-9\-]* !>> [a-zA-Z0-9\-] \ Reserved;
lexical Digit = [0-9];
lexical Number = [0-9]+ ("." [0-9]+)? !>> [0-9];
syntax Boolean = boolTrue: "true" | boolFalse: "false";