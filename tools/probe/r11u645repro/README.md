# Pass 645 (r11u645repro): a name where golden holds its value, and a value where golden holds the name

Implementer pass, base 553e908d0 (slang v12.2, Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4). No independent verifier has run on this pass yet.
Direction in every diff below: `<` golden (Surelog), `>` ours.

## Table by cause

| test | what differs first | where | view | cause | taken |
|---|---|---|---|---|---|
| LetNoPortList (s, /d /t) | golden `ref_obj A` bound to an implicit `logic_net`, ours the let's value | a port-less `let` read without parentheses in a continuous assignment | both | Surelog expands a let only at a call; a bare name is an unresolved reference (L) | yes: bareLetReadIsName645 |
| packed_struct_array_inner_range_slice (u, /d /t) | golden the parameter's folded constant, ours `ref_obj` | a localparam as a part-select bound on the LEFT side after an element select, `o[i][E:W] = ..`, in a loop-generate body | both | the fold the base applies to the same bound on the right side and to `o[E:W]` stops at the flattened var_select (G) | yes: lhsElemPartSelBoundFold645 |
| PatternIndexKeyArray (s, /d /t) | golden constants, ours `ref_obj` | enum labels and parameters as values of an assignment pattern in an elaborated variable initializer | elab | golden reduces the operands of the pattern (enum: INT size 64 unparented; int array: size 32; parameter: UINT with an unlocated int_typespec; logic enum: BIN) (P) | no: twelve cells (cases/P, q01..q12) show four encodings that depend on the member type, the label type and the index key; the rule is not closed on pairs in this pass |
| yosys_issue_4318_package_param_cross_ref (u, /d /t) | golden `UINT:5` size 32, ours `ref_obj` bound to the parameter's value | a qualified package parameter `a::C` read in a PACKAGE function body | both | a module function's body already folds the same read (y05 equal), a package function's does not (Y: y01, y03, y04, y06, y07 differ; y02, y05, y08 control); the row has two more differences (the folded call's typespec 9:12 against ours 6:14, `b = test2::test2()` INT/7 against UINT/9) | no: three causes in one row, the first needs the package-function fold window and the int_typespec order of the package listing (y01 also differs in listing order); left for a pass on package-function folds |
| func_struct_array_member_cond_write (u, /d /t) | golden `ref_obj`, ours constant | a packed range `NumPart-1` over a user-typed element kept as an operation; struct_var against logic_var (264 diff lines) | both | the cause K named by pass 631 | no: long tail behind the first difference, other ground |
| unit_scope_param_slice (u, /d /t) | golden `ref_obj ZERO_BITS` / `RO_BITS`, ours their values with a typespec named after the select | `$unit` parameters as base and width of an indexed part-select in an `if` generate block's continuous assignment (204 diff lines) | elab | the fold is unswitched base code: with all 3098 law switches set it still folds (cases/U: u01, u02, u06, u08, u09 differ; u03 module localparams, u04 module scope, u05 loop generate, u07 bit select are equal) | no: no landed law owns the fold to put a boundary on; golden's whole-rhs u02 also reduces, so the rule needs the gen-if reducer's split |

## Laws

### § bareLetReadIsName645 (R11U645_BARELET_OFF)

Sites: `src/ExprEmit.cpp` (`bareLetRead645`, and the intercept in
`emitExpr` before the cast-pattern law of pass 639), `src/ModuleEmit.cpp`
(`emitContAssigns`: the shared cell for a whole read, the unreduced clone of
an operation over the read, and the kept function call whose body returns
the read; the visitor `BareLetFind645`).

