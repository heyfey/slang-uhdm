# Pass 808, verifier (v11u808repro)

Verifier of r11u808repro: § sizedUnsOverflowKeeps808 (R11U808_OVFKEEP_OFF)
and § pkgCompileOrderTopo808 (R11U808_PKGORDER_OFF), on the base of pass
803.  Verdict: **ACCEPT-WITH-FIX** for both laws.  Four switched fixes of
the verifier (`R11V808_OFF=1` drops them all):

| Fix | Switch | Site | What it does |
|---|---|---|---|
| § signedBinParamFolds808v | R11V808_SGNPARAM_OFF | ParamEmit.cpp, red808 | a parameter operand whose initializer is a signed binary literal is not claimed (golden reads the parameter as INT and folds) |
| § condArmAbstains808v | R11V808_CONDARM_OFF | ParamEmit.cpp, unreducedOp612Walk | an overflow inside an arm of a constant `?:` does not keep the whole conditional |
| § pkgCycleDfsOrder808v | R11V808_PKGCYCLE_OFF | UhdmExporter.cpp, the package sort | a dependency cycle takes the DFS order too (golden's), not the declaration order |
| § pkgEnumSubstSelectNoParent808v | R11V808_ENUMSEL_OFF | ExprEmit.cpp, law 542's parent rule | the substituted package enum constant that bounds a part select, an indexed part select, or indexes a bit select under a hier_path stays parentless (golden's) |

