# Pass 838, verifier (v11u838repro)

Base 00f287ae08 (every pass up to 836 as verified). Pins slang v12.3,
Surelog and UHDM v2.3, uhdm2rtlil v0.71.5. Direction everywhere: LHS, `-`,
`<`, golden = Surelog; RHS, `+`, `>` = ours. Comparator: the campaign's
strict comparator built against UHDM v2.3 (`--parent 3` for the parents).
Views: the definition view and `--elabuhdm`, each with and without
`--single-unit` (four views per cell).

## Verdict

| law | verdict |
|---|---|
| § implicitRangeFoldBareTs838 | ACCEPT-WITH-FIX (two abstentions: § implicitRangeNegBoundAbstains838v, § implicitRangeDefparamAbstains838v) |
| § unpackedStructArrLeafIsNet838 | ACCEPT-WITH-FIX (§ uStructArrInitAbstains838v, § uStructArrNetKeyword838v) |
| § anonEnumAnsiPortVar838 | ACCEPT |
| § anonEnumPortRefCopy838 | ACCEPT-WITH-FIX (§ anonEnumPortRefModOnly838v) |

## 1. The merge and the headline numbers

- The master's build of the moved patch is byte-identical to the
  implementer's final binary. I froze it as rebased.bin. Its last
  prep line read `rc=0`, so nothing was repaired.
- The pass's 76 cases: 52 are under tests/probe and 24 under tools/probe.
  - In all four views, every one of the 52 tests/probe cases reads
    STRICT_EQUAL on the patched binary.
  - 33 of the 52 move from not equal to STRICT_EQUAL. The other 19 are
    STRICT_EQUAL on the base too: they are the laws' controls.
  - Exit status is 0 everywhere.
- Switch-off identity, on the 76 cases in four views: with
  `R11U838_OFF=1`, and with all four switches set, the output is the
  base's bytes on every cell.
- The 18 target tests, both modes, were run on the `slang:` line of the
  control sweep, against the cached golden:
  - CONVERTS, CMP_NOTEQUAL to STRICT_EQUAL in both modes:
    issue_1121, issue_1169, issue_2017, localparam_logic.
  - The other 14 keep the base's bytes.
  - Every run exits 0, and also with `--elabuhdm`.

## 2. Generality, item (a)

### Written twice?

| law | finding |
|---|---|
| 1 | No. The law clears `implicitMP`, so the parameter falls into the existing bare-clone arm (`makeBareVecParamTs`) that the explicitly typed `logic [..]` parameter already takes. |
| 2 | No. It reuses `structTsIsNetLike` (the member scan of pkgScopedPaStructStrictNetVar88) and the packed path's doubled-name struct_net element in `emitArrayNet`. It widens the predicate of the shared function from packed to packed-or-unpacked. |
| 3 | No. It is one more disjunct of the existing enum_var arm of `makeVar`. |
| 4 | It shares the mint `anonEnumCopy653` and the arm of anonEnumDimRefCopy653 at both of that law's sites, the ExprEmit arm and its deferred twin. The predicate is written once, in EmitHelpers.h. |

For law 4, golden's general rule is that a constant of an anonymous enum
binds a loc-less copy when no enum_var of the module definition and no
module typespec holds its type (UhdmWriter lateBinding). 653's packed
variable and 838's ANSI port are two instances of that rule. One
predicate at the shared arm could serve both, and it would also reach the
function-argument gap below. I did not do it: it would rewrite 653's
reach, and that needs its own grid.

### The grids

The grids are under tools/probe/v11u838repro/cases (residues) and
tests/probe/v11u838repro/cases (equal cells). Every cell was run in four
views, base against patched against golden.

#### Law 1 (L)

