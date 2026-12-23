# v11u634: verifier of pass 634 (six laws of a generate scope)

Base `4bf0ee9b4` (branch `dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`); the
implementer's patch (base `516fd4853`) applied with `git apply -3`, no conflict.  Verifier, slot E.

**Verdict: ACCEPT-WITH-FIX** (every law carries a suite row; three breaks fixed by switched
verifier laws; no law rejected).

## 1. The twelve claimed rows, reproduced on this base

`tests/sweep.sh --corpus uhdm2rtlil --filter <the six>` on the rebased binary and again on the
verified binary: 12 CONVERSIONS, regressions=0.  Each law's switch set alone on the same run
names the law that carries the row:

| row (both modes) | base | carried by (the row falls back when its switch is set) |
|---|---|---|
| gen_scope_two_blocks_same_local | CMP_NOTEQUAL | § loopGenProcLocalBinds634 |
| genscope_comb_automatic_local | CMP_NOTEQUAL | § loopGenProcLocalBinds634 |
| genscope_packed_be | CMP_NOTEQUAL | § genProcCastInForBare634, § defGenPackedNamedScalarStmt634 and § vecTdCloneOpBoundBare634 (each needed) |
| hierpath_packed_elem_field_partsel | CMP_NOTEQUAL | § lvBaseSelRangeTailSplit634 |
| iface_array_elem_member_partsel | CMP_NOTEQUAL | § dottedMacroBoundPretty634 |
| packed2d_ips_read | STRICT_NOTEQUAL file | § vecTdCloneOpBoundBare634 (not a target; the law's module-typedef clause: a `typedef logic [W-1:0]` bound of the per-variable clone) |

## 2. Breaks found and fixed (switched, `fixOn(634, ...)`)

| law | cell | what the implementer's law wrote | fix |
|---|---|---|---|
| § lvSplitOperandAbstains634v (`R11V634_LVSPLITOPND_OFF`), in lvBaseSelRangeTailSplit634 | H h20, h34, h35, h38 (a concatenation Lhs `{sa[1].fa[3:0], ..} = ..`, procedural and continuous) | split the hier_path: a `ref_obj fa` and an unnamed `part_select` golden lacks (golden writes a bare `part_select 'sa'`, no hier_path); idnew 2 to 4 keys a cell | abstain when the path's parent is an operation: base bytes (h36, an increment, never reached the split) |
| § vecTdCloneNetAbstains634v (`R11V634_VECTDNET_OFF`), in vecTdCloneOpBoundBare634 | V f25 (`wire td_t [1:0] vv;`) | unlocated a bound in the clone of the base's EXTRA packed_array_var of a net (golden has no such variable): `constant '' 0:0` golden 0, base 0, ours 1 | abstain on a net: base bytes |
| § defGenSecondDeclSpan634v (`R11V634_DEFGENSPAN_OFF`), in defGenPackedNamedScalarStmt634 | D e17 (`sc_t [1:0] vv, ww;`), e25 | the second declarator's unsupported_typespec spanned `sc_t [1:0] vv,` (to its own name) where golden spans `sc_t [1:0]` | span the type syntax alone on the scalar arm: e17, e25 STRICT_NOTEQUAL to EQUAL.  The struct and enum arms show the same in golden (e22, e24, both at the base's bytes) and are left to their own pass |

## 3. Held-out grid (written before reading the implementer's cases)

Run the way the probe stage runs a case: Surelog `-parse -sv -nobuiltin -nocache` (+ `-elabuhdm`),
ours `dut.sv --single-unit --nobuiltin` (+ `--elabuhdm`), both modes, `prun.sh` with
`SLFLAGS`/`OURFLAGS`.  210 cells (L 33, C 44, D 25, V 44, H 43, N 22).  Default mode on the
verified binary:

| grid | cells | moved | converted | equal after |
|---|---|---|---|---|
| L | 33 | 20 | 20 | 30 |
| C | 44 | 16 | 12 | 30 |
| D | 25 | 14 | 10 (e17, e25 by the fix) | 10 |
| V | 44 | 22 | 3 | 4 |
| H | 43 | 24 | 19 | 23 |
| N | 22 | 2 | 2 | 18 |

