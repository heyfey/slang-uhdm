# Pass 776 (r11u776repro): a package function's return types its callee's omitted default; a parenthesized call is a call

Implementer pass of the probe-set census. Direction everywhere: LHS, `-`, golden = Surelog v1.96; RHS, `+` = ours.
Base: the local commit "head 7428775416 plus pass 773 as verified" (= pushed head a28153f7a5's sources); base binary
= the landing build of pass 773. No independent verifier has run yet (the campaign's verifier follows).

## 0. Census of the 545 NOT_EQUAL probe cases (results/golden_probe.csv, base binary, census.py's reduction)

Every case read NOT_EQUAL again on the base binary; 123 heads. Key: (golden kind, our kind, first field one side
has, side). The full table is `census.tsv` beside this README (one row per head: count, key, pass directories,
three examples); the ten largest:

| rank | cases | golden kind | ours | field | side | what golden does | one rule? |
|---|---|---|---|---|---|---|---|
| 1 | 76 | ref_typespec | none | under constant | golden-only | a constant typed in place by Surelog's evaluator: (a) about 30 struct assignment-pattern member constants typed by the member's typespec, (b) about 11 subroutine default values typed when a call leaves the formal out (this pass), (c) about 25 single shapes | no: three mechanisms |
| 2 | 70 | constant | constant | vpiDecompile | golden-only | different decompile text: about 14 extra packed dimensions on a type-parameter typedef (`rt_t [1:0] x`), about 12 parameter defaults written sized or with x/z digits, the rest mixed | no |
| 3 | 26 | hier_path | hier_path | vpiFullName | golden-only | the name of `h.idx[item::sget()]`: golden drops the class-scope call from the path name (r/v11u314 SC) | yes, pass 314's residue |
| 4 | 24 | constant | func_call | vpiDecompile | golden-only | golden folds a function call (constant evaluation of loops, selects) | no |
| 5 | 23 | constant | constant | vpiParent | golden-only | shared versus copied constants in conditional arms (r11u22, r11u23) | no |
| 6 | 21 | package | none | under design | golden-only | a package golden keeps in the design's list (v11u262 has 13) | probably |
| 7 | 20 | logic_typespec | int_typespec | UINT | golden-only | the parameter-override header of r11u427 XO | one shape |
| 8 | 19 | package | package | vpiTop | golden-only | static string / queue class members (r11u252, r11u253) | probably |
| 9 | 17 | constant | constant | vpiSize | golden-only | conditional-arm and override widths | no |
| 10 | 14 | constant | operation | vpiDecompile | golden-only | golden folds an xor of constants (v11u269, r11u27, v11u475) | possibly |

None of the ten is on the ground of passes 771, 774 or 775.

## 1. The head taken: 1(b), a default value typed by a call that leaves it out

Head 1(b) are the residues of § omittedDefaultTs607: pass 607 types a formal's literal default when an elaboration
or continuous expression calls the subroutine and leaves the formal out (Surelog's ExprEval::evalFunc appends the
trailing defaults and stamps the formal's typespec on each, UHDM templates/ExprEval.cpp `evalFunc`, the "set args"
loop). Its README left "a call from an evaluated body" (d10) as an abstention. The census cases of 1(b) are two
other mechanisms, both now laws:

### § pkgBodyReturnDefaultTs776 (switch R11U776_PKGRETDEFAULT_OFF)

Site: `OmitDefaultScan607::handle(const SubroutineSymbol&)` in src/TaskFuncEmit.cpp (the scan of § omittedDefaultTs607;
the stamp is 607's, in the TopPackages listing of the callee's package).

Rule in golden's terms: in the parse-mode database (`-parse`), a function of a PACKAGE whose body has a return
statement as a top-level statement types, in the TopPackages listing, the literal default of every formal that a
positional call in the returned expression leaves out. The package function need not be called (d17, m01). The
operands around the call do not gate it (d42 `f(x) + x`, d43 `x ? f(x) : 0`, E: concatenation, cast, unary, select
index, system call, comparison, replication, member select: all typed).

Decoded from Surelog: CompilePackage.cpp:216 compiles a package function with the package's `reduce` (Reduce::Yes
for the elaborated package); compileFunction passes it to each top-level statement of the body
(CompileStmt.cpp:2942 and 2988), and the return statement passes it to compileExpression (CompileStmt.cpp:864):
reducing the returned expression evaluates each call (evalFunc), which types the appended defaults in place. A
written begin-end (CompileStmt.cpp:359), an if (1481), a case condition (1606) and an assignment (1003) compile with
Reduce::No: their calls stay unevaluated and the default bare. A module function, a class method and a $unit
function are compiled with Reduce::No. In the elaborated mode (`-elabuhdm`) the UHDM elaborator and UhdmAdjuster
evaluate the body on both sides (ours runs the same UHDM code): every cell of the grid reads the same verdict there
as on the base or better.

Clauses (`CLAUSES`; pairs differ in the property alone):

| clause | golden typed | golden bare |
|---|---|---|
| a positional call leaves a trailing formal out | D/d01 `return f(x)` | D/d02 `return f(x, 5)` |
| the return is a top-level statement of the body | D/d01 | D/d24 `begin return f(x); end` |
| a return statement, not an if | D/d01 | D/d19 `if (x > 0) return f(x); return 0;` |
| the returned expression, not an assignment | D/d33 `x = x + 1; return f(x);` | D/d21 `t = f(x); return t;` |
| the function's scope is a package | M/m01 `package p; f; c; endpackage` | M/m02 `module p; f; c; endmodule` |
| a subroutine of the package itself | D/d17 | H/h01 a class method in the package |
| a named argument list abstains (607's clause) | D/d01 | D/d30 `f(.a(x))` (residue: first difference elsewhere) |
| a callee named with its package is reached | D/d39 `return q::f(x)` | D/d02 |
| abstention: a callee reached through an import | | H/h06 (`import q::*`), H/h07 (`import q::f`): golden types the IMPORTING package's copy of f (`p::f::b`), not q's; the law abstains (residues) |

More cells (all STRICT_EQUAL on the pass binary): d26 `f(x) + 1`, d27 and d34 a declaration before the return, d29
`f(x, 5)` with a third defaulted formal, d40 two defaults, d47 static functions, d23 the package function called
from a continuous assignment, h02 the package imported by the module, h04 a string default, h05 a vector default,
h09 a negated default (golden bare: an operation default is not typed, as 607), d25 if-else, d28 a case condition,
d32 a begin with two statements, d35 a declaration initializer, d36 and d20 task bodies, d41 a `void'` call statement:
bare in golden and ours.

Coverage: of the 30 parse-mode cells where golden types a package-return default, the law reproduces 28; the two
others are the import residues h06 and h07.

### § parenCallReadsAsCall776 (switch R11U776_PARENCALL_OFF)

Site: `OmitDefaultScan607::handle(const CallExpression&)`. slang keeps a parenthesized call's syntax (`(f(a))`, also
the operand of a cast `int'(f(x))`) as the call's syntax node, which 607's scan read as "a call spelled another way"
and abstained. Surelog's evaluator sees the same func_call: golden types the default as for the bare call. The law
unwraps parentheses before reading the argument list, in every context of the scan (607's contexts and the package
return above).

| clause | golden typed | golden bare |
|---|---|---|
| a parenthesized call in a continuous assignment | P/p01 `(f(a)) + 1` | P/p02 `(f(a, 5)) + 1` |
| a parenthesized call in a package return | E/e09 `return (f(x))` | E/e10 `return (f(x, 5))` |

More: P/p03 `assign z = (f(a))`, P/p04 a cast, P/p05 in a three-iteration generate-for, P/p06 in a generate-if
(sized default `4'd2`), E/e02 a cast in a package return: all STRICT_EQUAL.

## 2. Grid and evidence

Cells: tests/probe/r11u776repro/cases/{D,E,H,M,P} (STRICT_EQUAL on the pass binary, LAW files), residues
tools/probe/r11u776repro/cases/{D,H}. Every cell in both modes, base binary against pass binary against golden:

- parse mode: 31 cells move CMP_FAIL to STRICT_EQUAL, every other cell keeps the base's bytes; no cell moves away.
- elaborated mode: d42, d43, e01, e07, p03, p06 move CMP_FAIL to STRICT_EQUAL; every other cell keeps its verdict.
- Surelog logs free of `ERR:` and `SNT:`; slang rejects one draft cell (a package calling a $unit function), which was
  removed.
- Switch identity: with `R11U776_OFF=1` the pass binary writes the base's bytes on all 144 cell-modes (72 cells, both
  modes) of the grid; 0 differ.
