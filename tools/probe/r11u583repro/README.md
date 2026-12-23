# r11u583 — census head 4: golden writes a `ref_typespec` under a constant and we write none

Base 9abd2747b (8c8d04f3e plus the verified patch of pass 581). Target: the census head
"ref_typespec under constant, golden-only", 14 rows of 7 tests. No independent verifier has
run on this pass yet.

Direction in every note: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours.

## Verdict

One switched law (`R11U583_OFF=1` drops the pass): § patElemMemberReadTs583. It closes the
first divergence of BlackBePipeInt (both modes; the row stays CMP_NOTEQUAL at a later
constant, below). The other six target tests belong to six other clusters; each is a named
residue below with its first differing object and what was learned. A census head is a shared
first differing field: the seven tests hold seven producers.

## The clusters (first divergence of every target test, pristine binary)

The constant that lacks golden's reference, its producer on golden's side, what we write, and
the existing law that decides the reference today.

| cluster | tests | the constant; golden's reference points at | producer on golden's side | ours | existing law | status |
|---|---|---|---|---|---|---|
| A. pattern element `P.m` of a parameter's initializer | BlackBePipeInt (d/t) | package `bp_custom_cfg_p`'s element `cc_x_dim: bp_default_cfg_p.cc_x_dim`, folded to `bp_default_cfg_p`'s member value (2047:16); ref -> the member's `integer unsigned` typespec (1886:2) | ExprEval::hierarchicalSelector (UHDM templates/ExprEval.cpp:3947-3985 named, :3994-4008 positional) types the pattern operand with the member's typespec and hands it (or a clone) back | the same constant, no reference | none: § patMemberReadInPlaceTs498 / § patMemberReadValueTs530 / § patNestedMemberReadInPlaceTs570 type the BASE's operand (instance listings) and a whole-initializer read, § patMemberReadTs498 a continuous assignment's whole right side; no law types the element of a pattern | **law** § patElemMemberReadTs583 |
| B. `$bits(type)` in a parameter initializer over a typedef whose packed range reads `K.m` | bits_cfg_struct (d/t) | the instance's elaborated param_assign Rhs of `K` (flattened pattern), operands `tagWidth` (10:56) and `idWidth` (10:69); ref -> the members' `int unsigned` | the same hierarchicalSelector stamp, reached through `size()` of the typedef while `$bits(entry_t)` of `ENTRY_BITS` is reduced against the instance | bare | § patMemberReadInPlaceTs498's scan walks the initializer's SYNTAX, which holds no `K.tagWidth` (it is in the typedef) | residue |
| C. package struct parameter's member read under an operation in a continuous assignment | genloop_inst_no_override_pkg_param_child (d/t) | each instance's import copy of `PKG_DEFAULT` (flattened), operand `accum_cnt` (29:16); ref -> the member's `logic [N_CLASSES-1:0][15:0]` (22:5) | hierarchicalSelector walking the import copy for `PKG_DEFAULT.accum_cnt[0][1:0]` inside `{...} ^ 8'h5A` | bare | § patMemberReadTs498's package-operand twin, which only reaches a read that IS the whole right side | residue |
| D. nested member read `CFG.HSK.DLY` of an overridden interface parameter, in an unpacked dimension and a generate-for condition | GenForStructParamBound (d/t) | the array's range bound constant (10:39), shared with the generate-for condition (parent the condition operation 16:24); ref -> member `DLY`'s `int unsigned` (8:27); the instance's param_assign operand stays bare | hierarchicalSelector on a per-instance clone (the generate-loop evaluation), the bound being that clone | the bound, parented at the range, no reference | § patNestedMemberReadInPlaceTs570 (parameter initializers only); § 498 measured a module-level declared dimension bare (r11u498 ip02 ip03) | residue |
| E. evalFunc's reach in a constant function's loop | const_func_case_chain (d/t) | `return 64;` etc. of `fp_width` (12:35, 12:51, 13:18, 13:34) and of `int_width` (18:18 ...); ref -> the function's `int unsigned` return type | evalFunc runs `get_conv_lane_formats` / `get_conv_lane_int_formats`, whose `for` loops call `fp_width(fp_format_e'(fmt))` for fmt = 0..4: every `return` reached is stamped (setValueInInstance) | the replay of § evalFuncLocalLitTs497 stamps only `return 32` (fmt = 0) and stops | § evalFuncLocalLitTs497 (its Emu497 replay stops after the first iteration; trace `keys 3 stamped 3`) | residue |
| F. a wildcard-imported package parameter substituted in another package's typedef range | param_shadows_wildcard_import (d/t) | package `q`'s typedef `ptr_t` range `W-1`: the operand `W` substituted by 10 (19:18); ref (`q::q::ptr_t`) -> `p::W`'s `int unsigned` (14:14) | the substitution of a parameter in a package typedef's range stamps the parameter's typespec | the substituted constant, no reference | not located | residue |
| G. a case item that folds a concatenation-valued imported package parameter | ibex_tracer (d/t) | the case item `INSN_ECALL` (1035:9), parent the parameter's param_assign, ref -> the parameter's `logic [31:0]` (57:13) | the case item's fold of the parameter (CompileExpression.cpp getValue: the clone carries `Lhs()->Typespec()`) | the folded constant, no reference | § caseItemPkgFoldTs116 / § caseItemPkgFoldTsOps423: fenced to an integer literal or literals joined by operators; a concatenation value is outside the fence | residue |

## The law

**§ patElemMemberReadTs583** (`R11U583_PATELEMMEMBERTS_OFF`, src/ModuleEmit.cpp
`stampPatElemMemberRead583`, run from `stampPatMemberReadTs498` at design end). An
assignment-pattern element of a parameter's initializer that is exactly a member read `P.m`
of a struct-pattern parameter folds to the member's value constant, and golden's constant
carries the MEMBER's typespec: hierarchicalSelector types the walked operand when it has none
and hands it (or its clone) back. Where it lands (golden): the package's definition listing
(the parentless element clone, an unnamed reference: P/p01), the package's elaborated listing
(the flattened operand, the reference named after the package: p01) and an instance's
elaborated param_assign (named after the instance: P/p12, P/p23). The law records, per
parameter, the source span of the member value each element folds to (through bare references
to other parameters, an override included), and stamps every constant that is a direct element
of that parameter's pattern (through nested patterns, never inside another operation) without
a typespec and lies inside that span, with the typespec of the member (looked up by the
member's location, the order of § patMemberReadTs498 / § patMemberReadModTs537).

Clauses as in the code, each with its golden evidence (cases under
tests/probe/r11u583repro/cases unless named under tools/probe/r11u583repro/cases):

| clause | evidence |
|---|---|
| the element is exactly a member read (`MemberAccess` after implicit conversions) | (B) P/p01 `a: D.a` typed vs P/p02 `a: D.a + 1` bare (golden folds the operation to a fresh constant); module twin P/p12 vs P/p26 |
| the member is a field of a struct-typed parameter whose value is an assignment pattern (patValued498) | (A) abstention: a function-valued base, tools/probe/r11u583repro/cases/P/p21, diverges earlier on both binaries (not measured past it); a `default:` base value P/p08 (residue, earlier divergence) |
| the element is a member SETTER of a structured pattern (named), nested structured patterns walked | (B) for nesting: P/p18 (inner pattern element) typed; (A) abstention: a positional element tools/probe/r11u583repro/cases/P/p09, an array pattern P/p14, a `default:` element P/p22 — golden folds and types, ours writes a hier_path there (no constant to stamp, residues) |
| the stamped constant is a direct element of the parameter's pattern, not inside another operation | (B) P/p02 vs P/p01 (the folded `D.a + 1` is a constant golden leaves bare) |
| the constant lies inside the member value's span | (B) grid Q: the fold sits at the whole value for a leaf (q04 `(1 + 2)` -> 4:30), at the leading operand of a binary value (q01 `(1 << 2) \| 1` -> `(1 << 2)`, q03 `1 + 2` -> `1`, q02 enum shifts, BlackBePipeInt's `muldiv_support`); (A) abstention: where ours places the element at the READ (tools/probe/r11u583repro/cases/P/p07 positional base, Q/q09 a concatenation value, P/p13 / P/p24 the second element read of the same member) golden types a constant at the value; ours abstains |
| the constant has no typespec yet | (A) Q/q08: the value is another parameter `W`; golden's element carries W's typespec, not the member's (a typespec our fold already has in the definition listing) |
| the listing: package definition (unnamed ref), package elaborated (ref named after the package), instance param_assign (ref named after the instance); module definition listing and generate scopes not walked | (B) P/p01 (both package listings), P/p12, P/p23 (instance), P/p11 (module reading a package base, STRICT_NOTEQUAL fullname on a hier_path name, not the law's); module definition listing: golden keeps the hier_path (p12); (A) a generate scope's localparam tools/probe/r11u583repro/cases/P/p20 diverges earlier (an unsupported_typespec) |
| (no clause on the member's type or the parameter kind) | golden types every kind measured: P/p01 int, tools/probe/r11u583repro/cases/P/p04 logic [7:0] (unequal on a later INT/UINT encoding), P/p05 typedef (unequal on an earlier typedef name), P/p06 integer unsigned, P/p17 `parameter` vs P/p01 `localparam` |

Coverage on the grid (P: 26 cells, Q: 9, K: 6; K repeats P's shapes). Cells where golden
types an element folded from `P.m`: 23 (P p01 p03 p04 p05 p06 p07 p09 p10 p11 p12 p13 p16 p17
p18 p19 p23 p24; Q q01 q02 q03 q04 q07 q09). The law reproduces every typed element of 17 of
them (p01 p03 p04 p05 p06 p11 p12 p16 p17 p18 p19 p23, q01 q02 q03 q04 q07; p04 p05 p11 p19 q07
stay unequal on other fields), the first of two elements in p13 and p24 (the second element is
placed at the read by ours: residue), and types p10's element where golden's object is the
base package's shared elaborated operand (ref named `q`, size 32, parented there; ours keeps
its own clone, now typed with an unnamed reference: the name, size and parent were already
different). Not reproduced: p07 (positional base: ours places the element at the read), p09
(positional element: ours writes a hier_path), q09 (concatenation value: placed at the read).
Cells where golden leaves the element bare: p02, p26 (an operation over the read), and the
law leaves them bare. Cells where the law acts and golden does not: 0 (grid, and the on/off
scan below: no case gained a reference golden lacks).

Probe cases on the final binary (check_probe): 14 EQUAL, 3 STRICT_NOTEQUAL (P/p11 fullname, a
hier_path name of a module reading a package base; P/p13 and P/p24 line, the second element read
sits at the read in ours).

## Residues (the six target tests not closed, and BlackBePipeInt's next layer)

- **BlackBePipeInt** (d/t; read with uhdm-cmp only): after the law, first differing object
  `ref_typespec (bp_common_pkg)` under the constant 2568:18 (`paddr_width : 56` of
  `bp_unicore_megaparrot_override_p`), actual member `paddr_width`'s `integer unsigned`
  (1907:2), in the ELABORATED package listing: an override pattern whose sibling patterns read
  `cond ? bp_unicore_cfg_p.m : ...` (2603...). Golden types even the literal element there;
  the producer is the pattern's use by the conditional's member reads, not decoded.
- **bits_cfg_struct** (cluster B): next pass extends § patMemberReadInPlaceTs498's scan through
  `$bits(T)` (and other type-sizing calls) into the packed dimensions of typedef `T` and the
  typedefs of its members. Grid needed: `$bits` of a typedef with / without a member read in
  its range, `$bits` in a localparam vs a continuous assignment, `$size`.
- **genloop_inst_no_override_pkg_param_child** (cluster C): § patMemberReadTs498's package
  operand twin needs the read under selects and operations; grid: `P.m`, `P.m[0]`,
  `{P.m[1:0], ...}`, `P.m ^ K` in a continuous assignment, package vs module parameter.
- **GenForStructParamBound** (cluster D): the bound is a clone parented at the generate-for
  condition; both the parent and the reference differ; needs the per-instance clone model of
  a generate-loop evaluation.
- **const_func_case_chain** (cluster E): Emu497 stops after the first loop iteration of
  `get_conv_lane_formats` (`res[fmt] = cfg[fmt] && ((width / fp_width(fp_format_e'(fmt)) >
  lane_no) || (CPK_FORMATS[fmt] && ...))`); the candidates are the enum cast of the loop
  variable as an actual, the `&&` / `||` evaluation, the package parameter bit-select
  `CPK_FORMATS[fmt]` on a right-hand side. Golden reaches every `return` of `fp_width` and
  `int_width`.
- **param_shadows_wildcard_import** (cluster F): a minimal pair needed: `typedef logic [W-1:0]`
  with `W` local to the package vs wildcard-imported; ours substitutes without the reference.
  Second layer: `vpiDecompile 10` vs `9` (the shadowing the test is about).
- **ibex_tracer** (cluster G): the § caseItemPkgFoldTs116 literal fence; golden stamps a folded
  concatenation value too. Grid needed over the initializer forms the 116 fence convicted
  (another parameter, a conditional, a member select) to see which of them fold to the right
  encoding before the fence can widen. Minimal pair measured (tools/probe/r11u583repro/cases/G):
  g01 `K = 32'h73` (golden and ours: the case item typed, parented at the param_assign; equal)
  vs g02 `K = {25'b0, 7'h73}` (golden the same; ours writes the folded constant with neither the
  reference nor the parent); g03 is ibex's shape (`{12'b0, 13'b0, {E}}`, an enum), g04 an
  operator form (equal).

## Drivers

- `grid.sh <work dir> <case dir>...` — one line per case (converge.sh with --single-unit, then
  uhdm-cmp and uhdm-strictcmp); SLANG_UHDM names the binary, UHDM_CMP the comparator.
- `onoff.py` — the on/off byte scan (pass 577's driver, the pass-583 switch).

## Where the law fires (on/off scan)

`onoff.py` on the final binary, `R11U583_OFF` against the binary as is, over the probe set and
both suites in both modes (fenced tests dropped): rows=43957, 25 change bytes, 0 timeouts,
OFFDIFF=0 (with `R11U583_OFF=1` every row writes the pristine bytes).

- surelog BlackBePipeInt d/t (the target; still CMP_NOTEQUAL at the next layer named above).
- the 17 cases of tests/probe/r11u583repro.
- older probe cases: r11v178repro pu/u09_two_params NOT_EQUAL -> EQUAL; r11u224repro TP/tp11
  tp14, r11u236repro BP/bp02 bp03, r11u250repro T/t02_member_read, v11u236repro E/e06 e08
  stay NOT_EQUAL with a later first divergence and a shorter dump diff (golden-only typespec
  references 41->35, 34->28, 51->45, 51->45, 23->17, 44->37, 47->43; no reference ours adds that
  golden lacks).
- no uhdm2rtlil row.

Predicted before the scan: BlackBePipeInt d/t and the pass's own cases (the corpus search for
a member-read pattern element in a parameter initializer found BlackBePipeInt alone; the other
hits were procedural assignments). Not predicted: the seven older probe cases (each a package
or module struct parameter whose pattern element reads another struct parameter's member).