Golden's rule: a port-less `let` (or a let whose formals all have defaults)
read WITHOUT parentheses is a name Surelog does not resolve. Surelog expands a
let only at a call, so the read is a reference:
- in module-scope code (a continuous assignment, a process, a function body,
  a variable's initializer) it binds the netlist's implicit wire
  `logic_net <module>.<name>` (vpiNetType 1, no file, located at the first
  read, one per name, listed by the definition view only);
- in another let's body it is unbound and named under that let;
- in a generate block it is unbound;
- in the elaborated view, a cell whose right side is the whole read is shared
  with the definition's; an operation over the read is cloned unreduced; a
  function whose body returns the read is kept as a call.

slang expands the read in place: the expression is the let's body, with the
identifier as its syntax (`bareLetRead645` recognises that: an
IdentifierName syntax whose range differs from the expression's and lies in
the let's body).

Abstains: a port actual (l12), a let declared in a package (l20) or an
interface (l21), and in the elaborated view a right side that expands a let
with formals (l14).

### § lhsElemPartSelBoundFold645 (R11U645_LHSELEMPS_OFF)

Site: `src/ExprEmit.cpp`, the loop-generate parameter fold of pass 622's
left-side reach (`lhsVsPs645`).

Golden's rule: on the left side of a loop-generate body's continuous
assignment, a parameter read as a part-select bound after an element select
(`o[i][E:W] = ..`) folds to the parameter's clone parented at its
param_assign, as the same bound does on the right side (`.. = m[i][E:W]`)
and as a left-side part-select without an element select (`o[E:W]`) does.
At module scope and in a nested loop golden keeps the reference (the window
flags the base uses for the right side). A genvar bound is not a parameter.

Abstains as the other left-side reaches of pass 622 do: an untyped parameter
of a child instance (g09), a bound inside an operation (g08), an indexed
part-select (g07, the base's definition view lacks the left side) and an
`if` generate block (g04).

Clauses and pairs: `CLAUSES`.

## Grid coverage

Grids `cases/L` (24 cells) and `cases/G` (26 cells), both modes, the
pristine binary against the final one, every cell judged by idnew and the
parent comparator. Grids `cases/Y`, `cases/U`, `cases/P` measure the causes
not taken (pristine only).

| mode | cells | golden differs from the base | final binary equal | converted | new object |
|---|---|---|---|---|---|
| default | 50 | 32 | 39 | 21 | 0 |
| --elabuhdm | 50 | 32 | 40 | 22 | 0 (see below) |

No cell equal on the base leaves equal; no cell gains a record that differs
in parent. idnew prints in two elaborated cells, l10 and l22: the base
writes an unreachable copy of the generate block's cell (a cont_assign or
an always) with the let's value as a constant; the final binary writes the
same unreachable copy with the reference. The object count of the leftover
is the base's (one constant replaced by one reference): a named residue of
the base, not an object of the law. With R11U645_OFF, or both law switches
set, every cell's database is the pristine binary's bytes (both modes).

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary: exit 0; probe regressions=0 (35 new rows, all EQUAL); surelog
regressions=0, conversions LetNoPortList /d /t; uhdm2rtlil regressions=0,
conversions packed_struct_array_inner_range_slice /d /t. As predicted.
Content scan against the control of 553e908d0: 47 open-row pairs moved in
bytes (UVM tests, ibex, ApbSlave, Tnoc, prim_lfsr_perm); rerun on their own
command lines in this checkout, the pristine and the final binary write the
same bytes for all 47 (the checkout path only).

## Predicted movers

- surelog/default/LetNoPortList, surelog/testflags/LetNoPortList: to EQUAL.
- uhdm2rtlil/default/packed_struct_array_inner_range_slice,
  uhdm2rtlil/testflags/packed_struct_array_inner_range_slice: to EQUAL.
- probe: the new cases under tests/probe/r11u645repro (new rows, EQUAL).
- No other row: the only suite source with a port-less let is
  LetNoPortList; the left-side fold is new only for a parameter bound after
  an element select in a loop body.

## Residues

- L: l12/l13 (port actual), l14 and l19 (the base's let-formal residue: the
  let body's formal is written as a constant `x`), l20 (package let), l21
  (interface let).
- G: g04, g07, g08 (default mode), g09, g20.