- Objects neither golden nor the base has: 0 (the law adds a ref_typespec only where golden has one at the same
  place; every converted cell is STRICT_EQUAL, and the residues move toward golden in dump lines).

## 3. Census cases converted (prun on the pass binary; the gate's CONVERSION lines are the measure)

r10buvm8repro v21_s1, v21_s2, v5b8; r11u300repro RX/h02_onedefault; v11u300repro VB/vb18_default_used; v11u504repro
VK/k35_default_used, VN/n13_positional_default; v11u477repro VP/vp05 (`(f(a)) + 1`, § parenCallReadsAsCall776),
VP/vp08 (`return (f(a))`, both laws). Head 1(b)'s other cases stay: r11u153verify fa/g04_default_arg (an enum-name
default, a ref_obj) and r11u162verify uag/u02_union_default_arg (a $unit function) — 607's abstentions.

## 4. Residues

- D/d11, D/d30: a named call: golden types an INT:0 placeholder, not the default (607's residue).
- D/d12: a parameter-name default (STRICT_NOTEQUAL line, unchanged).
- D/d22: a module function called from a continuous assignment, its body's call (607's "evaluated body" d10).
- D/d38 `return g(f(x))`: f's default typed now; golden also types the nested func_call actual with g's formal
  typespec (a second object, not written here).
- D/d44 `return 1 ? f(x) : 0`: golden folds the conditional.
- D/d48 `f(x, , 5)`: the empty slot's placeholder (607's residue).
- H/h06, H/h07: the callee reached through an import (above).
- H/h08 `b = '1` into `logic [7:0]`: typed now; golden also widens the constant to 8 bits (vpiSize 8,
  pass 601's ground).

## 5. Next heads (not taken here)

- 1(a), about 30 cases: struct assignment-pattern member constants typed by the member's typespec (minimal cell
  r11u146repro grid/hp/g7_genblock_ctl: `localparam s_t PS = '{x: 8'd1};` in a module, golden types the `8'd1`
  with member x's logic_typespec). Several earlier passes (268, 289, 163v) left it; it needs a pass of its own.
- head 3, 26 cases: the class-scope call inside a hier_path select (pass 314's residues, cell
  r11u314repro SC/sc01_rv).
- head 7, 20 cases: r11u427 XO's override header.

## 6. Gate

One gate on the frozen final binary, stages probe, surelog, uhdm2rtlil, svtests (exit 0):

- probe: regressions=0 conversions=9 changes=0 only-fresh=116 (the nine census cases of section 3, exactly as
  predicted; the fresh rows are pass 773's 54 cases and this pass's 62).
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=125 changes=0: the base's 125 UVM rows of pass 773 (every sv-tests row reads the
  status of the base's control sweep).

Content scan against the base's control sweep: 71 rows moved, the nine probe conversions and this pass's 62 new
cases; no suite row and no other probe case moved.
