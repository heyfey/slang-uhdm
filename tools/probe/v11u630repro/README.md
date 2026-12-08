# v11u630: verification of pass 630 (caConcatReduceOperands630)

Verifier, slot B, base `794be696d` (the implementer measured on `ae1472f5f`; pass 627 landed
between, the patch applied with `git apply -3`).  Direction in every diff: LHS / `<` / golden =
Surelog; RHS / `>` = ours.

## Verdict

**ACCEPT-WITH-FIX.**  The law `caConcatReduceOperands630` reproduces golden's whole-Rhs
concatenation reduce where it fires, and the target converts, but four places were wider than
golden or (by the master's instruction) collide with other passes.  Four verifier laws narrow it;
every one only makes the law abstain (the earlier decision, the base's bytes, stands):

| law (switch) | what broke on the implementer's binary | fix |
|---|---|---|
| § caConcatReduceUntypedParam630v (R11V630_UNTYPED_OFF) | **right -> wrong**: an untyped parameter whose default is not a plain literal (`A = -5`, `2 + 3`, `1 << 3`, `$clog2(16)`, `2 * 3`, `1 ? 5 : 6`, `4'd3 - 4'd1`, a localparam `= -5`, a child's `A = -1` not overridden): golden's elaborated value is a 64-bit INT/UINT, the concatenation keeps (cells B/b02, b03, b05, b06, b07, b21, b25, b26, O/o15, A/a14, a15); and wrong values where golden folds otherwise (`'h5`, `'1`: size -1, golden BIN:0; single-operand `{A}` over `-5`: 64 bits) | an untyped (no type, no signing, no range) parameter is read through its DEFAULT initializer with the law's own operand rules: a plain literal, a concatenation or a replication keeps the type width; a 64-bit integer result is 64 (keeps in a concatenation of more than one operand); an unsized based or unbased default abstains; an OVERRIDDEN untyped parameter has an unknown size (golden: 32 bits over `5`, `-5`, `2+3`, a longint, `64'd5`; 8 over `8'd5`; keeps over a default `-1` or `4'd1`) and abstains unless read under an operator whose width does not read it (`&A`, `A == 1`) |
| § caConcatReduceParamScope630v (R11V630_PSCOPE_OFF) | **right -> wrong**: a class parameter `{C#(5)::M, 1'b0}`, `{C::M, 1'b0}` folds where golden keeps (L/l25) | only a module's, a package's and the compilation unit's parameters are modelled |
| § caConcatReduceUnknownBits630v (R11V630_XZ_OFF) | wrong constant: an x / z / ? digit (`{A, 4'bx01z}`, `A = 4'b1x0z`, `4'hz`) under a left side WIDER than the concatenation: golden's constant is sized at the left side with a decompile, ours the reduce's BIN at the operand widths (A/a20, a45, a46) | abstain there; with the left side as wide or narrower (`4'hx` into 5 bits, implementer's C/c27) golden is the reduce's BIN and the law still folds |
| § caConcatReduceCastTernAbstain630v (R11V630_CASTTERN_OFF) | none (golden folds `{8'(A), 1'b0}` and `{A == 3 ? A : 0, 1'b0}` as the law did), but the master's notes reserve these operands for passes 629 (size cast leaf) and 625 (ternary arm) | a cast or a conditional operand abstains at the base's bytes; the implementer's P/p26_cast and P/p27_tern_sized move to `tools/probe/r11u630repro` as residues |

With `R11V630_OFF=1` (or all four switches) the verified binary writes the implementer's bytes;
with `R11U630_OFF=1` or `R11U630_CATREDUCE_OFF=1` the pristine binary's bytes: 344 cells x 2
modes (default, `--elabuhdm`) = 688 databases, 0 differ in each of the three checks.  Each
verifier switch alone moves only its own cells (PSCOPE 2 cells, UNTYPED 35, CASTTERN 7, XZ 10).

## Reproduced

* uhdm2rtlil `fold_one_bit_op_width` default and testflags: CMP_NOTEQUAL -> CMP_EQUAL on the
  implementer's binary rebuilt on 794be696d (filtered stage run) and on the verified binary
  (gate below).  `param_int_types` (the old "parameter concatenations stay operations" test,
  37e96df8c, no committed case) stays CMP_EQUAL both modes: the gate answers for it.
* The implementer's 96 cases: 75 under tests/probe EQUAL, 21 residues not equal, as reported.
* Not reproduced: "`--elabuhdm` byte-identical to the base on every cell".  54 of the
  implementer's 96 cells differ from the base under `--elabuhdm`; golden built with
  `-elabuhdm` reads them STRICT_EQUAL (the same conversions as the default mode).  On the
  verified binary: every cell of the battery has the same verdict pair in both modes
  (167 converted, 0 right -> wrong in each mode; `grid/cells_default.txt`,
  `grid/cells_elabuhdm.txt`).  So the two modes agree: golden's elaborated `-elabuhdm` model
  holds the same unlocated BIN constant (e.g. V/u01, Z/z01, A/a01, C/p01_add, L/l13).

## Held-out grid (built before reading the implementer's cases)

`grid/gen.py <out> <table>` writes one `dut.sv` per line of `A.txt` (the operand's type and
value form: 66 cells), `B.txt` (untyped parameters: 28), `C.txt` (operators, literal-only and
over a parameter: 67); the hand-written grids L (where the concatenation stands: 28), O
(overrides, child instances: 17), V (the verifier laws' pairs: 27), Z (x / z digits against
the left side's width: 13), X (2 checks of the base).  Cells: `cases/` here (residues) and
`tests/probe/v11u630repro/cases/` (equal on the verified binary).

Axes varied: the parameter's type (int, longint, int unsigned, longint unsigned, integer,
shortint, byte, bit, bit/logic of 1, 8, 63, 64, 65 bits, signed vector, typedef, type
parameter, struct, struct member, enum, real, untyped with every literal and expression form,
`signed` without a range); its kind and home (parameter, localparam, body localparam,
package qualified and imported, `$unit`, class, port-list and body, overridden by a literal, a
negative, an expression, a sized literal, a longint, a parameter, defparam; child once,
twice with the same and different values, instance array, grandchild); the value (in range,
truncated, negative, x / z / ? digits in hex and binary, leading x); the operand form (sized,
unsized, based-unsized, unbased, octal, signed, negative sized, 63/64/65-bit sized decimal,
x/z, string, every unary and binary operator including `~^`, `===`, `->`, `==?`, `>>>`,
`+`, casts `N'()`, `signed'()`, `$signed`, `$unsigned`, `$bits`, `$size`, `$high`,
`$clog2`, replications with constant and parameter counts, nested concatenation, streaming,
bit-, part- and indexed part-select, ternary); the position and number of operands (1, 2, 3,
9; first, middle, last); the total width (1, 5, 33, 65, 130 bits); the left side (wider,
as wide, narrower, a part-select, an unpacked element, a net declaration, delay, strength,
two assigns in one statement, two equal assigns); the site (module, generate if / for,
interface, port connection, always_comb, a partial right side `{..} + 1`, `c ? {..} : 0`,
`~{..}`).  What every cell shares: one file, `dut` as top, the output port a `logic` vector
(L/l13 and l17 flip it to `wire`), and the operand named `A` (L/l10, V/s01 and C/p22 rename).

Coverage, default mode (the same in `--elabuhdm`): 245 held-out cells; golden differs from
the base in 187; the verified law makes 115 of them STRICT_EQUAL, 0 cells go right -> wrong.
The 72 left are the named abstentions above and the implementer's (generate scope, interface,
port connection, partial right side, function call, `$size` / `$high` / `$signed`, `~^`,
`===`, `->`, `==?`, `+` with no sized operand, 65-bit `-`, enum constants, struct members,
x / z under a wider left side, overridden untyped parameters, casts and conditionals) and
causes outside the law where its constant is already golden's (B/b08, b15, L/l26, O/o17: the
concatenation matches, a typespec of the parameter differs).

## Objects (idnew golden base verified, both modes)

`idnew.py` prints nothing on every cell the law moves, except keys that are the base's own:
* O/o10, O/o17, L/l10 (`constant '' 0:0 ^-`): the replaced operation, its operands and their
  references are gone (base -> verified removes the `operation ^cont_assign`, its `constant
  ^operation`, `ref_obj 'A'`, the `ref_typespec`), the fold adds the one parentless constant
  golden has per assignment; the count passes golden's because the base already held one
  parentless constant more than golden (a range / import typespec copy), unchanged.
* C/c08 (`int_typespec ^-`), C/c20, C/c40, P/p33 (`constant 2:15 ^operation`): the KEPT
  operation's signed-literal typespec and `$bits` constant carry a parent golden lacks; the
  base writes the same for its own kept concatenations (X/x01 `{4'sd3 >>> 1, A}`, X/x02
  `{$bits(w), A}`, unchanged by the pass).
* `--elabuhdm`, the literal-only cells the law now KEEPS (`{4'd3 - 4'd1, 1'b0}`, C/c02..c10,
  c28, c34..c36, P/p31): one more inner `operation ^operation` than golden, unreached (the
  dumps are equal); the base's elaborated copy of any kept concatenation holds the same
  (C/p02_sub, P/p04_sub, pristine = verified bytes).

## Gate prediction (written before the gate)

* uhdm2rtlil: CONVERSION fold_one_bit_op_width default, testflags.  Content: param_unit_narrow_fold
  (both modes) toward golden (typed `$unit` parameters, not touched by the verifier laws).
* probe: only-fresh = the new cases (73 of r11u630repro, 122 of v11u630repro), all EQUAL; no
  other probe row moves.
* surelog, svtests: no verdict mover.

## Gate (verified binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen verified binary:

* probe: `regressions=0 conversions=0 changes=0 only-fresh=195` (73 + 122 new cases, all EQUAL)
* surelog: `regressions=0 conversions=0 changes=0`
* uhdm2rtlil: `regressions=0 conversions=2 changes=0`: CONVERSION fold_one_bit_op_width default
  and testflags (predicted)
* svtests: `regressions=0 conversions=0 changes=0`

Exit status 1, from one check only: `law index STALE`.  Three evidence cases
(`tools/probe/v11u630repro/cases/N/n01`, `N/n02`, `A/a02`, the replacement pairs of two
implementer clauses) were added after `law_index.py` ran and before the queued gate started;
no stage reads them.  After regenerating the index a probe run on the same binary prints `law
index current` (clause table included) and exits 0.

param_unit_narrow_fold (open, both modes): the elaborated `assign new_pc = {A_RST_VAL,
{ZERO_BITS{1'b0}}}` is now golden's unlocated `BIN:...111000000` size 32 where the base wrote
the operation; dump lines against golden 388 -> 346 (default), 338 -> 296 (testflags); idnew
prints nothing; the replaced operation, its ref_objs and the nested replication are gone.

## Content scan (gate against the control sweep of 794be696d)

400 pairs differ in bytes; 195 are the new probe cases (ONLY_SWEEP); 209 are listed as moved in
content (11 Surelog suite, 40 uhdm2rtlil, 157 sv-tests, 1 probe).  The pristine binary rerun in
this worktree on each non-probe row's own command line (`strictcmp --canon-fullname 2` against
the gate's database): 201 STRICT_EQUAL (the checkout's path in `__FILE__` strings and ApbSlave's
column: the pass did not touch them; all 157 sv-tests rows among them), 3 Tnoc databases RAW
STRICT_EQUAL in the scan itself (too large for the canonical walk), and 4 moved by the pass:
fold_one_bit_op_width (the conversion) and param_unit_narrow_fold (toward golden, read above),
both modes.  The probe row (r11u123canon t07) is RAW_STRICT_EQUAL.  No open row moved away from
golden; no sv-tests row moved in content.

## Landing check (master, land-change 1a)

Held-out cells written at landing on the axis this grid varied least
(every cell above has one parameter named `A` in a module `dut`): two
and three parameters of different types in one concatenation, the same
parameter twice, a parameter beside a localparam, a derived localparam
and a package parameter, a parameter that also sizes the port, an
internal net and an internal variable as the left side, two
concatenations in one module, a folded one beside a kept one, a child
with an override beside the top's own concatenation, a child whose
override is the parent's parameter, bit-selects of a parameter, a
replication beside a second parameter. 32 cells under `landing/`, both
modes, read by verdict, by `idnew.py golden base patched` and by the
list of all objects (the objects ours has and golden lacks, and the
reverse, base against patched):

- 29 cells: golden differs from the base (the base keeps the
  operation); the patched binary reads STRICT_EQUAL in both modes.
- a07_vec_longint (a longint operand beside a vector: golden keeps)
  and a26_noparam_port_literals: STRICT_EQUAL before and after, the
  base's bytes.
- a25_pkg_and_port (`{pq::PG, H}`): open before and after, nearer
  golden (objects beyond golden 6 to 2, golden's objects missing 2 to
  1 in default mode; dump lines against golden 30 to 8, in elaborated
  mode 57 to 8): the concatenation is golden's constant; what remains
  is the package parameter's own typespec, not this pass's ground.
- idnew prints nothing on any cell in either mode; in no cell does a
  count of objects beyond golden or of golden's objects missing rise.
  In elaborated mode the equal cells hold the base's unreached objects
  (11 before, 5 after per cell).

One pair per law rerun, sources diffed: a65_longint_one /
a02_longint (`{A}` against `{A, 1'b0}`: golden one concatenation
against two), s01_class_lp / s02_pkg_lp (`class` against `package`:
golden keeps against folds), u01_untyped_lit / u02_untyped_neg (`= 5`
against `= -5`), z01_hx_w5 / z02_hx_w128 (the left side's width): each
differs in the clause's property alone and golden differs across it
as the clause says; the two cast cells of the abstention law stay at
the base's bytes.

### The landing gate

Full gate on the landing binary (the verified tree on the head, the
same bytes as the verifier's binary on the 32 landing cells): exit 0,
`regressions=0` on all five stages. Movers: CONVERSION
fold_one_bit_op_width, default and testflags (uhdm2rtlil); 195 new
probe cases, all EQUAL. Bytes against the control sweep of the head:
Surelog suite 0 of 1242; uhdm2rtlil 4 of 3132 (fold_one_bit_op_width
and param_unit_narrow_fold, both modes); downstream 2 of 1570 (the
same two tests). param_unit_narrow_fold stays open and is nearer
golden in both modes (objects 249 to 244 against golden's 234 in
default mode, 165 to 160 against 150 with the test's flags; no key
beyond golden and the control); its downstream verdict goes from
EQUIVALENT to IDENTICAL. Content scan over the four stages that keep
databases: the four uhdm2rtlil rows above and nothing else (195 new
cases; one large database compared by the raw walk, equal).