- **Range forms:**
  - `[2:2]`, `[0:1]`, `[1:0]`: reached, equal.
  - `[0:7]` with a sized value: right on the base already.
  - `[-1:-1]`, `[-2:0]`, `[0:-1]`: a break, fixed by abstention.
  - `[Z:Z]` with Z = 0, and `[Z+0:0]`: golden keeps the parameter's own
    range-spanning int_typespec, as at `[0:0]`. This is the `[0:0]`
    boundary read on values: the law abstains (slang's range is 0,0) and
    the base's bytes stay (residue).
  - `signed [3:0]`: equal on the base.
  - `signed` alone: the implementer's abstention.
  - Two packed dimensions (y20): golden carries the bare clone of the
    first dimension, and both binaries write no typespec. This is a gap.
- **Value forms:**
  - Unsized `'1`, and an expression over another parameter: reached, equal.
  - Sized literals `'hff`, `8'd3`, `8'h5a`: right on the base. The
    sized-literal arm is a different arm of the same rule.
- **Places:**
  - Body `localparam`, body `parameter`, parameter port list, an
    override by instance (z08): reached, equal.
  - Package (y15, the 183 arm), interface (y16), function (y17),
    class (y27): the base's bytes, and other mechanisms.
  - Generate-if (y25): golden's own int_typespec. This is the
    implementer's generate boundary, confirmed.
- **Reads:** bit select, part select, always_comb and a case item are
  equal on the base (sized values).
- **The defparam:**
  - y18, z06 and z09 (a parameter that a defparam targets) were a break.
    The patched binary wrote the bare logic_typespec where golden has the
    parameter's own int_typespec, because slang marks a defparam with no
    InitializerOverridden.
  - Fixed by abstention.
  - The typed `logic [7:0]` parameter under a defparam (d05, z10) has the
    same defect on the base. That is not this pass's.
- **Coverage:** golden shows the bare clone of an implicit range in 17 of
  my cells. The law reaches 10 of them and leaves 7 as gaps (y20; n01 to
  n03; d01 to d03).

#### Law 2 (S)

- **Members:**
  - `bit`, `byte`, `integer`, `real`, `string`, an unpacked array member,
    `bit [3:0]`, a packed union: golden keeps array_var. The clause "every
    member a logic or struct typespec" is golden's. The pairs with s01 are
    in CLAUSES.
  - A typedef of logic, a nested unpacked struct, a vector, reg, a
    nested packed struct: golden makes a net. y11 and s10 reach the net
    and keep the base's endcol of the nested typespec.
- **Shapes:**
  - `[0:1]`, `[3]`, two dimensions: reached, equal.
  - A queue (y15): golden makes an array_net. This is a gap.
  - Dynamic and associative arrays: golden keeps array_var, and the law
    does not fire.
- **Places:**
  - Ports, in and out, and a child instance: equal.
  - A generate-if (y23): toward golden, with 0 objects added.
  - A package (y18, and the evidence a15 and vs03): golden's array_net and
    element carry vpiNetType 1. This is a gap. Without the fix the cells
    move toward golden and stay not equal.
  - A class (y19): unchanged.
- **Uses:** written by element, whole in always_comb, read only, two
  declarators: equal.
- **The net keyword:**
  - `wire`, `tri` and `wand` were a break. The pass's new element
    struct_net had no vpiNetType where golden writes the keyword's type
    (1, 4, 2).
  - Fixed: § uStructArrNetKeyword838v.
  - The anonymous `wire struct {..}` element carries none in golden (w03).
    That is a boundary.
- **The initializer:**
  - `s_t k [1:0] = '{default:'0}` was a break. The new cont_assign
    carried a tagged_pattern golden lacks, and the member references were
    named `s_t.x` against golden's `work@top.s_t.x`. That is the shared
    net path's behaviour, the same as the packed struct array on the base
    (i01).
  - Fixed by abstention: § uStructArrInitAbstains838v.
- **The master's y05:** bit, byte and enum members give array_var in
  golden, which is the clause, and the cell is STRICT_EQUAL.
- **Coverage:** golden makes the net in 27 of my cells. The law reaches 22
  (19 equal, 3 toward golden) and leaves 5 as gaps (y15 queue; the 4
  initialized arrays).

#### Law 3 (E)

- **Reached and equal:** input and inout; bases bit, int, byte, integer,
  logic scalar, signed; two instances; a child in a generate-for (y01,
  y03 to y07, y10, y17, y18).
- **The program's port (C p01):** golden makes an enum_var, and the law
  reaches it.
- **Boundaries:**
  - `tri` (y08) and `wire`: a net.
  - `var` (y09): the implementer's abstention.
  - An output port: slang already writes a variable, and y14 is equal.
- **The interface port (y11, g06):** golden makes an enum_var, and the law
  does not reach it. This is a gap.
- **Coverage:** 11 cells where golden shows the rule. 10 reached, 1 gap.

#### Law 4 (C)

- **Reached and equal:** a case item, a procedural assignment, two
  instances, the same constant twice, a hierarchical read `u.B`, no base,
  inout, two ports, generate-for, a function body, valued constants, a
  child under another top (y01, y02, y05 to y07, y09 to y15).
- **Toward golden:** the localparam default (y03), and the output driven
  by an assign (y08, y13): STRICT_NOTEQUAL, actual to fullname. The
  fullname is the base's own field.
- **A break: an interface port (g04, i01) and a program port (g05, p01).**
  - Golden binds the typespec's located constant there. The patched
    binary minted a loc-less copy.
  - Fixed: § anonEnumPortRefModOnly838v. The law fires only on a
    module's port.
- **Gaps:**
  - The default value of a function argument (g03): golden binds
    loc-less copies, and the law does not reach it.
  - The generate condition (y04): the reference is unbound on both
    binaries, as for a body variable's anonymous enum (g02). That is
    another mechanism.
- **Coverage:** 18 cells where golden shows the copy. 15 reached, 1 gap,
  2 under another mechanism.

## 3. Objects by place, item (b)

- I ran `tools/probe/v11u828repro/bin/placed.py` (golden, base and pass
  dumps) on every cell where the bytes moved: the pass's 76, my 137, the
  master's 6 and the 4 moved evidence cells, in four views.
- On the verified binary, 0 objects are added past golden and 0 objects
  golden has are removed.
- On the implementer's binary there were 4 cell-views of S y27 and 3
  cells of S i02, i03 and i05 with 2 to 5 objects past golden each (the
  initializer). Those are now abstained.
- Field breaks that placed.py does not see were found by fields and fixed:
  - the L n01 to n03 values;
  - the L d01 to d03 typespec kind;
  - the S w01, w02 and w05 net type;
  - the C i01 and p01 actual.
- The parents of law 4's copies, against golden with `--parent 3` on
  every C and E cell in both views: no parent difference on a copy. This
  covers c06, y05 and y10, which have two instances.
  - The only parent=1 is on y08 and y13, the enum_typespec's base
    reference. It is the base's own: the base reads parent=5 there.

## 4. The neighbours, item (c)

- The passes whose laws stand in the functions the pass edits are 12, 62,
  77, 108, 110, 183, 245, 402, 406, 412, 414, 430, 495, 514, 523, 525,
  547, 565, 608, 620, 651, 653 and 754. I collected the law names in
  makeVar, unpackedArrayLeafIsNet, emitArrayNet, anonEnumCopy653, the
  emitTopPorts drain and both enum arms.
- Their tests/probe and tools/probe cases are 3302 case directories, run
  in the gate form (`--single-unit --nobuiltin`), def and elab, base
  against verified.
- 6 directories are rejected by slang on both binaries with the same exit
  status (2 two-file cases, ud02, vu01, r03, vt17).
- 4 cells move, all tools/probe evidence, in both views. Read against
  their own golden:

| cell | base | verified | by place | what is left |
|---|---|---|---|---|
| v11u525 A/a15 | CMP_FAIL, 94 dump lines | CMP_FAIL, 6 | 0 added, 0 removed | the package struct's vpiNetType 1, and two bit_select parents |
| v11u653 L/l16 | STRICT_NOTEQUAL actual | STRICT_NOTEQUAL fullname | 0 / 0 | the base's own fullname |
| v11u412 VS/vs03 | CMP_FAIL, 68 | CMP_FAIL, 6 | 0 / 0 | as a15 |
| v11u412 VS/vs04 | CMP_FAIL, 343 | CMP_FAIL, 227 | 0 / 0 | |

- Right before and wrong after: 0.
- The implementer's report named only a15 and l16. vs03 and vs04 move on
  its binary too.

## 5. The claimed Surelog bugs, item (d)

1. **Inherited argument type.**
   - Source: `function [31:0] f(input [1:0] k, input inv);`
     (tools/probe/r11u838repro/cases/F/f01).
   - Golden's io_decl `inv` has `vpiTypedef` ->
     `logic_typespec, line:2:27, endln:2:32`. That is k's `[1:0]`, with
     the range UINT:1, UINT:0.
   - IEEE 1800-2017 13.3: "If the data type is not explicitly declared,
     then the default data type is logic if it is the first argument or
     if the argument direction is explicitly specified. Otherwise, the
     data type is inherited from the previous argument."
   - `inv` writes `input`, so it is 1-bit logic. **A bug the standard
     decides.** issue_6365 stays open.
2. **Implicit net for an enum constant.**
   - Sources: a non-ANSI port declaration
     `input enum logic [1:0] {A, B} p;` (c05), `input wire enum ...`
     (c09) and `input var enum ...` (c12), each with
     `assign o = (p == A);`.
   - Golden lists a `logic_net: (work@top.A)` with vpiNetType 1 in the
     module and binds the reference to it.
   - IEEE 1800-2017 6.19 declares A as a named constant of the enclosing
     scope. 6.10 creates an implicit net only for an undeclared
     identifier in a port expression or as the target of a continuous
     assignment. A is declared, and it is read on the right-hand side.
   - **A bug the standard decides.**

## 6. The master's held-out cells, item (f)

On the base, the implementer's binary and the verified binary, four
views:

- **y01, y02:** STRICT_EQUAL, with the base's bytes.
- **y03:** CMP_FAIL, with the base's bytes.
- **y04:** CMP_FAIL, with the base's bytes. Law 1 has no site in it,
  because every range parameter with a range there has a sized value,
  which the base's arm already clones. Its differences, object by object:
  1. The `localparam signed [7:0] W = S` param_assign constant. Golden
     gives it a loc-less signed int_typespec; ours is located at 10:14.
     This is the signed fold, the implementer's abstention l10.
  2. `assign s = ONE ? W[3:0] : Q[3:0]`. Golden keeps the operation;
     ours folds it to `INT:14`. That is our fold of a conditional over
     parameter selects, in both instances: another mechanism.
  3. The order of the bare clones in the unreached tail.

  None of them is a gap of law 1.
- **y05, y06:** CMP_FAIL on the base, STRICT_EQUAL patched. Identical
  bytes on the implementer's binary and mine.

## The verifier's fixes

| law | switch | site | clause, pair or residue |
|---|---|---|---|
| § implicitRangeNegBoundAbstains838v | `R11V838_NEGBOUND_OFF` | ModuleEmit emitTopPorts | A: L n01, n02, n03 (n04 the typed control, the base's own) |
| § implicitRangeDefparamAbstains838v | `R11V838_DEFPARAM_OFF` | ModuleEmit emitTopPorts (defParamNames9) | A: L d01, d02, d03 (d00, d04 the same modules without the defparam, equal) |
| § uStructArrInitAbstains838v | `R11V838_USTRUCTINIT_OFF` | TypeEmit unpackedArrayLeafIsNet | A: S y27, i02, i03, i05 (i01 the packed control) |
| § uStructArrNetKeyword838v | `R11V838_USTRUCTNETKW_OFF` | TypeEmit emitArrayNet | B: w01 / w00, w02 / w00, w01 / w03 |
| § anonEnumPortRefModOnly838v | `R11V838_ANONENUMMOD_OFF` | EmitHelpers anonEnumAnsiPortType838 | B: C m01 / p01, m01 / i01 |

Switch-off identity was checked on 217 cells in four views:

- `R11U838_OFF`, and the four law switches with `R11V838_OFF`: the
  base's bytes.
- The four law switches alone: the base's bytes.
- `R11V838_OFF`, and the five fix switches: the implementer's bytes.

## Axes the grids never varied

- The case file is always one file.
- The top module is named `top`. Children are named `sub`, except
  `prg`, `ifc` and `top2` in some cells.
- Every enum constant is named A, B, C or D. Every struct member is named
  x or z, except in y30.
- No cell uses a macro or an attribute.

## Gate

The prediction, written before the gate:

- **uhdm2rtlil:** 8 CONVERSION lines, issue_1121, issue_1169, issue_2017
  and localparam_logic in both modes.
- **probe:** fresh cases are the 52 of r11u838repro and the 73 of
  v11u838repro, all EQUAL. Nothing else moves.
- **surelog, svtests:** no mover.
- The content scan lists the 125 fresh cases, the 4 converted tests
  (8 row-modes) and the known noise (r11u123 t07, the six hdlconvertor
  rows, rggen, tnoc).

### Results

The gate ran on verified.bin, the build of this tree, with stages
probe, surelog, uhdm2rtlil and svtests. It exited 0. The movers are
exactly the prediction.

| stage | result |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=125 only-committed=0`. The 125 fresh cases (52 r11u838, 73 v11u838) are all EQUAL. |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0`. CONVERSION, `CMP_NOTEQUAL -> CMP_EQUAL`, default and testflags: slang_issues/issue_1121, slang_issues/issue_1169, slang_issues/issue_2017, sv_tests/localparam_logic. |
| svtests | `regressions=0 conversions=0 changes=0`, sv-tests: BOTH_REJECT=330 DIFFERENT=7 EQUAL=1952 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1. The TIMEOUT is uvm_tb_build_ss_tb, the baseline's own. |

No row reads SLANG_CRASH.

### Content scan against the base's control sweep (base835)

The scan compared 73091 pairs: 72956 read STRICT_EQUAL and 133 have
moved content. Each moved row is one of the following:

- The 125 ONLY_SWEEP pairs are the fresh cases of r11u838repro and
  v11u838repro.
- The 8 NOT_EQUAL pairs are the 4 converted uhdm2rtlil tests in both
  modes (the base was not equal there).
- 2 pairs read RAW_STRICT_EQUAL, and both are the known noise:
  - r11u123canon t07: no 838 trace fires on it.
  - sv-tests tnoc.

No other suite row moves. No open row moved, so no uhdm2rtlil row moves
its bytes while staying not equal.

## Landing check (master, land-change 1a)

The verified patch applied on the head (the verifier's base plus pass
831, which edits `uhdm_main.cpp` only; the merge was clean, and the
lines this pass adds to each source are exactly the verifier's). The
tree's build is the landing binary. Base binary: the head's build.

- The pass's own 197 single-file cells (125 gate cases and 72 evidence
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases: 85 were not equal on the base and read
  STRICT_EQUAL (82 from a structural difference, 3 from a strict one),
  40 were equal and keep their bytes. Evidence cells: 10 move and stay
  not equal, 62 keep the base's bytes, in every view. No run of the
  landing binary dies.
- By reached keys, on 394 cell-views: 190 are nearer to golden than on
  the base, 204 at the same distance, none further.
- By place (`tools/probe/v11u828repro/bin/placed.py`), on the cells the
  coarse readings flag: no object is added where golden holds none and
  none golden holds is removed.
  - `r11u838repro/cases/S/s09_struct_array_genfor` and
    `v11u838repro/cases/S/y23_genif` (an unpacked struct array inside a
    generate block) lose the typespec reference of an `array_var`
    golden does not hold: 21 and 7 objects of ours that golden lacks
    go, 18 and 6 of golden's appear, 5 of golden's are still missing in
    each.
  - `v11u838repro/cases/C/y08_output_child_drive` and
    `cases/E/y13_out_driven` (an anonymous enum output driven by an
    assignment that reads its constants) keep their verdict
    (STRICT_NOTEQUAL) with a longer dump difference: each reference now
    binds a copy of the constant with no location, as in golden, and
    the copies are listed where golden lists them. What stands is the
    full name, the base's own field.
- 205 held-out cells of earlier landings (203 with a golden in the
  elaborated view, as on the base): all keep the base's bytes in both
  views.
- The six cells written for this pass before the verifier's report:
  `landing/z05` (unpacked arrays of structs whose members are logic or
  struct, as a variable and as a net, beside arrays whose struct holds
  a `bit`, a `byte` or an enum) and `landing/z06` (anonymous enum ports
  of two modules, the constants read in assignments, a case statement
  and a function) were not equal and read STRICT_EQUAL in both views,
  by place nothing added. `landing/z01` and `landing/z02` (controls:
  typed parameters with explicit ranges, typedef'd enum ports) stay
  STRICT_EQUAL with the base's bytes. `landing/z03` and `landing/z04`
  (implicit-range parameters with sized values, a signed one, a
  conditional of two part selects) keep the base's bytes and stay not
  equal: the pass has no site in them (the verifier's reading: a signed
  fold's typespec location, an operation golden keeps where the
  exporter folds, the order of the unreached clones).
- Cells right before and wrong after: 0.

### The landing gate

One full gate on the build of the tree. It exits 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=125
  only-committed=0`. The 125 fresh cases are the pass's (52 of the
  implementer, 73 of the verifier), all EQUAL.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`, the csv byte-equal to the baseline.
- uhdm2rtlil: `regressions=0 conversions=8 changes=0 only-fresh=0
  only-committed=0`: slang_issues issue_1121, issue_1169 and issue_2017
  and sv_tests localparam_logic, in both modes: the rows the verifier's
  gate converted.
- downstream: `regressions=0`. slang_issues issue_1121 and issue_2017 go
  from EQUIVALENT to IDENTICAL.
- svtests: `regressions=0 conversions=0 changes=0`, the csv byte-equal
  to the baseline.

The content scan against the sweep of the base lists the 8 converted
rows and the 125 fresh cases, and no other row: no open row and no equal
row moves its bytes.

This commit promotes those rows.
