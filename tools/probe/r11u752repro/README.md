# Pass 752 (r11u752repro): ibex_top and ibex_top_tracing, causes one to five of the chain

Matrix: slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4. Round
one was measured on base 2220eacb1; round two on 9da37a151 (pass 750
landed), round one carried over unchanged. Implementer's record; no
independent verifier has run yet.

## Round two in short

| row, both modes | first divergence on the base (pass 750) | after round one | after round two |
|---|---|---|---|
| ibex_top | `package ibex_pkg` (a member clone's Instance) | `ibex_top.sv:767:47` constant | `prim_ram_1p_pkg.sv:19:55` constant |
| ibex_top_tracing | var_select `mhpmcounter` 1670:69 | `ibex_top.sv:767:47` constant | `prim_ram_1p_pkg.sv:19:55` constant |

Both rows stay CMP_NOTEQUAL in both modes. Round two takes cause 4 (three
laws), cause 5 (one law) and residue R1 of round one (two laws).

Order-free distance (dump lines, ids normalised, golden-only/ours-only;
the base is 9da37a151's binary):

| row, mode | base | round one | round two |
|---|---|---|---|
| ibex_top, default | 59911/2098 | 59906/2094 | 59886/2078 |
| ibex_top, testflags | 59886/2073 | 59881/2069 | 59861/2053 |
| ibex_top_tracing, default | 75145/3348 | 73979/2783 | 73959/2767 |
| ibex_top_tracing, testflags | 75120/3323 | 73954/2758 | 73934/2742 |

## Table by cause

The rows are ibex_top and ibex_top_tracing of the uhdm2rtlil suite.
Both are CMP_NOTEQUAL in both gate modes (default, testflags) on the base
and after this pass. The rows were run with the gate's own command line,
on the main checkout's corpus, so that the `__FILE__` strings match golden.

| row | what differs (golden against ours) | view | cause | taken |
|---|---|---|---|---|
| ibex_top_tracing (first, both modes) | hier_path `cs_registers_i.mhpmcounter[3][31:0]`. Golden: a var_select `mhpmcounter` whose indices are the constant 3 and a part_select named and def-named `mhpmcounter`. Ours: one part_select named `mhpmcounter[3]` | both | the dotted range-select arm of the expression writer (and the definition-view generate syntax writer) built one part_select for the last member | yes: § hpReadElemRangeVarSel752 |
| ibex_top (first, both modes); tracing (second) | `allModules` ibex_lockstep, typedef `delayed_inputs_t`, member `fetch_enable` of type `ibex_mubi_t`. Golden: the member's named clone of the package typedef has vpiInstance = package `ibex_pkg`. Ours: no Instance | definition | the struct/union member clone takes no Instance outside a task or function | yes: § modTdMemberPkgCloneInstance752 |
| ibex_top (second), tracing (third) | logic_net `work@ibex_lockstep.fetch_enable_i` and the ports 106, 107, 111 and 115, all of type `ibex_mubi_t`. Golden: no vpiNetType. Ours: 36 | definition of a module that is never elaborated | pass 440's defOnly arm covered other shapes of the written type | yes: § defOnlyAliasPortNoNetType752 |
| ibex_top (third), tracing (fourth), both modes | `ibex_top.sv:767` `'{default: prim_ram_1p_pkg::RAM_1P_CFG_RSP_DEFAULT}` in `gen_norams`. Golden: the tagged pattern's value is the folded constant `1'b0` (size 1 = the struct's width; unparented in the definition view, parented at the tagged_pattern in the elaborated view). Ours: a ref_obj bound to the package parameter | both | not taken; see "Next cause" | no |

The chain continues after these three causes. The order-free distance
(dump lines with ids normalised, golden-only/ours-only) moves as follows:

| row, mode | base | after |
|---|---|---|
| ibex_top, default | 59645/1832 | 59640/1828 |
| ibex_top, testflags | 59620/1807 | 59615/1803 |
| ibex_top_tracing, default | 74157/2360 | 73431/2235 |
| ibex_top_tracing, testflags | 74132/2335 | 73406/2210 |

Neither row converts.

## Laws

### § hpReadElemRangeVarSel752 (src/ExprEmit.cpp, dotted range-select arm; src/TypeEmit.cpp, emitSyntaxExpr's dotted-path loop; switch R11U752_HPRDELEMRANGEVS_OFF)

The rule is this. A READ of a dotted path whose last member carries element
selects and then a range select (`u.arr[3][31:0]`, `u.a2[1][2][31:0]`,
`ifi.arr[3][8 +: 4]`) is written by Surelog's hier_path loop of
compileExpression in the same form the member-access arm builds for a struct
path:

- One var_select named by the bare member. Its full name is
  `<scope>.<path text>.<member>`, and it spans from the member's name to
  the end of the expression.
- Its indices are the element selectors, named through the var_select.
- Then the range, as a part_select or indexed_part_select. It is named and
  def-named by the member, its full name is `<var_select>.<member>`, it sits
  at the range's span, and its bounds are unparented.

Two more cases:

- **A WRITTEN path** (the left side of an assignment) keeps the base's
  builder. Golden writes a bit_select and an unnamed part_select there
  (h06, h20 against h02).
- **In the definition view of a generate block**, the continuous
  assignment's right side is written from syntax (emitSyntaxExpr,
  route161 == 2). The same object is built there when every element
  selector is a literal or a name and the range has literal bounds (h10,
  h19, h24, h27).

**Port connections.** In an elaborated port connection's actual, golden
names the var_select through the port (`work@top.k.i.u.arr[3][31:0].arr`,
h14). The writer's prefix there is the instantiating scope, so the port's
full name is held for the window of the actual (LawState.h
hpConnPortFull752, set in ModuleEmit's high-connection loop).

**Abstentions** (CLAUSES):

- a macro-written path (h25);
- an operator element index in the definition-view generate (h23);
- the mid-component builders of passes 17 and 647 (h29, h30).

The predicate's `split634` and `vs687` are true only for a written path, so
the read clause already excludes them.

### § modTdMemberPkgCloneInstance752 (src/TypeEmit.cpp, the struct and union member clone of a typedef; switch R11U752_MEMPKGCLONEINST_OFF)

Take a struct or union member of a MODULE typedef whose type is a PACKAGE
typedef. Its named clone has as vpiInstance the elaborated package object,
the one TopPackages lists. This was measured with the scratch lister
`it` on p01 and p13: golden `typespec_member -> pkg T`, ours the same
after the law. A member typed by a module typedef of the same name gets no
Instance (p11 against p01, one line).

The law fills only an empty Instance, in the arm outside a task or
function (that arm already set its own).

It abstains where the aggregate typedef is declared in the compilation
unit. With a unit-level `import pk::*;` (p21; uhdm2rtlil
unit_struct_member_pkg_type), golden writes an unsupported_typespec for the
member and no clone at all. Ours writes the base's clone, and the first
build put the package on it, which moved that open row two dump lines
away from golden. The content scan of the first gate found it; see "Gates".

### § defOnlyAliasPortNoNetType752 (src/ModuleEmit.cpp, the port net of the definition listing; switch R11U752_DEFONLYPORTNT_OFF)

Take a port of a module that is never elaborated (in `defOnlyDefs`: reached
only from an untaken generate branch) whose type is written as a type name
(NamedType: a package typedef by import, a `$unit` typedef, with or without
`wire`). Its logic_net carries no vpiNetType in golden (n07, n11, n12).

- The same module elaborated keeps vpiNetType 36 (n08: the pair is `if (0)`
  against `if (1)`).
- A port written `logic [W-1:0]` keeps it (n13).
- Already the base's, and unmoved: a qualified name (n09), an enum (n14), a
  type parameter (n15), a struct (n16), an internal net (n17).

The law sets pass 440's `defOnly440 = 0` where 440 had not decided.

## Round two: cause 4, `'{default: prim_ram_1p_pkg::RAM_1P_CFG_RSP_DEFAULT}` in `gen_norams`

Golden folds the value to `1'b0`. Three properties meet there, one law
each, each on its own pairs (cells cases/Q).

### § genCaPkgParamReadFolds752 (src/TypeEmit.cpp, emitSyntaxExpr's ScopedName arm; src/ModuleEmit.cpp marks the right side, LawState.h defGenCaRhs752; switch R11U752_GENCAPKGFOLD_OFF)

The right side of a definition-view generate continuous assignment is
written from syntax. Its ScopedName arm handed a `pkg::P` read to the
expression writer only as a call argument (pass 33). Golden folds a
qualified package-parameter read in every right-side position just as the
module-level continuous assignment does, so the law hands it over the same
way and the module side decides:

- folds: a plain read (q09, q25 int, q28 for-generate), a `default:` value
  (q05, q12 int array), a member value (q10, q15 positional), an operand
  (q13), an index (q31), a part-select bound (q32), a struct with a
  literal initializer (q21, with the next two laws);
- keeps the reference: a pattern initializer (q22) and a concatenation
  (q30), exactly as at module scope. This is pass 745's finding for a
  generate condition (a pattern default stays a reference); the two agree
  on every axis measured here;
- the bare spelling through an import keeps the reference in golden and in
  the base (q26).

Abstentions: a port actual of an instance in the block (q24, another
writer: golden folds, ours keeps the base's reference); a left-side index
(q27); a pattern-valued parameter under an assignment-pattern key (q23:
golden folds to the pattern operation; the law abstains before writing
anything, so the base's bytes stay); an index key `'{0: pk::P}` (q11: the
tagged pattern's name is another writer's). q29 (an untyped `parameter V
= 5`) moves closer and keeps a size (golden 64) and a parent.

### § pkgStructLitParamFolds752 (src/ExprEmit.cpp, the NamedValue fold's struct arm; switch R11U752_STRUCTLITFOLD_OFF)

A QUALIFIED read of a packed struct or union package parameter whose
initializer is a literal (`'0`, `4'h5`) folds like a vector parameter's.
The base kept every struct/union package parameter a reference. Pairs:
q36 (`4'h5`) against q22 (pattern initializer, reference kept); module
scope q36, procedural q38, generate block q21, a module never elaborated
q50. The bare spelling through an import (q35) stays the base's: golden
folds it to the initializer's clone, which is another arm.

### § pkgUnbasedTypedFoldBin752 (src/ExprEmit.cpp, the fold's based-literal arm; switch R11U752_UNBASEDFOLD_OFF)

A qualified read of a TYPED package parameter initialized by `'0`/`'1`
folds to the binary literal at the type's width: `4'b0`, BIN:0, size 4
(q19, q34 vector, q17 struct, q21). The base wrote the integer `0` UINT.
Not taken: a bare read through an import (golden the clone `'0`, q40) and
the importing module's own copy of the parameter (q35, q40, q41, q43:
golden `'0` when unread, `W'b0` when read): both stay the base's.

## Round two: cause 5, `assign fpv_force = '0;` in prim_count

### § uninstFillUnsized752 (src/ModuleEmit.cpp, the definition listing's `'0` sizing; switch R11U752_UNINSTFILL_OFF)

`'0` assigned to a whole name in a continuous assignment is sized at the
target by adjustSize during an instance's elaboration, which sizes the
shared definition constant. A module with NO instance (defAllInstCount 0:
reached only through an untaken generate branch) is never elaborated, so
golden keeps size -1 (cells cases/C): c07 against c08 (the same module in
the taken branch, 4); c16 (also instantiated elsewhere: sized); a port
c13, a two-dimensional packed target c14, a module reached only through an
uninstantiated module c15. `'1` (c09), a based literal (c10), a procedural
assignment (c11) and an operand (c12) were already right on the base.
Pass 627's interface clause is the same rule for an interface.

## Round two: residue R1 of round one (h18, h28)

Golden's elaborated copy is a clone when Surelog's writeCont_assign clones
the right side, and a clone parents every bound (cells cases/R).

### § hpElabOperandBoundsParented752 (src/ExprEmit.cpp, inside § hpReadElemRangeVarSel752; switch R11U752_ELABOPBOUNDS_OFF)

In the elaborated copy (contAssignView 2), a path under an operation gets
its range bounds parented at the part select: `^` h18, `~` r03, a
concatenation r04, `+` r05, a ternary arm r08, indexed ranges r10. The
path as the whole right side (h02, r01, r06), the definition copy, and a
procedural assignment (r07) keep them unparented.

### § hpUnsizedIndexClones752 (src/ModuleEmit.cpp, rhsHasUnsized438; switch R11U752_HPUNSIZEDCLONE_OFF)

DetectUnsizedConstant listens over the whole right side, a hierarchical
path's elements included. An unsized index (`'d3` h28, `'h3` r02) makes the
elaborated continuous assignment a clone: its own cont_assign under the
elaborated module and parented bounds. A sized index (r01) and a
parameter (r06) keep the shared one. The base's predicate did not descend
into a hier_path; the clone itself is pass 193/438's drain.

All R cells and h02/h18/h28 are STRICT_EQUAL with `--parent 3` in both
modes. r09 (index `1+2`) is outside: § hpReadElemRangeVarSel752 abstains
on an operator index there, a base cause.

## Grid coverage

All cells were run in both modes, with slang's and Surelog's logs clean and
every exit status checked.

**H, hier selects** (h01-h31):

- Golden differs from the base in 27 cells.
- STRICT_EQUAL after the law (both modes): h01, h02, h04, h07, h08, h10,
  h11, h12, h13, h14, h15, h16, h17, h18, h19, h21, h22, h24, h26, h27,
  h28, h31.
- Equal on the base and unmoved: h03, h05.
- Residues: h06 and h20 (lvalue: the boundary), h09, h23, h25, h29, h30.

**P, member clone Instance** (p01-p19):

- STRICT_EQUAL after the law: p01, p06, p07, p08, p09, p10, p12, p15, p17,
  p18.
- Equal on the base and unmoved: p02, p03, p04, p05, p13, p19.
- Residues: p11 (another base cause; the pair's golden side reads no
  Instance), p14 (elaborated: a tagged pattern), p16.

**N, NetType** (n01-n17):

- Converted: n07, n11, n12.
- Equal and unmoved: n01-n03, n05, n06, n08, n09, n13-n17.
- n10 converts at the NetType. It keeps another cause: the `$unit`
  typedef's Instance is the design.
- n04 is a base residue, unmoved.

**Objects neither golden nor the base has:** idnew.py prints keys only on
h29 and h30. There, ours and golden have the same var_select at the same
line; its parent key is the hier_path's NAME, which the base already spells
`b[j]` and `b[0+1]` where golden writes `b[0]`/`b[1]` and `b[0 + 1]`. That
name is a pre-existing difference, not an object of this pass.

**Parent records** (strictcmp `--parent 3`):

- Unchanged on every cell that was equal on the base.
- On h18 (the hier_path an operand of `^`) and h28 (index `'d3`), golden's
  ELABORATED copy parents the range bounds at the part_select, where its
  plain read (h02) does not. Ours leaves them unparented: a missing parent,
  named residue R1 below.

**Switch-off identity:** `R11U752_OFF=1` gives the base's bytes on every
cell of H, P and N in both modes. Round two: on all 148 cells (H, P, N, Q,
C, R) in both modes, 296 runs, every one byte-identical to the base
binary of 9da37a151.

**Round two grid** (148 cells, both modes, slang and Surelog logs clean,
exit statuses checked): 104 cells STRICT_EQUAL in both modes; no cell that
was equal on the base left equal; no cell moved farther from golden
(order-free dump distance). Q: 12 converted by the generate law, q19 q21
q36 q38 q50 by the struct and BIN laws; C: c07 c13 c14 c15 converted, the
controls unmoved; R: every cell but r09 parent-equal.

**Neighbouring passes:** r11u687, v11u687, r11u440, v11u440, r11u749 and
r11u112 (278 cases) give bytes identical to the base in both modes.

## Residues

- **R1** (h18, h28): closed in round two (§ hpElabOperandBoundsParented752,
  § hpUnsizedIndexClones752).
- **R2** (h25): a macro-written path.
- **R2** (h23): an operator index in a definition-view generate.
- **R2** (h29): a genvar-indexed generate port connection.
- **R2** (h30): an operator mid index under an if-generate.
- **R3** (h09): a struct member range's file and location, another cause.
- **R4** (p16): a member with packed dimensions over the package typedef.
- **R4** (p14): the elaborated tagged pattern.
- **R5** (n10): the `$unit` typedef's Instance.
- **R6** (q24, q27, q11, q23, q29): the abstentions of
  § genCaPkgParamReadFolds752 (port actual, left-side index, index key,
  pattern-valued parameter under a pattern key, untyped size and parent).
- **R7** (q17, q34, q37, q39, q41, STRICT_NOTEQUAL line): the elaborated
  view of a module-scope continuous assignment reuses the PACKAGE's Rhs
  constant (span `2:29`, re-parented at the cont_assign) where golden has
  the definition view's folded constant at the reference's span. Base
  behaviour (the same object on the base); the value is right after this
  pass.
- **R8** (parent, q05, q12, q19, as q14 and q16 on the base): a folded
  `default:` value is parented at the pattern operation; golden leaves it
  unparented. This is the base's module-side fold, which the generate law
  now reaches; no comparator field other than `--parent` reads it.
- **R9** (parent, q09, q21, q25, q36): golden parents a folded whole
  right side at the cont_assign; ours leaves it unparented (a missing
  parent, the base's module-side form).
- **R10** (q35, q40, q42, q43, q44): bare reads through an import and the
  importing module's copies (see § pkgUnbasedTypedFoldBin752).

## Next cause on both rows (cause 6, not taken)

`prim_ram_1p_pkg.sv:19:55`, the copy of `RAM_1P_CFG_REQ_DEFAULT = '0`
listed under the definition of prim_ram_1p (also prim_ram_1p_adv and
prim_ram_1p_scr), modules with parameter ports that are never elaborated.
Golden: `'0`, size 12, BIN. Ours: `12'b0`. Minimal cell: Q q52 (an
uninstantiated module with one parameter port that imports a package with
a struct parameter `'0` and reads nothing of it); the same module without
a parameter port (q47) is equal, so the parameter port is the boundary
(q48, q51 with a read sibling: the same). Not one of this pass's laws: the
base writes `12'b0` there, and no § 752 trace fires on it.

## Gates

- **First gate**, on the binary before the compilation-unit abstention:
  - `probe surelog uhdm2rtlil`, exit 0, regressions=0 in every stage, 50
    new probe cases.
  - Its content scan against the control of 2220eacb1 listed ibex_top and
    ibex_top_tracing (both modes, as predicted) and
    unit_struct_member_pkg_type (both modes, not predicted). The latter
    moved two dump lines away from golden.
  - The abstention above returns that row to the control's bytes (checked
    on its own command line).
- **Second gate**, on the delivered binary:
  - `probe surelog uhdm2rtlil`, exit 0, regressions=0 in every stage, 50
    new probe cases EQUAL, no conversion.
  - Content scan: only ibex_top and ibex_top_tracing moved (both modes, as
    predicted). Their first divergence is now `ibex_top.sv:767:47`.
- **Round-two gate (gate3)**, on the delivered binary, base 9da37a151:
  - `probe surelog uhdm2rtlil`, exit 0, regressions=0 in every stage; 83
    new probe cases, all EQUAL. Against the control of 9da37a151 two probe
    cases convert: r11v131repro/pat/k09_gen_read (endcol; the generate law,
    the q22 shape) and v11u438repro/cases/VN/vn04 (depth; § hpUnsizedIndexClones752,
    a net declaration assignment `wire w = s.f['h1]`), and
    v11u438repro/cases/VA/va09 moves closer (fullname 2 to 1). The other
    probe and surelog conversions the gate prints (Earlgrey_0_1 and the
    probe cases of pass 750) are pass 750's, not in this base's baselines.
  - Content scan against the control of 9da37a151: ibex_top and
    ibex_top_tracing (both modes, NOT_EQUAL as before), the three probe
    cases above, the 83 new cases, and one RAW_STRICT_EQUAL
    (r11u123canon t07_nested_struct_dag16: no § 752 trace fires there and
    the base binary itself writes different bytes from run to run).
    Earlgrey_0_1 and pass 750's cases do not appear.

## Predicted movers (written before the gate)

- uhdm2rtlil and surelog stages: no row converts. Content moves are
  expected on ibex_top and ibex_top_tracing.
- An open row may move at:
  - a dotted read `x.m[i][a:b]`;
  - a struct/union member of a module typedef typed by a package typedef;
  - a port of an unelaborated module typed by a typedef name.
- The probe stage gains the 49 cases of tests/probe/r11u752repro, all
  EQUAL.
- Regressions: 0.
