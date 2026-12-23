# v11u629repro: the verifier of pass 629

Pass 629 (implementer: tools/probe/r11u629repro/README.md) lands three laws:
§ boundLeafValueKind629, § uniqOvPlainEnc629, § caCastLeafFold629. The
verifier's base is the implementer's patch applied with `git apply -3` on the
branch head after pass 627 landed (the implementer measured one landing
earlier). The verifier found three breaks on legal SystemVerilog, fixed each
with a switched law of its own, and gives every law a verdict.

| law | verdict |
|---|---|
| § uniqOvPlainEnc629 | ACCEPT-WITH-FIX (§ uniqOvSignKw629v, § uniqOvGenPlacedUnsized629v) |
| § boundLeafValueKind629 | ACCEPT-WITH-FIX (§ boundLeafGenScope629v) |
| § caCastLeafFold629 | ACCEPT (gaps named, no break) |

## 1. Reproduction

- The rebased binary (`build/slang-uhdm` of the slot = the frozen
  `rebased.bin`, same md5) and the pristine binary of the base: with
  `R11U629_OFF=1` the rebased binary writes the pristine bytes on all 72
  implementer cases in both modes (144 / 144).
- The four target rows (`verify_golden.py --corpus uhdm2rtlil --mode both`):
  paramod_override_inlined_localparam and paramod_wide_array_param read
  CMP_EQUAL / strict equal in both modes on the patched binary, CMP_NOTEQUAL
  on the pristine binary (the baseline's status). yosys_issue_6406_sv_casts
  stays CMP_NOTEQUAL in both modes.
- yosys_issue_6406_sv_casts, all objects: `idnew golden base patched` prints
  nothing in either mode; the per-key counts of the patched database equal
  the base's key for key (default 854 objects, testflags 770; golden 866 /
  782): the law changes fields of constants the base already holds
  (`UINT:254` -> `INT:-2`, `INT:0` -> `INT:256`, `UINT:251` -> `INT:-5`, as
  golden). What remains is the implementer's reading: golden's standalone
  copies of the `signed_byte` / `unsigned_byte` logic_typespecs and their
  ranges (one more each), and the union member's logic_typespec parented at
  a ref_typespec in golden where ours is parented at the typespec_member.
- The committed cases of passes 22, 23, 27, 622, 623 and 626 and their
  verifiers (999 cases, both modes): byte-identical between the pristine and
  the patched binary (1998 / 1998): no committed case of the functions this
  pass shares (`caFoldEnc27`, `genTernInt64Eval22`, `foldBareParamBoundIn`)
  moved.

## 2. Breaks found and fixed

Every cell is judged by all its objects (idlist per key: golden, base,
patched; `idnew` = a key the patched database has more of than both golden
and the base) and by `uhdm-strictcmp --parent 2`, in both modes.

1. **§ uniqOvPlainEnc629, signing keyword.** `parameter signed B = 1` /
   `parameter unsigned B = 1` overridden with `'d3` / `'h3` in a uniquified
   child (two instances, a generate-placed child, a child holding a
   generate block): STRICT_EQUAL on the base, CMP_FAIL under the law, three
   objects golden lacks (a second constant with its ref_typespec and
   int_typespec). Golden writes the same constant in the plain and the
   uniquified child, so the law's claim holds; but the plain arms are wrong
   for such a parameter (sig_one_ud / uns_one_ud, a residue of the base) and
   the uniquified arm right. `isRangedUntypedParam` does not see a signing
   keyword. Fix **§ uniqOvSignKw629v** (`R11V629_UNIQOVSIGNKW_OFF`): the law
   abstains on an untyped parameter with a `signed` / `unsigned` keyword.
   Cells: 15 right-to-wrong per mode in the verifier's grid, all back to
   the base's bytes.
