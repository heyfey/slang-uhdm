# v11u576 — verifier of pass 576 (§ xorCallArgReduces576, § pkgPatternCallArgTs576, § tdElemMultiDimTs576)

Base 1fa41faed (the pushed branch head: passes 569, 574, 575, 577, 578 landed after the implementer's
base 86d5b97e2). The implementer's patch applies without a conflict. Direction in every note: LHS / `-` /
golden = Surelog v1.92; RHS / `+` = ours. Drivers: `vgrid.sh` (golden once, then a pristine and a patched
binary per case: `PB`, `NB`, `EXTRA_ENV`), `ident.sh` (byte identity of two binaries on one case).
Acceptance rule applied (COMMON brief, "A law states a general rule of Surelog's output"): the judge is
golden. Every clause of a law is (B) a boundary golden shows on a minimal pair (two cases differing in that
property alone), (A) a named abstention (golden goes on applying the rule just outside; residue case kept),
or (N) not measured; an (N) clause that cannot be pinned keeps its law out. The grid is held-out: built from the
construct's axes (tools/probe/v11u576repro/cases OP XR PP TD), not from the target tests.

## Verdict per law

| law | verdict | why |
|---|---|---|
| § xorCallArgReduces576 (`R11U576_XORARG_OFF`) | **ACCEPT** | every clause (B); after it the older list equals the operators under which golden leaves a call bare (one golden cell per operator) |
| § pkgPatternCallArgTs576 (`R11U576_PKGPATARG_OFF`) | **ACCEPT-WITH-FIX** | it stamped a ref_obj naming a package parameter / enum constant, where golden stamps nothing (p07 p26 p27): § patArgConstAbstain576v (`R11V576_PATPARAM_OFF`); other boundaries (B) or (A) |
| § tdElemMultiDimTs576 (`R11U576_TDMULTIDIM_OFF`) | **ACCEPT-WITH-FIX** | its span cut was wider than golden (ports, struct members, function returns, `wire`, `var`: golden whole span, pristine right, law wrong): § tdElemMultiDimCutWriteNets576v (`R11V576_TDCUT_OFF`); it fired in generate blocks (golden: shared typedef / unsupported_typespec) and filled an orphan on package-scoped module nets: § tdElemMultiDimAbstain576v (`R11V576_TDGEN_OFF`, `R11V576_TDPKGNET_OFF`). Its two limits are now pinned on golden pairs (below) |

`R11U576_OFF=1` drops the pass, the verifier's fixes included (they narrow laws that are then off);
`R11V576_OFF=1` drops the four fixes and gives the implementer binary's bytes back.

## Law 1, § xorCallArgReduces576: clauses and golden evidence

| # | Surelog read (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp) | ours (ExprEmit.cpp, the § nonReduceOpArgBare201 walk) | class (golden) |
|---|---|---|---|
| 1 | `reduceExpr` on an operation reduces the operands only inside the operator's own arm of the switch (4382-5955), after the constant-operand test (4346-4380: every operand a constant, operation, call, select, hier_path, enum_var, or a ref_obj `getValue` resolves) | a call below an operator on the non-reducing list stays bare; any other operator is walked as reducing, and the constant-operand test is the existing § 201 / § 198 path (a net sibling `f(a) ^ b`, `a ^ f(a)`: bare, x01 ex09) | B: pair x02 `f(a) ^ K` (stamped) vs x01 `f(a) ^ b` (bare) |
| 2 | `case vpiBitXorOp:` (4638-4667) reduces both operands like `case vpiBitAndOp:` (4609-4636); reducing a user call is `evalFunc`, which stamps each actual it reduces with the formal's typespec (8427-8470). The arm arrived with UHDM 3a17780 (between v1.87 and v1.88), after pass 201's measure | `^` is removed from the list, so it takes `&`'s path | B: pair OP xnor1a vs xora, anda (the operator alone: bare vs stamped vs stamped) |
| 3 | no arm for vpiBitXnorOp (`~^`, `^~`), vpiCaseEqOp / NeqOp (`===`, `!==`), vpiWildEqOp / NeqOp (`==?`, `!=?`) | they stay on the list (bare) | B: one golden cell per operator, 3 shapes each (table below) |