The ENUMSEL switch is read by `lawFixOn(808, ...)`: `R11U808_OFF=1`
drops it with the laws (it is reached only because the package order now
emits the enum's package first).

## 1. Reproduction (the implementer's binary as rebased by the master)

- The 49 cells of the implementer (37 cases, 10 residues, 2 conversions),
  both views: the 37 cases STRICT_EQUAL; bf10_func_body_stream and vt04
  EQUAL; o22, o23, o29, o35, x02, f01, f02, f05, f08, f17 not equal, as
  claimed.
- `R11U808_OFF=1`: the base's bytes on 49/49 in both views.  Each law's
  switch moves only its own cells; each law alone gives the full pass's
  bytes on its cells.
- Passes 803 to 806 between the implementer's base and this one move
  none of these numbers.

## 2. What broke on the rebased binary (found by the grids below)

- Signed binary parameter operand (`localparam [1:0] A = 2'sb11; B = A +
  2'b01`): golden folds (the parameter's value is INT:3, not BIN), the law
  kept the operation (3 to 6 objects above golden and the base).  Cells
  OVW sg_lp_sgn, sg_param_sgn, sgn_both, uns_typed_sgn, int_sgn,
  signed_typed_sgn, OVC sbin_S1/S3/S4/S5.  A signed octal parameter keeps
  (golden UINT, sg_lp_soct, sg_lp_so3); the direct literal `2'sb11 +
  2'b01` keeps (OVG bs_sbin_bin).
- Overflow inside a constant `?:` arm (OVW wr_tern_t, wr_tern_f,
  wr_tern_nest, OVC *_S5): golden's rhs is the selected arm's operation,
  the law kept the whole conditional (4 above).  The fix abstains (base
  bytes): 612 has the same residue with `===` (T612 tern_ceq on the base).
- A dependency cycle (PO cycle_import, cyc_ab, cyc_ba, cyc3, cyc_tail,
  the implementer's f17): Surelog gives no error on these and lists the
  cycle in DFS order (declared b, a: listed a, b); the implementer's
  abstention kept the declaration order.
- Law 542 behind the new package order (v11u227repro BF bf07, bf08,
  bf09, bf14): the substitution of `p2::E1` in a package subroutine is
  mapped now that p2 is emitted first, and parented the select's constant
  (golden parentless); in bf14 the parent kept a task clone alive (elab
  +9).  Minimal pairs ES es_psel / es_op, es_ipsel / es_op,
  es_bsel_member / es_bsel_arr (a bare bit select's index keeps its
  parent, golden's, ES es_bsel and es_bsel_arr EQUAL).

## 3. The attack grids (319 cells, three views: default, `--elabuhdm`, `--single-unit`; verified binary)

Grids OVG (operators, bases, widths, signing, x/z, hex), OVF (operand
forms), OVS (sites), OVW (signed, conditional, inside, replication), OVC
(the model in ParamEmit against the check in ExprEmit, five shapes per
form), PO and POM (package order: dependency kinds, name order, cycles,
multi-file), ES and NB (the 542 select rule), T612 (612's controls).

- 182 cells STRICT_EQUAL in all three views (181 under
  tests/probe/v11u808repro with a LAW file; the two T612 controls stay
  under tools); 137 not equal, under tools/probe/v11u808repro/cases.
- No cell farther from golden than the base by object keys with the
  parent.  The cells with keys above both golden and the base:
  - PO/POM import cells (k_import_wild, k_import_item, k_export,
    k_export_only, ch3, ord3_name, three_files, param_copy_reader, the
    cycles; the implementer's f22; y02): one to three `int_typespec ^parameter`
    keys.  They are law 469's per-role import clones
    (importCopyTsInstByRole469): golden holds more of them than both
    binaries (y02: golden 9, base 4, ours 5).  Parent-free every one of
    these cells is nearer golden than the base, above 0.  The dump
    distance with parents is one to three lines farther: a residue of 469
    named here.
  - ES/NB select cells: one parentless constant where golden writes one
    shared parented copy; parent-free equal counts (es_psel 2/2).
  - OVW wr_inside, wr_repl: N=EQ.
- Golden keeps the operation and the pass folds (the base's bytes, never
  worse): 65-bit operands; a parenthesized literal; operand forms chain,
  enum member, overridden parameter, package or unit parameter, select,
  cast, size cast, `unsigned'`, `$signed`, `~`; the `?:` condition; sites
  continuous assignment, instance parameter actual, range bound, a
  parameter's type dimension, generate localparams (if and for).  With
  x/z operands golden folds and the base keeps (pre-existing).
- Golden folds as the pass does: `/ % << ** == < & | ^`, concatenation,
  unary minus, every hex pair, decimal, unsized, signed decimal, a signed
  hex parameter; sites net declaration, port actual, always, generate-if
  condition, case item, function and function localparam, class
  parameter.
- The law reproduces golden at: module and port parameters; typed,
  ranged, int, logic and bit parameters; a parameter operand with a
  literal; an interface parameter; a parameter in an instance in a
  generate; a reader parameter; three-operand groupings; widths 1, 2, 31,
  32, 33, 63; a product above 2^64; mixed binary and octal; two instances
  with the default overflowing.
- Package parameter (o22, OVS st_pkg): the law keeps the operation
  (78 to 19 dump lines); the module reader `q::p` stays 612's
  package-boundary constant at slang's width (golden an unbound ref_obj),
  the same as 612's T612 pkg_ceq on the base.
- The two copies of the rule (item 3): no cell where they disagree into an
  object neither golden nor the base holds.  OVC chain_S2: the ExprEmit
  copy keeps the subtree (golden too) while the model refuses chain
  operands in S1/S3/S4 (base bytes).  ovr2_S2: the fitting subtree under
  an overridden leaf is size 64 against golden's 2, pre-existing.
- Package order: our order is golden's in every PO/POM cell, every view,
  for every dependency kind: chain, scope chain, diamond, independent
  packages around a dependent pair, wildcard import, import item, export,
  export-only, a scope in a parameter, typedef, function body, class
  method, a class named like a package, macro actual, included file,
  enum member, name order of three dependencies (import and scope),
  renamed, later file, three files; self-reference and a wildcard import
  in a module only keep the declaration order.  Only allPackages and
  topPackages hold packages; both move as golden's do.

## 4. Switch identity (370 cells: grids, the implementer's cells, y01, y02; both views)

- `R11U808_OFF=1`: the base's bytes on 370/370.
- `R11V808_OFF=1`: the rebased binary's bytes on 370/370.
- 1062 neighbour cells: `R11U808_OFF=1` gives the base's bytes on 1058;
  the four others (v11u401 EA vs02_nested, v11u454 VL vl14 to vl16) exit
  3 on both binaries (slang rejects them: unknown package), no database.

## 5. Neighbours (passes 612, 218, 227, 232, 401, 454, 465, 487, 775 and their verifiers; 1062 cells)

80 cells differ from the base in each view; 76 of them write a
database.  Against golden (both views):

- Convert: tests v11u227repro BF bf10_func_body_stream, v11u487repro VT
  vt04 (the implementer's two); tools v11u227repro BF
  bf13_func_body_enum_ctl, bf18_func_case_item.
- Toward golden: v11u454repro VL vl12 (dump 41 to 17; one int_typespec
  key above: a per-role clone of 253, golden's), r11u775repro R
  g15_importer_first_in_source (68 to 63, STRICT only, one memberless
  enum_typespec copy of law 261's class import order, position-free
  0/5/6 against golden's 21), r11u227repro FW fw12 (STRICT only, as the
  base's distance), v11u227repro BF bf09 (9 to 8).
- At the base's distance: v11u227repro BF bf07, bf08, bf14 (one
  parentless second copy where golden shares one; parent-free equal);
  v11u232repro LX lx00 to lx05 (the FuncStructVal family: package order
  moved, keys unchanged).
- No cell farther from golden; no lost key.

## 6. Suite rows (178 row/mode lines; base and verified binary, two at a time)

Only FuncStructVal moves (both modes).  Keys unchanged (above 0, lost 0;
default G 6270, base and ours 5719; testflags G 8545, base and ours 7995);
the package list is golden's (config_pkg, cva6_config_pkg,
build_config_pkg).  First difference left: `cva6_config_pkg` line 106:16,
`NOCType: config_pkg::NOC_TYPE_AXI4_ATOP`: golden a constant INT:0 size
64 at 106:16-106:46, ours a ref_obj
`cva6_config_pkg::config_pkg::NOC_TYPE_AXI4_ATOP` (the forward-reference
laws fitted to the file-order compile; the implementer's next step).
OverriddenTableSelect: our bytes are the base's in both modes; first
difference the ref_typespec of `work@top.m_override2.r.g[0].ones_lp`
(13, a generate localparam over selects of an overridden parameter:
the OVS st_gen_for_lp and OVF select gaps).

## 7. The master's held-out cells

- y01: toward golden in both views (parent-free 32 to 7 default, 52 to 11
  elab; above 0).  Left: the instance actual `.A(3'b111 + 3'b001)` (17:19)
  golden keeps, ours folds (the site gap); the overridden A in u1 and
  its reader F (base form); a logic_net typespec parent (older).
- y02: the package order is golden's (p_a p_m p_z p_k p_b) in both views.
  One key above with the parent (`int_typespec 6:13 ^parameter 'M'`, law
  469's role clone, golden 9 base 4 ours 5), parent-free toward golden
  (20 to 19).  First difference left: p_a::fa's `x + A`, golden folds A to
  UINT:3 with a typespec, ours a ref_obj A.

## 8. Predicted movers (written before the gate)

- probe: regressions=0; conversions=2 (v11u227repro BF
  bf10_func_body_stream, v11u487repro VT vt04); only-fresh 218 (the
  implementer's 37, the verifier's 181).
- surelog: regressions=0 conversions=0; FuncStructVal's content moves.
- uhdm2rtlil: regressions=0 conversions=0 (no row moves on the 178 row
  lines run).
- svtests: regressions=0 conversions=0; content may move on rows with
  out-of-order package dependencies.

## 9. Gate and content scan

Gate `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the frozen verified binary: exit 0.

- probe: regressions=0 conversions=2 changes=0 only-fresh=218
  only-committed=0 (EQUAL=68383 NOT_EQUAL=429 SLANG_FAIL=3
  STRICT_NOTEQUAL=2044).  The conversions are bf10_func_body_stream and
  vt04, as predicted.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0.

All four match the prediction.

Content scan against the sweep of the base (pass 803): 70615
STRICT_EQUAL, 2 RAW_STRICT_EQUAL (r11u123canon t07_nested_struct_dag16,
sv-tests tnoc: byte-only), 218 ONLY_SWEEP (the new cases), 31 NOT_EQUAL.
Each NOT_EQUAL row, read against golden in the gate's view (dump
distance with parents; parent-free key distance):

- Converted: v11u227repro BF bf10_func_body_stream, v11u487repro VT vt04
  (7 to 0).
- Toward golden: v11u454repro VL vl12 (41 to 17; parent-free 37 to 1).
- At the base's distance, keys unchanged (package order moved):
  r11u218dec FW f04; r11u227repro FW fw01, fw05, fw06, fw13, fw14,
  fw15, fw18, fw22; r11u232repro OL ol12; r11u401repro PE pe12, pe13;
  v11u227repro BF bf02, bf03, bf12, bf20, bf21, bf23, bf25, bf26, bf33;
  v11u232repro LX lx00 to lx04; surelog FuncStructVal in both modes.
- None is farther from golden, and none loses a golden key.

## Residues

- 469's per-role import clones: golden writes more `int_typespec
  ^parameter` copies than both binaries; the new order adds one in some
  import cells (parent-free nearer golden).
- The overflow law's site and form gaps of section 3 (base bytes).
- 612's package-boundary reader (o22, st_pkg, T612 pkg_ceq) and 612's
  constant `?:` (T612 tern_ceq).
- The forward-reference laws fitted to the file-order compile
  (FuncStructVal's 106:16, y02's `x + A`).

No Surelog bug found: the cycle order and the signed parameter read are
golden's rules, both consistent with Surelog's source (orderPackages'
DFS; the parameter's INT value).

## Landing check (master, land-change 1a)

The verified patch applied on the head it was verified on (every file
equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 367 single-file cells (the 218 gate cases of both
  directories and 149 residue cells; the multi-file residue cells are not
  in this check), each in four views (parse and elaborated, with and
  without `--single-unit`): the 218 gate cases and five residue cells
  STRICT_EQUAL in every view (128 from not equal). 169 to 171 cells per
  view stand nearer to golden by dump lines and the others keep the base's
  distance. One residue cell, OVW wr_tern_ceq_arm (a constant `?:` whose
  arm compares an overflowing sum), has more differing dump lines than the
  base (63 against 46) and stands nearer by object keys: of golden's keys
  it lacks one where the base lacked three, and it holds the same four
  beyond golden.
- 152 held-out cells of earlier landings and of this one, parse and
  elaborated view: 150 keep the base's bytes. `landing/z01` (overflowing
  and fitting sums in port parameters, localparams, a net declaration and
  an instance override) moves from 318 to 88 differing dump lines in the
  parse view and from 555 to 221 in the elaborated one. `landing/z02`
  (five packages declared against their dependency order, read by a
  module) moves from 891 to 239 and from 1035 to 339. Two older held-out
  cells have no golden in the elaborated view (Surelog v2.3 dies of a
  segmentation fault on them).
- By object keys (kind, name, line and column, parent kind), over all
  cells and views: no object of golden's lost. 22 own cells and
  `landing/z02` show a key above golden's and the base's count. Each is
  an object whose parent kind differs from golden's, of a kind the base
  writes with that parent kind too, as the verifier names them above:
  - the package and import cells (PO, POM, the cycles, f22,
    param_copy_reader, `landing/z02`): one to three `int_typespec` under
    a parameter. Golden holds the copy under a ref_typespec and holds more
    copies than both binaries (`landing/z02`: golden 2 under the parameter
    and 7 under a ref_typespec, base 4, landing 5).
  - the select cells (ES, bf14): the substituted enum constant without a
    parent, as golden has it, in two copies where golden shares one (the
    base: two copies under the select).
  - OVW wr_inside and wr_repl (both STRICT_EQUAL): the constant under
    `inside` or the replication stands under the operation where golden's
    has no parent, as on the base.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=2 changes=0 only-fresh=218 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: v11u227repro BF bf10_func_body_stream and v11u487repro VT
vt04. The 218 fresh probe cases read EQUAL. No suite row converts.

Content scan against the head's control sweep: content moved in 249 pairs:
the 218 fresh cases, the 2 converted probe cases, the open row
FuncStructVal in both modes (the package order, as measured above) and 27
open probe cases whose verdict stays. Those 27, measured against golden in
the parse and the elaborated view: every one stands nearer to golden by
dump lines in both views.