2. **§ uniqOvPlainEnc629, a generate-placed child whose override the plain
   arm writes unsized.** `parameter B = 1+1` (or `= A`, `= 'd1`, `= 4'd1`)
   with `.B('d3)` on a child placed in a generate block, elab mode: the
   plain arm writes `INT:3` size -1 with no typespec, and UHDM's
   `clone_tree` copies a size -1 constant per copy of the generate scope
   (templates/clone_tree.cpp:295): the patched database holds one more
   param_assign constant per instance than the base (op_genp_bare: golden
   0, base 1, law 2; op_gfor_op: STRICT_EQUAL with two unreached constants
   golden lacks). Golden's constant is resized by the reading continuous
   assignment before the clone (the base does not reproduce that reuse for
   a -1 constant: op_plain_bare, a residue of the base in a plain child).
   Where nothing reads the parameter golden copies it as the law does
   (op_genp_none: the law converted it). Fix
   **§ uniqOvGenPlacedUnsized629v** (`R11V629_UNIQOVGENUNSZ_OFF`): in a
   generate-placed child, a plain-arm result of size -1 with no typespec
   is written as the uniquified arm wrote it (the base's bytes in content).
   Over a plain literal default (`B = 1`) the constant carries the
   parameter's int_typespec, no copy is made, and the law stands (OU
   genp_ud, gfor_ud, gif_ud convert).
3. **§ boundLeafValueKind629, a connection in a generate scope.** The leaf
   is matched by NAME in the instance's param_assigns. A generate block's
   own `localparam H = I+2` shadowing the body's `localparam H = 2**I`
   (same digits): golden UINT:4 (the block's), the law copied INT:4 from
   the body's; judge-equal on the base (STRICT_NOTEQUAL line), CMP_FAIL
   under the law (BG gen_shadow). And golden keeps the bound's reference
   unfolded in a generate scope at all (BG gen_outer; the base folds it,
   its own residue). Fix **§ boundLeafGenScope629v**
   (`R11V629_BOUNDLEAFGEN_OFF`): the law abstains when the connected
   instance stands in a generate scope of its body (flag
   `boundLeafGen629v()` in LawState.h, raised at the part-select HighConn
   site only).

No break was found for § caCastLeafFold629 (720 cells, both modes, no
object added, no right-to-wrong cell).

## 3. The attack grid (held out: built from the construct's axes before
reading the implementer's cases; generators under grid/)

| grid | cells | axes |
|---|---|---|
| VU | 160 | uniquification (one, same value twice, two values, three, one overridden + one default, instance array, generate-for, generate-if, child holding a generate block, a nested child re-passing the value) x actual (unsized decimal, `'d`, `8'h`, negative, parent parameter, `+`, `*`, `-`, `<<`, ternary, string, real, past 32 bits, past 64 bits, cast, `$clog2`) |
| VF | 288 | formal (literal default, reference default, operation default, ranged, typed, no default, `signed`, `'d` default, sized default, a localparam derived from it, a body parameter, a wide default) x uniquification x actual |
| VK | 60 | interface and program children |
| VS | 32 | positional, defparam (one and two instances) |
| VY | 136 | `signed` / `unsigned` keyword; the parameter's reader (none, a bare continuous assignment, an operation, a variable initializer, two assignments, one in the child's generate block, a select target, an always_comb) x default form x placement |
| PR | 10 | minimal pairs |
| BF | 133 | the localparam's operator (power, add, mul, sub, div, unary minus, `$clog2`, shift, or, and, mod, literal, ternary, cast, `$bits`, xor, a reference, `$signed`, `$unsigned`) x declared type (int unsigned, int, none, integer, logic [7:0], shortint, longint) |
| BB | 72 | the bound's shape (`[H-1:0]`, `[H+1:2]`, `[11:H-2]`, both bounds, nested, `+:`, `-:`, bit select, bare) |
| BX | 72 | the child twice, the connection in a generate block, the leaf a parameter port overridden once / twice |
| BS | 11 | two parameters of the same digits and different kinds in one bound (both orders), generate shadowing (both orders), the outer parameter read in a generate block, a top-level module, a nested child, an output connection, a negative value, a package parameter, an interface member |
| CE | 336 | the operator around the cast (28 forms: sub, add, mul, div, or, shl, not, eq, ternary arm, concatenation, bare, two casts, cast of an operation, unary minus, mod, xor, left literal, guarded ternary, `W'`, `signed'`, `unsigned'`, power, `&&`, `>>>`, parentheses, literal operands) x the parameter type (12 types) |
| CW | 168 | the cast width (1, 8, 32, 33, 64, 65; literal and parameter width) x the target width (1, 8, 16, 32, 33, 64, 65) x sub / add |
| CS | 144 | the scope (module, generate-if, generate-for, a child instance, an interface, localparams) |
| CV | 72 | the parameter's value (0, 1, -1, 127, 128, 255, 256, 65535, -128, int max, int min, -3) |