The older list read on v1.92, one golden cell per operator, three shapes each (OP: `a` = `assign y = f(a) OP k`,
`b` = under a call root, `c` = always_comb):

| operator | v1.92 arm | golden / both binaries | list |
|---|---|---|---|
| `^` | 4638 | stamped: xora xorb wrong -> right, xorc right | removed (law 1) |
| `~^` `^~` `===` `!==` `==?` `!=?` | none | bare: 18 cells right on both | kept |
| reduction `^` `~^`, `<<<` `>>>` `<<`, `**` `%` `==`, `inside`, unary `-`, `&`, `?:` | 4971 4990 4485 4383 4486 5066 5010 4427 4869 4708 4609 5164 | 39 cells right on both | never listed |
| unary `+` | `case vpiPlusOp` (4510) reduces only `operands.size() == 2` | bare in golden; ours stamps in the ELABORATED listing (uplusa uplusb wrong on both) | gap (below) |
| `{<<{..}}` | none (vpiStreamLROp / RLOp) | bare in golden; ours stamps there too (streama streamb wrong on both) | gap (below) |

Gap: unary `+` and streaming are operators v1.92 does not reduce and § nonReduceOpArgBare201's list misses. A
verifier extension of the list did not change a byte (the § 201 walk never sees the unary / streaming operation
above the call in the elaborated listing: only § opCtxRefArgBare201 traces there), so it was taken out; the
stamp comes from another site. Residue cases tools/probe/v11u576repro/cases/OP uplusa uplusb streama streamb.

Coverage: of the 16 grid cells where golden stamps a call argument under `^` (OP xora xorb, XR x02-x08 x10 x12
x15 x18 x19 x21 x22), the law fires in 16 (14 reach EQUAL; x08 `$signed(f ^ 1)` STRICT_NOTEQUAL type and x10
`keep(f ^ 1) ^ 3` NOT_EQUAL differ elsewhere, closer). Of the cells where golden keeps `^`'s call bare (x01 net
sibling, x09 conditional above, x11 generate, x13 net declaration, x14 `f(a ^ b)`, x16 x17 `~^` around, x20
always_comb, xorc), 0 change verdict: cells where the law fires and golden does not stamp: 0.

## Law 2, § pkgPatternCallArgTs576: clauses and golden evidence