Axes varied (each a cell): L: named / unnamed inner block, a local shadowing a module signal, a
genvar, a block parameter; always_comb / always_ff / initial; automatic against static; write
only; two loops with the same local name; nested for-generate; for inside if-generate; an
interface (golden: no elaborated difference, law not reached); a local of a function in the
scope; a vector local read by a part-select; the local in an if condition and a case subject; an
int local; a struct local; a hierarchical read `gl[1].pr.tv` from outside; the scope's own
variable inside a procedural for; a block local inside a procedural for; an outer-scope
variable; scalar net, array net and array variable, read whole, by element and inside a for.
C: the cast in the for body, condition, init and step, nested for, for in begin/end, for in a
while; while, do-while, repeat, foreach, forever; operand a module port, the loop variable, a
block local, a generate-scope variable; `8'`, `int'`, `signed'`, a typedef, a parameter, a
package-qualified and an operation width; always_comb, always_ff, always `#1` / `@(..)`, initial
(top, delay, for, while, repeat, forever); if-, case- and for-generate; a function in the scope;
outside any generate; a for-generate continuous assignment.  D: `logic [1:0]`, 1-bit `logic`,
`bit`, `logic signed`, `reg`, `int`, a typedef chain; if-, for-, nested generate; an
initializer; a module-level import, a package-qualified name, a unit typedef, a unit typedef
shadowed by the module's (with the same and another width); a parameter range; no packed
dimension; an unpacked dimension; two declarators; a net; an interface.  V: the bound `8-1`,
`W-1`, `pk::W-1`, imported `W-1`, a macro, a macro to an operation, `$clog2(N)-1`, a bare
parameter, a ternary, a unary, a function call, a cast, `2*4-1`, `8'd8-1`, `'h8-1`, an operation
in the low bound, `(8-1)`; the typedef in a module, the compilation unit, a generate block, an
interface, a package (imported and qualified), an included header (unit and module); two
variables, two declarations, the typedef also used plain, module and generate users, a port, a
function local, a struct member, a net.  H: a procedural, continuous and nonblocking write, a
compound `|=`, an increment, a concatenation Lhs (one, two, nested, continuous), a stream Lhs;
the index a literal, a parameter, a package parameter, a sized literal, a variable, a genvar; the
bounds literal, a parameter, a package parameter, hex, sized, a macro; `+:` / `-:` with literal,
parameter, variable, sized and package width; a bit-select tail; two members; a 2-D base; a
middle select; a packed array of structs; an unpacked struct; a task body; an if and a for body;
for-generate always and assign; a task output argument; an output port connection; interface
array, instance array and generate-block element bases.  N: the macro in the high bound, the low
bound, both; to an operation with and without parentheses, to another macro, to a module
parameter, a package-qualified and an imported parameter, `$clog2`, `$bits`, a ternary, a sized
and a hex literal; a macro with an argument; a macro from an included file; no macro; a struct
array, a generate-block element, a scalar interface, a write, an indexed part-select.

What every cell still has in common: one top module named `top`, one file (except the include
cells), Surelog run on that file alone.

Object reading (`idnew.py golden base ours`, both modes, every moved cell): nothing on any cell
after the fixes except, read per key:
- H h06, h08 (a package-qualified index or bound): `ref_obj 'fa'` / `part_select ''` under a
  hier_path named `sa[pk::P]...`; golden has the same objects under `sa[1]...` (golden
  substitutes the package parameter in the NAME, a difference of the base).  Structure = golden.
- H h07, h22, h23 (elab): the split applied to the base's own extra process copies (present in
  the base, unreachable, STRICT_EQUAL both); h07 an `operation` the base keeps where golden's
  elaborated copy folds.  Not created by the law.
- V f04 (imported bound), f07 elab: `constant '' 0:0` golden 2, base 2, ours 3: the law's
  constant is golden's reachable one (the dumps agree there); the base already carried one
  unlocated constant golden does not have in the same place.

## 4. Clause verdicts (the full tables: tools/probe/r11u634repro/CLAUSES and this directory's CLAUSES)

- § loopGenProcLocalBinds634: kept.  The array-net clause had a pair (l31/l25) that varied the
  assignments too; measured on a diagnostic binary with the clause switched off: a27 (`wire nw
  [2]`, read whole) goes STRICT_EQUAL to CMP_FAIL (an `array_net` actual golden lacks), a28 (the
  same with `logic`) golden binds the array_var.  The pair is now a27/a28.  Gaps: an interface's
  for-generate, a function local, a struct local (base bytes).
- § genProcCastInForBare634: kept.  Boundary: a FOR statement (body, header, nested, inside a
  while); while, do-while, repeat, foreach and if bind as the top level does.  The generate scope
  is the base arm's context, not a clause of this law.  Gap measured: in an `initial` process
  golden leaves the operand bare at EVERY depth (top level, after a delay, while, repeat,
  forever: b30, b31, b38, b39, b24); the base binds there (not this law: the implementer's
  forever/while reading was the initial process).
- § defGenPackedNamedScalarStmt634: kept, with the span fix.  Boundaries: a unit typedef of the
  same name decides it even when the module's own shadows it (e01/e26: golden writes the unit
  shape); a module-level import and a package-qualified name behave as the implementer listed.
  Gaps: an `int` typedef (golden writes the statement, e05), an initializer (golden's statement
  has the Rhs; the shared arm writes none, struct arm the same).