What every cell shares and the cell that flips it: one source file (no
cell flips it: single-file only); the module named `top` as the only top
(BS top_level: the law in a top module); unconnected outputs in BL (BS
out_port); one instance of the leaf (BX twice, port2); the override always
named in VU / VF (VS positional, defparam); the child's reader a bare
continuous assignment (VY readers).

Final binary, per mode (default / elab): no cell with an object golden and
the base both lack, no key moved away from golden, no right-to-wrong cell.

| law | cells | golden differs from the base | converted |
|---|---|---|---|
| § uniqOvPlainEnc629 (VU VF VK VS VY PR VX) | 691 | 341 / 341 | 73 / 73 |
| § boundLeafValueKind629 (BF BB BX BS) | 288 | 218 / 56 | 87 / 11 |
| § caCastLeafFold629 (CE CW CS CV) | 720 | 557 / 557 | 301 / 301 |

(Most of the cells where golden differs from the base differ for other
reasons: the base's residues for big, real and string overrides, a typespec
kind, a ternary.)

## 4. Clause table (verdicts)

The implementer's table (tools/probe/r11u629repro/CLAUSES) stands with
seven pairs replaced by minimal ones (the old pairs varied two
properties): uniqOvPlainEnc629's generate placement (the old pair also
changed the instance count) and range (the old pair also changed the
default); caCastLeafFold629's parameter-type pairs (the old ones added three
unused declarations), the `W'` pair and the no-wrap pair. The verifier's
fixes and the cast-fold gaps the grid found are in
tools/probe/v11u629repro/CLAUSES.

| law | clause | verdict |
|---|---|---|
| uniqOvPlainEnc629 | uniquified by two values / a generate-holding child / generate placement / unbased actual | B kept (pairs on golden reproduced) |
| uniqOvPlainEnc629 | unranged | B kept (minimal pair rng_two_ud / unr_two_ud) |
| uniqOvPlainEnc629 | no signing keyword | B added by the verifier (§ uniqOvSignKw629v; sig_two_ud, uns_two_ud / unr_two_ud) |
| uniqOvPlainEnc629 | not a sized based literal, has a default, untyped | A kept |
| uniqOvPlainEnc629 | generate-placed and unsized without typespec | B / A added by the verifier (§ uniqOvGenPlacedUnsized629v) |
| boundLeafValueKind629 | the param_assign's kind, the operator list, the declared type | B kept (held out: BF converts every operator in the int-unsigned, int and untyped columns) |
| boundLeafValueKind629 | digits match | kept as a guard: the leaf and the param_assign carry the same parameter's value, so the digits always agree for the parameter itself; the identity is the name in the instance (BS two_kinds: two parameters with the same digits and different kinds in one bound each take their own kind, STRICT_EQUAL) |
| boundLeafValueKind629 | not in a generate scope | A added by the verifier (§ boundLeafGenScope629v) |
| caCastLeafFold629 | sign-extended for a signed predefined-integer parameter operand | B narrowed by the verifier after the landing check (§ castLeafPkgHome629v: not for `pk::P` or a `$unit` parameter; section 9) |
| caCastLeafFold629 | every clause | B / A kept; gaps added: parentheses, an interface, xor, a ternary arm, a generate scope, a cast wider than 64 |

## 5. Switch-off identity (final binary)

- `R11U629_OFF=1`: byte-identical to the pristine binary on 1771 cases
  (the verifier's grid, its pairs, the implementer's 72), both modes: 3542
  / 3542.
- `R11V629_OFF=1`: byte-identical to the implementer's rebased binary on
  the same 1771 cases, both modes: 3542 / 3542. Each verifier switch alone
  restores the implementer's bytes on its cells (OS/VF sgn: 128 / 128, VY
  readers and GU: 198 / 198, BS and BX gen: 58 / 58).

## 6. Residues (first differing object)