| # | Surelog read | ours | class (golden) |
|---|---|---|---|
| 1 | `compileAssignmentPattern` sets `Reduce::Yes` when the component is a Package (src/DesignCompile/CompileExpression.cpp:4680-4682) | `currentTf && pkgScopeInst`: a package subroutine body, in both package listings | B: pair PP p01 (package) vs p19 (`$unit`), p20 (interface), fa07 (module): stamped vs bare |
| 2 | ... or when an `instance` is given (4682-4684) | not modelled (p21, a pattern in a module cont-assign: golden stamps, ours not) | A |
| 3 | the element is compiled with that `reduce`; the user-call arm runs `EvalFunc` when `reduce == Yes` (4222-4260) | `callUnderPattern576`: the call is reached from a pattern element through operations, tagged patterns and calls | B: pair fa01 (`return '{.., f(c)}`) vs fa04 (`return f(c)`): stamped vs bare |
| 4 | a conditional element is compiled with the same `reduce` | the walk stops at `?:` (p09: golden stamps in one listing, ours none) | A |
| 5 | `evalFunc` returns at once when `getTaskFunc` misses; a callee declared later in the same package is not yet registered | `linked4 && calleeDeclFirst8v` (§ pkgRetCalleeDeclaredFirst8v's decode); p25 later callee bare in golden | B: pair p01 vs p25 (declaration order alone) |
| 6 | `evalFunc` stamps the object `reduceExpr` returns for each actual (ExprEval.cpp:8441-8470): a ref_obj with no value is returned as itself | `refArg && ref_obj` | B on the ref_obj side (p01); the other kinds row 7 |
| 7 | the same stamp lands on a part select (p04), an operation (p06), a concatenation (p15), a local variable's ref_obj (p14), a nested call (p10) | abstains on every actual but a formal's ref_obj | A |
| 8 | a ref_obj naming a parameter or an enum constant: `reduceExpr` returns its VALUE (getValue), so the stamp lands on that value and the written ref_obj stays bare; with every actual known the call folds (p07: a BIN constant) | implementer: stamped (p07 p26 p27, wrong on both binaries, the law adding an object golden has not) | **fixed: § patArgConstAbstain576v, `R11V576_PATPARAM_OFF`** B: pair p01 (actual a formal: stamped) vs p07 (a package localparam: bare, call folded) |

Coverage: of the 20 grid cells where golden stamps an actual inside a package pattern (p01 p02 p03 p04 p06 p08
p09 p10 p12 p13 p14 p15 p17 p18 p22 p23 p24 p26 p27, fa*), the law fires in 14 (p01 p02 p03 p08 p12 p13 p17 p18
p22 p23 EQUAL; p10 p24 p26 p27 closer); it misses p04 p06 p09 p14 p15 and p10's outer actual (A, above). Cells where the law fires and golden does
not stamp: 3 on the implementer's binary (p07 p26 p27), 0 after the fix.

## Law 3, § tdElemMultiDimTs576: clauses and golden evidence

Cases tests/probe/v11u576repro/cases/TD (gate) and tools/probe/v11u576repro/cases/TD (residues).

| # | clause of ours | golden evidence | class |
|---|---|---|---|
| 1 | two or more packed dims over a typedef whose typespec is a logic_typespec: an anonymous logic_typespec, Elem -> the typedef, Ranges = every written dim | k2var k3var (2 and 3 dims) equal; k1var (one dim: the older path) | B (Surelog read: CompileType.cpp:2149-2166) |
| 2 | a bit typedef abstains | k2bit (`typedef bit [7:0]`: golden a packed_array_typespec) vs k2var | B |
| 3 | struct / enum element: another path | s2var en2var equal on both, untouched | B |
| 4 | the elaborated Elem points at a per-use NAMED alias clone only when the element typedef is written with a keyword type | pair k2var (`typedef logic [7:0] e_t`: golden has the Typedef_alias clone) vs tp2var (`typedef T e_t`, T a type parameter defaulting to `logic [7:0]`: golden no clone, Elem -> e_t itself) | B |
| 4a | an element typedef written over another typedef (`typedef w_t [1:0] e_t`) keeps the shared object | golden clones the INNER typedef `w_t` there (c2var, td01): the law does not reproduce it | A (residue c2var td01 td04-td07) |
| 5 | the span END moved to the first dim (implementer: every declaration but a typedef) | **wider than golden**: pairs k2var (cut) vs k2varkw (`var` alone: whole), k2wirenoinit (`wire` alone: whole), k2portnonansi (a non-ANSI port alone: whole), k2tdtarget (a typedef target: whole), k2member (a struct member: whole), k2func (a function return: whole); k2ifc (interface body: cut) | fixed: § tdElemMultiDimCutWriteNets576v, now B (Surelog read: UhdmWriter.cpp:873-886, writeNets' end-only populate; compileTypespec spans to the last dim, CompileType.cpp:2190-2200) |
| 6 | generate block | **wider**: pair k2var vs k2gen (the same declaration inside `if (1) begin : g`: golden an unsupported_typespec), k2genfor (a for-generate `wire`: the shared typedef) | fixed: § tdElemMultiDimAbstain576v `R11V576_TDGEN_OFF`, B |
| 7 | a module-level net / variable with a package-SCOPED element typedef | **wider (unreachable)**: pair pki2var (`import tk::*; e_t [..][..] v`: the law's form, equal) vs pk2var (`tk::e_t [..][..] v`: golden's object span-less; ours re-pointed at the shared typedef by § pkgTdPackedDimsDefNetShares290, so the law's object was orphaned) | fixed: `R11V576_TDPKGNET_OFF`, B |
| 8 | the per-use clone's Instance = the typedef's | u2var ($unit: golden Instance = the design, ours none through the older $unit branch) | A (residue) |

Coverage: of the 29 grid cells where golden writes the anonymous Elem + Ranges form (k2var k3var k2reg k2revdims
k2signed k2twodecl k2parambounds pki2var td03 k2port k2ifcport k2portmod k2portnonansi pk2func pk2port k2func
k2member k2wire k2wirenoinit k2varkw k2varinit k2expr k2ifc k2tdtarget k2twoinst tp2var c2var u2var td01) the law
fires in 29 (9 reach EQUAL, 4 STRICT_NOTEQUAL, the rest closer; their remaining differences are listed under
Residues). Cells where the law fires and golden has no such object: 0 reachable after the fixes (k2gen k2genfor
pk2var pk2wire and the r11u290 / v11u290 / LogicTypespec rows now keep pristine's bytes); k2twoinst's second
instance still gets an unreferenced elaborated typespec (golden there: a packed_array_var typed by the shared
typedef; the listed objects are pristine's).

Law 3 attack grid (39 held-out TD cells): right -> right 4, wrong -> right 8, wrong -> wrong 27, **right -> wrong
0** (on the implementer's binary also 0 by verdict, but 6 cells lost a span field pristine had right: fixed).

## The EQUAL rows that "change bytes in an object nothing reaches"

None of them is EQUAL in the baselines (LogicTypespec d/t CMP_NOTEQUAL; r11u290 T t01 t08 t16 t25 t26 and
v11u290 VT vt01 vt02 vt08 vt17 NOT_EQUAL). The object is law 3's: the def-view net typespec makeTypespec builds
twice for `pkg::t [1:0][7:0] x` (a bare dim-less logic_typespec on the pristine binary, the Elem + Ranges +
cut-span form on the implementer's), which § pkgTdPackedDimsDefNetShares290 then replaces by the package's shared
typedef: unreachable (uhdm-dump --stats on pk2var: +8 constant, +4 range, +2 ref_typespec; dumps identical).
Golden has no such object. With `R11V576_TDPKGNET_OFF` unset the verified binary writes pristine's bytes on all of them.

## Attack grid (verified binary against the pristine binary; golden v1.92)

Laws 1 and 2: OP 63 cells, XR 22, PP 27 (p11 is illegal SystemVerilog, a task call in a function: rejected by
slang on both, not counted): 111 cells.

| pristine \ verified | right | wrong |
|---|---|---|
| right | 68 | **0** |
| wrong | 24 | 19 |

Wrong to wrong: XR x08 (STRICT type) x10; PP p04 (STRICT type) p05 p06 p07 p09 p10 p14 p15 p16 p21 p24 p26 p27 (residues above,
p10 p24 p26 p27 closer); OP uplusa uplusb streama streamb (the gap above). Implementer's grid reproduced on the
verified binary: EX ex01 ex05 ex07 ex10 ex11 ex14 ex16 ex17 and FA fa01 fa02 fa03 fa06 fa08 fa10 wrong -> right,
controls right on both; their residues as reported.

## Interaction with passes 573, 574, 575, 577, 578

- This pass on their cases: `R11U576_OFF` on/off over the 646 cases of r11u57[3-8]repro and v11u57[3-8]repro
  (fenced and r11u576 dropped): 0 DIFF.
- Their laws on this pass's cases: each of `R11U573_OFF`, `R11U574_OFF`, `R11U575_OFF`, `R11U577_OFF`,
  `R11U578_OFF` against none, over the implementer's cases and the attack cases: 0 DIFF for every switch (the
  switches do fire on their own cases).

## Switch-off identity

Over the implementer's cases, the held-out cases and every probe mover of the implementer's scan (245 cases;
PP p11 is rejected by slang on both): `R11U576_OFF=1` gives the pristine binary's bytes on 244 of 244, and so do
the three implementer switches together. The laws' effects are disjoint (XORARG 47 cases, PKGPATARG 20,
TDMULTIDIM 35; union = the 102 of `R11U576_OFF`). `R11V576_OFF=1`, and the four verifier switches together, give
the implementer binary's bytes (k2gen k2genfor pk2wire k2port k2member k2func k2varkw k2var p07 p26).

## Residues

- lrm_package_export (STRICT_NOTEQUAL name(1)) and typaram_pav_dims (STRICT_NOTEQUAL fullname(3)): not decoded
  by this verifier; the implementer's notes stand.
- Law 2's (A) clauses: other actual kinds, `?:`, the `instance` half (p21).
- Law 1's gap: unary `+`, streaming.
- Law 3's residues: c2var td01 (an element typedef over a typedef), k2func (a function ARGUMENT: golden spans
  the type name only), pk2func pk2port (a package-scoped element: golden span-less), k2port k2ifcport
  (STRICT type: the elaborated port's Elem), u2var (Instance), tp2var (a typedef over a type parameter takes
  the default's name), k2wire (`wire` with an initializer), k2varinit, k2twoinst.

## Gate

One full gate (`tests/sweep.sh`, all five stages) on the verified binary, after `tests/LAWS.md` was regenerated:
exit 0, `regressions=0` in every stage.

- probe: EQUAL=35802 NOT_EQUAL=725 SLANG_FAIL=1 STRICT_NOTEQUAL=2251 (of 38779); regressions=0 conversions=15
  changes=7 only-fresh=101 (this pass's cases: 95 EQUAL, 6 STRICT_NOTEQUAL: PP p04, TD k2ifcport k2port
  k2portmod pk2func, XR x08). Conversions: r11u155 UF/f12 f13; r11u162verify mag/m04, uag/u05; r11u182verify
  K/k03; r11u201 Q/q01 (from STRICT type) q09 q10, S/s06; r11u208verify OA/o03, X/x04; v11u201 X/x01 x02 x03;
  v11u432 VU/vu10. Changes NOT_EQUAL -> STRICT_NOTEQUAL: r11u155 UF/f18 f19, v11u155 UF/g03 g04 g05, v11u299
  VE/ve07 (line); v11u111 x64_two_dims_positional (file). The implementer's numbers, reproduced.
- surelog: regressions=0 conversions=0 changes=0 (the one TIMEOUT, Google testflags, is in the baseline).
- uhdm2rtlil: regressions=0 conversions=2 changes=4: func_struct_pattern_return_comb d/t CMP_NOTEQUAL ->
  CMP_EQUAL; lrm_package_export d/t -> STRICT_NOTEQUAL name(1); typaram_pav_dims d/t -> STRICT_NOTEQUAL
  fullname(3).
- downstream: regressions=0.
- sv-tests: regressions=0 conversions=0 changes=0 (the one TIMEOUT is in the baseline).

## Minimal pairs rerun at landing (§ tdElemMultiDimTs576)

The pairs above that pin the law's two limits (`k2var` against `k2varkw`,
`k2var` against `tp2var`) differ in more than the property they are named
for (dimensions, widths, ports). At landing the master wrote the two cells
that differ from `tests/probe/v11u576repro/cases/TD/k2var` in that property
alone and read golden on them:

| cell | differs from `k2var` in | golden's typespec of `v` | ours |
|---|---|---|---|
| `k2var` | - | spans `e_t [1:0]` (3:3 to 3:12): cut at the first dimension | EQUAL |
| `cases/TD/k2var_varkw` | `var` before the type, nothing else | spans `e_t [1:0][0:0]` (3:7 to 3:21): whole | residue, not equal on both binaries; the law abstains |
| `cases/TD/k2var_tparam` | the typedef's target is a type parameter, nothing else | spans `e_t [1:0]` (3:3 to 3:12): cut, as in `k2var`; its Elem is the type parameter's default typespec | residue, not equal on both binaries; the law abstains |

So "the span is cut only on a plain declaration" is a boundary golden shows
(`k2var` against `k2var_varkw`), and "the element typedef is written with a
keyword type" is an abstention: golden cuts the span there too, and the law
does not reproduce that cell yet.