- § vecTdCloneOpBoundBare634: kept, with the net fix.  The compilation-unit clause ("a
  package-qualified name in the bound") is a real boundary (u02 against u01, minimal) but
  NARROWER than golden: an imported package parameter is bare in golden too (u03, abstained,
  base bytes).  The file is not the boundary: the same in an included header (n01, n02, n04).
  The Scr1 macro shape is u04 / n04: golden keeps the location, the law abstains.  Golden's
  constant is one per variable clone (f17, f18: two variables, two constants; both match).
  Gaps: an interface typedef (golden bare, the clone is not built there), a parenthesized,
  unary, cast or call bound (golden bare, the law reads binary operations only).
- § lvBaseSelRangeTailSplit634: kept, with the operand fix.  Gaps: `+:` with a parameter or
  variable base (golden splits, h41, h12), a variable index base (h10), an interface-array
  element (golden splits, h31, N n21).
- § dottedMacroBoundPretty634: kept.  The 22 cells are base bytes except n06 (a macro to a macro)
  and n11 (a macro with an argument), both converted.  An imported parameter and `$bits` are
  substituted by golden (n09, n14), base bytes.

## 5. `--single-unit`

The implementer's 103 cells run both ways (with and without `--single-unit`, Surelog with and
without `-sv`), both modes, on this base: no cell's verdict differs between the two ways
(d11_structtd_pdim reads CMP_FAIL / STRICT_EQUAL elab both ways, pristine = patched).

## 6. Switch-off identity

314 cells (this grid's 211, the implementer's 103), both modes: the verified binary under
`R11U634_OFF=1`, and under the six law switches set together, writes the pristine binary's
bytes on every cell (1256 comparisons, 0 differ).  The verifier laws sit inside the laws'
predicates, so the pass switch covers them.

## 7. Predicted movers (written before the gate)