- OS sig_one_ud, uns_one_ud: the plain arm's unbased override of a
  signing-keyword parameter (golden INT:3 size 8 with the parameter's
  int_typespec, shared with the continuous assignment).
- GU op_plain_bare (and op_genp_bare, op_gfor_op): golden's continuous
  assignment reuses the override constant (one object, resized to 8); the
  base mints its own and keeps INT:3 size -1 on the param_assign.
- GU op_genp_none, expr_ud_genp: golden writes the plain encoding (the law
  would be right); abstained. expr_ud_genp was the implementer's case
  tests/probe/r11u629repro/cases/OU/expr_ud_genp (default `A + 1`, a cast
  reader); the gate read it NOT_EQUAL under the fix, so it moved here as a
  named abstention. Over the default `1+1`, a cast reader (GU op_cast_genp)
  and an operation reader (GU op_op_genp) both get the extra constant under
  the law: the reader and default rule that separates them is not decoded.
- BG gen_outer, gen_shadow: golden keeps the bound's ref_obj in a
  generate scope; the base folds it.
- CF paren_int, iface_sub_int, xor_int, tern_int, gif_sub_int, n65_t16_s:
  see the CLAUSES lines.

## 7. Gate

Prediction (written before the gate ran): probe: no conversion, no
regression; the 46 new cases of tests/probe/v11u629repro and the
implementer's 50 EQUAL. surelog: no mover. uhdm2rtlil: four conversions
(paramod_override_inlined_localparam, paramod_wide_array_param, both
modes), no regression. svtests: no regression; a conversion only where an
untyped parameter's unbased override sits in a uniquified child, or a
size-cast leaf in a module-scope continuous assignment (none named in
advance).

Result (stages probe, surelog, uhdm2rtlil, svtests; frozen final binary):

- probe: the first run read one regression, ONLY-FRESH
  r11u629repro/cases/OU/expr_ud_genp NOT_EQUAL (the GU fix abstains there
  and golden writes the plain encoding). The case moved to
  tools/probe/v11u629repro/cases/GU as a named residue. The probe stage run
  again: `regressions=0 conversions=0 changes=0 only-fresh=97
  only-committed=0` (the 48 cases of v11u629repro and the implementer's 49
  remaining cases, every one EQUAL).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: CONVERSION paramod_override_inlined_localparam and
  paramod_wide_array_param, default and testflags (CMP_NOTEQUAL ->
  CMP_EQUAL); `regressions=0 conversions=4 changes=0`. The prediction held.
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1786 of 2346).

## 8. Content scan

scripts/content_scan.sh, the gate's databases against the control sweep of
the base: 49000 STRICT_EQUAL, 98 ONLY_SWEEP (the new probe cases), 211
moved rows: 205 NOT_EQUAL, 2 STRICT_NOTEQUAL, 4 RAW_STRICT_EQUAL.

- The four target rows (uhdm2rtlil paramod_override_inlined_localparam,
  paramod_wide_array_param, both modes): the gate's conversions.
- uhdm2rtlil yosys_issue_6406_sv_casts, both modes: the bytes moved and the
  verdict stays not equal. idnew prints nothing, and the per-key counts
  match the base's (default 854 objects, testflags 770; golden 866 / 782).
  What still differs is the base's residue: golden's standalone copies of
  the signed_byte / unsigned_byte logic_typespecs and their ranges, and the
  parent of the union member's typespec.
- Every other moved row (surelog 11: the UVM, ApbSlave and Tnoc rows;
  uhdm2rtlil 36: the ibex rows and prim_lfsr_perm; sv-tests 156: UVM,
  testbenches, chapter-16 and chapter-18): rerun with the pristine binary
  in the gate's harness. All 203 rerun databases read equal to the gate's
  (47 byte-identical, 156 STRICT_EQUAL under `uhdm-strictcmp
  --canon-fullname 2`). The pristine binary moves them the same way, so
  the movement is the run's path noise and the pass did not touch them.

## 9. Landing check: the home of the cast's parameter operand