- uhdm2rtlil, both modes: the six rows of section 1 to EQUAL.
- probe: r11u581repro PR/p7_vararr, v11u576repro TD/k2portmod, v11u581repro V/v17_pkarrvar
  convert (the implementer's measurement); the new cases of r11u634repro and v11u634repro read
  EQUAL or STRICT_NOTEQUAL (only-fresh).
- surelog: none (Scr1SvTests stays EQUAL: u04 / n04 shape).
- svtests: none predicted by name; casts in for loops and part-selects written on struct-array
  elements in generate scopes can move content of open rows.

## 8. Gate and content scan

Gate on the frozen verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`:
exit 0.

    probe:      regressions=0 conversions=3 changes=0 only-fresh=197 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=12 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Probe conversions: r11u581repro PR/p7_vararr, v11u576repro TD/k2portmod, v11u581repro
V/v17_pkarrvar (STRICT_NOTEQUAL file to EQUAL, as predicted); only-fresh 197 = the 76 cases of
r11u634repro and the 121 of v11u634repro.  uhdm2rtlil: the twelve rows of section 1.  The
committed cases of passes 622 and 626 (generate-scope selects and continuous assignments) stay
EQUAL (no probe regression).

Content scan against the control sweep of the base (`scripts/content_scan.sh`): 419 pairs moved
in content.  197 ONLY_SWEEP (the new probe cases); the 15 gate movers (12 uhdm2rtlil rows, 3
probe cases); 4 RAW_STRICT_EQUAL (Tnoc both modes and its sv-tests row, a probe case); ApbSlave
STRICT_NOTEQUAL col both modes and 197 NOT_EQUAL rows at the checkout path (UVM, constraint and
ibex / prim rows), the known noise of a worktree.  The noise was shown untouched: the pristine
binary rerun in this worktree on every suite noise row (47: ibex / prim both modes, MiniAmiq,
Scoreboard, SeqDriver, SimpleUVM, ApbSlave, Tnoc) and a spread sample of 27 sv-tests rows (every
sixth), compared with the gate's database under `uhdm-strictcmp --canon-fullname 2`: 72
STRICT_EQUAL, Tnoc's two a canonical-walk overflow (raw STRICT_EQUAL in the scan).

Open rows whose content moved (no verdict shows them; read against golden, dump lines golden
against control / golden against ours, idnew golden-control-ours):

| row (both modes) | law | default | testflags | idnew |
|---|---|---|---|---|
| genscope_fifo_dyn_write | § defGenPackedNamedScalarStmt634 (the def-view statement of `fifo_mem_q`) | 595 to 578 | 545 to 528 | none |
| genscope_member_partsel_func_bound | § loopGenProcLocalBinds634 (`mo`, `hi` bound per iteration) | 268 to 260 | 218 to 210 | none |
| struct_unpacked_array_member_genvar | § loopGenProcLocalBinds634 (`next_c`, `load_next_c`) | 524 to 500 | 474 to 450 | none |

All three toward golden; these are the uhdm2rtlil rows whose bytes moved while their verdict
stayed not equal (where a downstream verdict could move).

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 632 without a
conflict. On the landing binary, 25 cells under `landing/`, default
and elaborated mode, read by verdict, by `idnew.py golden base
patched` and by the list of all objects. Every cell of the
verifier's grid is one top module in one file; the held-out cells
put each law's construct where that grid did not: in a child module
instantiated twice, in a child whose parameter is overridden with
two values, in a child inside the parent's generate block, and
with another form of the type or of the bound:

- the block local (la1 to la5): a parameterized child twice, a
  child in the parent's for-generate, a local with an initializer,
  two locals where one reads the other, an always_ff in a child;
- the cast in a for (ca1 to ca4): a child twice, a parameter as
  the cast's width with two overrides, a `signed'` cast, an `int'`
  cast;
- the packed variable of a scalar typedef (da1 to da4): a child
  twice, a typedef whose range reads an overridden parameter, a
  `bit` typedef, a signed typedef;
- the operation bound of the typedef clone (va1 to va4): a child
  with two overrides, a product, two parameters in one bound, a
  child in the parent's generate block;
- the written range tail (ha1 to ha5): a child twice, a package
  struct, a parameter as the high bound, nonblocking writes in a
  child's always_ff, a module-scope struct typedef;
- the macro bound (na1 to na3): a plain macro in a child, macro
  arithmetic, a macro with an argument in a child twice.

Result, default mode: 15 cells convert to STRICT_EQUAL, two go from
CMP_FAIL to STRICT_NOTEQUAL (ca2, the parameter as the cast's
width: a name remains; ha3, the parameter as the high bound: a
full name remains), six move toward golden and stay open (da1,
da2, da3: a child or a `bit` typedef; ha1, ha2: a child twice and
a package struct; va1: two overrides), two are equal before and
after (ca3, na1). Elaborated mode alike (eight convert, nine are
equal before and after). No cell is right before and wrong
after, and no count of objects beyond golden or of golden's
objects missing rises in any cell.

idnew prints nothing in default mode. In elaborated mode it prints
two keys in ha1, ha2 and ha3: the member reference and the unnamed
part-select the law writes, in the extra copies of the process
that our elaborated output already holds beyond golden (nine
hier_paths where golden has five in ha1); the base held a named
part-select in each of the nine, golden holds none, and the
objects beyond golden fall by one or two. That is the residue the
verifier names for h07, h22 and h23. The object lists of the
landing binary equal those of the verifier's binary on all 25
cells.

Clause pairs rerun on the landing binary, sources diffed: l01_for_lbl
/ l03_if_named, c03_cmp_infor / c02_cmp_nofor (this pair also
changes the compared operand from the loop variable to a literal;
the for boundary alone stands on the verifier's cells in while,
repeat and if bodies), d01_modtd_pdim / d03_unittd_pdim (one line
moved: the typedef in the module or in the compilation unit),
v01_gen_expr / v04_gen_lit, h02_mod_lhs_psel / h05_mod_rhs_psel,
n01_iface_macro_clog2 / n02_iface_nomacro, and the verifier's
h35_concat_one / h01_comb and e17_twovars / e01_vec2: each reads
as its clause says.

### The landing gate

The full gate on the landing binary: exit 0, regressions=0 on all
five stages.

- uhdm2rtlil: gen_scope_two_blocks_same_local,
  genscope_comb_automatic_local, genscope_packed_be,
  hierpath_packed_elem_field_partsel and
  iface_array_elem_member_partsel, both modes, CMP_NOTEQUAL to
  CMP_EQUAL; packed2d_ips_read, both modes, STRICT_NOTEQUAL to
  CMP_EQUAL.
- downstream: hierpath_packed_elem_field_partsel EQUIVALENT to
  IDENTICAL; no verdict moved away.
- probe: 3 conversions (r11u581repro PR/p7_vararr, v11u576repro
  TD/k2portmod, v11u581repro V/v17_pkarrvar), 197 new cases equal.
- Surelog suite and sv-tests: no status change; no database of the
  Surelog suite moved a byte.

Bytes against the control sweep of the head: the promoted rows and
three open uhdm2rtlil rows, both modes each, read against golden
by the list of all objects: genscope_fifo_dyn_write (golden's
objects missing fall from 8 to 4, the objects beyond golden stay
at 28), genscope_member_partsel_func_bound and
struct_unpacked_array_member_genvar (object lists unchanged; the
bindings of the block locals move to golden's); no key beyond
golden and the control in any of them. The content scan reads no
other pair as moved.