The master's landing check found one held-out cell whose value moved away
from golden: `package pk; localparam int P = 255; endpackage` with
`assign o = 8'(pk::P) - 8'd1;` on 8 bits. Golden has INT:254, the base
UINT:254, and the verified patch INT:-2. The same right side over the
module's own `localparam int P = 255` gives INT:-2 in golden.

The cast arm (UHDM templates/ExprEval.cpp, integer_typespec arm) sign-extends
only when the constant the operand reduced to carries a signed typespec.
The grid gen_ch.py (720 cells, both modes) varies only the operand's home
and form, against the module's localparam:

- home: a package parameter by scope `pk::P`, `import pk::*`,
  `import pk::P`, `$unit`, a parameter port's default, a port the parent
  overrides, a localparam initialized from `pk::P`, an enum constant, a
  packed struct parameter's member
- value: 255, 127, -3
- type: int, int unsigned, shortint, byte, integer, longint
- operator: `-`, `+`
- left side: 8 and 16 bits

Golden's rule, per home:

- **Not sign-extended** (golden reads the operand as unsigned; the result
  is INT, as for an `int unsigned` operand): `pk::P` and a `$unit`
  parameter read by its bare name. Examples: 255 - 1 is INT:254, -3 - 1 is
  INT:252, 255 + 1 is INT:256 on 16 bits.
- **Sign-extended, as the law has it**: the module's localparam, the
  parameter port (default or override), the same package parameter
  through either import, and a localparam derived from `pk::P`.
- **Enum constant and struct member**: the law abstains (the base's bytes)
  and this round does not change that.

Fix **§ castLeafPkgHome629v** (`R11V629_CASTLEAFPKG_OFF`, in
castLeafOperandSigned629): a signed predefined-integer parameter operand
reads as unsigned when it is written as a scoped name (after the cast's
parentheses, which slang attaches as the operand's syntax) or when it is
declared in the compilation unit.

Results on the final binary:

- gen_ch.py, per mode (default / elab):
  - before the fix: 30 AWAY cells (15 `pk::P`, 15 `$unit`), 485 OK
    (value, kind, size and decompile of the continuous assignment's
    constant)
  - after the fix: 625 OK, 95 at the base's bytes (the enum constant and
    struct member homes), 0 AWAY
  - idnew silent, no key moved away from golden, no cell went from
    STRICT_EQUAL to not equal, 324 cells converted
  - the 4 `enm_byte_255` cells are rejected by slang (out-of-range enum
    value)
- The 34 landing-check cells: c10_pkg_operand STRICT_EQUAL in both modes
  (INT:254). The other 33 are as the master read them.
- Every earlier grid cell and every probe case of the pass (1845 files):
  byte-identical to the previous final binary in both modes.
- Residue: tools/probe/v11u629repro/cases/CH/unit_int_m3_s16 has golden's
  value (INT:252) and stays STRICT_NOTEQUAL on the base's end column of a
  negative `$unit` initializer.
- Pairs: the castLeafPkgHome629v lines of CLAUSES. The cases are under
  tests/probe/v11u629repro/cases/CH; lc_pkg_operand is the master's cell.

The elaborated-mode byte moves of b02, b04, b05, b06, b07, b08 and b10
(STRICT_EQUAL before and after, same dumps and object keys):

- These are fields of two unreached constants, not an order.
- The symbol table and the object order are identical, and the files have
  the same size.
- Four bytes differ, as two records changed twice each:
  - vpiConstType 9 (vpiUIntConst) becomes 7 (vpiIntConst)
  - the value's symbol id changes (UINT:… to INT:…)
- That is § boundLeafValueKind629 rewriting a bound leaf constant that
  elaboration leaves unreached.

Prediction for the second gate, written before it ran:

- probe: no regression, only-fresh 113 (the 64 cases of v11u629repro and
  the implementer's 49)
- surelog: no mover
- uhdm2rtlil: the same four conversions, no regression
- svtests: no regression

Second gate (stages probe, surelog, uhdm2rtlil, svtests; frozen binary
with the fix), rc 0; the prediction held:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=113
  only-committed=0`
- surelog: `regressions=0 conversions=0 changes=0`
- uhdm2rtlil: CONVERSION paramod_override_inlined_localparam and
  paramod_wide_array_param, default and testflags; `regressions=0
  conversions=4 changes=0`
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1786 of 2346)

Content scan against the base's control:

- 49000 STRICT_EQUAL, 113 ONLY_SWEEP, and the same 211 moved rows as the
  first scan (205 NOT_EQUAL, 2 STRICT_NOTEQUAL, 4 RAW_STRICT_EQUAL)
- the four target databases and yosys_issue_6406_sv_casts: byte-identical
  to the first gate's
- the other 203 rows: equal to the pristine binary's reruns (47
  byte-identical, 156 STRICT_EQUAL), so the movement is path noise

## Landing check (master, land-change 1a)

Two rounds. The first round (34 cells: two parameters, the actual's
form, the reader and the parents for the override encoding; the
localparam's operator and home and which port is selected for the
bound leaf; the left side, the other operand and the operand's home
for the cast leaf) found one cell whose value moved away from golden
and sent the patch back: c10_pkg_operand (`8'(pk::P) - 8'd1`, P an
`int` 255 of a package: golden INT:254, the base UINT:254, the first
verified binary INT:-2). Section 9 above is the verifier's second
round on the operand's home.

The second round, on the landing binary (the re-verified patch
rebased over passes 630 and 624): the same 34 cells and 19 new ones
(a package `parameter`, a qualified read beside a wildcard import,
a package and a local operand in one right side, a package
parameter as the cast's width, the cast as the whole right side, a
wider left side, a local derived from the package value, a unary
minus, a child overridden by a package value, a `$unit` parameter
beside a local one, two packages with a signed and an unsigned
parameter; and where this pass meets pass 630: a cast as a
concatenation's operand, a cast of a concatenation, a concatenation
and a cast in two assignments, a uniquified child with a
concatenation and with a cast). 53 cells under `landing/`, both
modes, read by verdict, by `idnew.py golden base patched` and by the
list of all objects:

- 34 cells convert to STRICT_EQUAL in default mode (27 in
  elaborated mode, where 7 bound-leaf cells are equal before and
  after and differ only in the kind of two unreached constants).
- 16 cells are STRICT_EQUAL before and after.
- 3 stay open: d04_pkg_width (`pk::W8'(L)`: a package parameter as
  the cast's width) and x01_concat_cast_operand (`{8'(P), 1'b0}`:
  pass 630's abstention for a cast operand) at the base's bytes;
  b01_shifted_bounds nearer golden.
- No cell is right before and wrong after; idnew prints nothing on
  any cell in either mode and no count of objects beyond golden or
  of golden's objects missing rises. c10_pkg_operand reads
  STRICT_EQUAL with golden's INT:254.

One pair per law rerun on the landing binary, sources diffed:
pow_iu_op / add_iu_op (`2**I` against `I + 2`), expr_dec_two /
expr_dec_one (a second instance with another value), sub_nn_o7 /
add_nn_o7 (`-` against `+`), sig_two_ud / unr_two_ud (`signed`),
op_genp_bare / genp_ud (default `1+1` against `1`), pkg_int_255_s8 /
loc_int_255_s8 (the operand's home): each differs in the clause's
property and golden differs across it as the clause says; the two
generate-scope abstention cells stay at the base's bytes.

### The landing gate

The full gate (five stages) on the landing binary: exit 0,
regressions=0 on every stage.

- probe: no mover; 113 new cases, all EQUAL.
- surelog: no mover; every database byte-identical to the control
  sweep.
- uhdm2rtlil: CONVERSION paramod_override_inlined_localparam and
  paramod_wide_array_param, default and testflags (CMP_NOTEQUAL to
  CMP_EQUAL). One open row moves bytes and keeps its verdict,
  yosys_issue_6406_sv_casts in both modes: three folded constants
  take golden's value and kind (`-2`, `256`, `-5` as INT where the
  control wrote `UINT:254`, `INT:0`, `UINT:251`); the dump's
  distance from golden falls from 824 to 808 lines; no object key
  beyond golden and the control.
- downstream: paramod_wide_array_param EQUIVALENT to IDENTICAL; no
  verdict moved away.
- svtests: no mover.
- Content scan against the control sweep: 119 pairs: the 113 new
  cases, the four converted databases and the two of
  yosys_issue_6406_sv_casts read above.
