# Pass 702, verifier (v11u702)

Base ea9096b4a (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4), the
implementer's patch as it left the worktree (its binary md5
1574064816cda9c2eb661ce91eb2bc28). Verified binary md5
8fd6f488e677a2c38225009a94c3aa2a.

## Verdicts

| Law | Verdict |
|---|---|
| § evalFuncUnvaluedOpStops702 | ACCEPT-WITH-FIX: a break fixed (§ unvaluedOpPartSelValued702v), three gaps closed on pairs (§ unvaluedCastInsideDecAdd702v) |
| § pkgMemberSelOpStructTs702 | ACCEPT (a residue named: an unpacked-element left side, inherited from pass 624's stamp) |
| § fpRegionDefineDropped702 | ACCEPT (ten held-out edges, both modes, all STRICT_EQUAL) |

## Fixes

| Fix | Switch | What |
|---|---|---|
| § unvaluedOpPartSelValued702v | R11V702_PSELVALUED_OFF | BREAK of the replay law: a PART-select of an unvalued formal under a stopping operator reads as a value in golden and the run goes on (`u[3:0] OR 4'h0`, `u[7:4] == v[7:4]`, `~u[3:0]`, `u[0 +: 4] ^ 4'h1`, `u[3:0] - 4'h1`, `*`, `&&`, `<<`, reduction OR, unary minus, a variable base, a declaration initializer). The base was STRICT_EQUAL on all of these; the implementer's law stopped the run and left golden's literal bare (CMP_FAIL). A bit-select or the bare name still stops; a part-select wrapped in a concatenation or an explicit cast under the operator stops, and so does one in a conditional's condition (all measured on pairs, CLAUSES). |
| § unvaluedCastInsideDecAdd702v | R11V702_CASTINSIDEDECADD_OFF | GAPS: three forms golden stops on and the law let go on: a size or type cast of an unvalued formal (`8'(u)`, `W'(u)`; `signed'(u)` and `$signed(u)` go on), `inside` over one, and binary `+` with a decimal-based literal operand (`u + 8'd1`, `'d1`, `8'sd1`; hex, binary, a plain `1` and a real go on). |

Both sit inside the implementer's law block: `R11U702_OFF` or
`R11U702_UNVALUEDOPSTOP_OFF` drops them with it; `R11V702_OFF` gives the
implementer's bytes.

## Item 1: the held-out cell x01 (the master's "two golden stamps lost")

Not a loss. Read literal by literal (constant line:col, value, the typespec
it is stamped with; golden / base / patched), in both modes, every literal of
the eight function bodies is stamped exactly as golden on the patched binary:
the base stamped five literals golden leaves bare (f_or `m = 4'b0`, `int r =
0`; f_late `k = 4'd7`, `cnt = 5`; f_tern `n = 4'd6`), the patched binary
leaves the same five bare. Located stamped constants: golden 16, base 21,
patched 16. Golden's two further `ref_typespec ^constant` objects sit on two
UNLOCATED constants: golden folds `y[4] = f_const(a, b)` to `9` and `y[7] =
f_unused(a, b)` to `6` (the two functions never read a formal), stamped with
the function locals' typespecs; neither the base nor the patched binary folds
them. The object list keys a ref_typespec as `0:0 ^constant ''`, so the base's
three surplus stamps masked its own two missing ones; the count 10 -> 12 is
that masking. Residue r04 (and r05: `$bits(u)` folds the call too).

Golden's rule, on the cell: the run stops for good. f_late's `k = 4'd7` and
`cnt = 5` read nothing unvalued and stay bare after `m = m & x`. f_sel's
`m[1:0] = x[3:2]` goes on (`n = 4'd4` stamped): that is the part-select rule
above, not one name becoming unknown.

Order-free distance x01: 150 -> 128 default, 254 -> 224 elaborated (the
implementer's and the verified binary agree on x01 byte for byte).

## Item 2: x02 and x04

- x04: no literal of any body differs between golden, base and patched (if/else
  on a formal's bit, a loop, a case with a formal arm, an output formal, an
  early return). The 14 objects beyond golden are the cont_assign of each
  unpacked element `y[i]` listed twice (cont_assign, bit_select, index
  constant: 4 x 3) and two ref_typespecs under the call's ref_obj a / b. No
  gap of the row's kind.
- x02: `f` (r01's body) is also called with constants in the same leaf
  (`y[1] = f(LP, 4'd2)`, `FOLD = f(LP, 4'd1)`), so a valued run reaches every
  literal of the body and stamps it in golden, base and patched alike: a body
  is stamped by any run that reaches the literal (cases U u08 / u09: two call
  sites, signals first or constants first, the same bytes). The 37 surplus
  objects are per-instance typespec / range copies and the per-instance fold
  of `y[1]`; no literal stamp differs.

## Item 3: the operators and the unvalued side

Grid V W X Y (one template, `t = <expr>; w = 8'd5;`, the literal `8'd5` stamped
only when the run goes on), both modes, golden / base / implementer / verified:

| form | golden | implementer | verified |
|---|---|---|---|
| `u OR v`, `**`, `<<<`, `>>>`, `===`, `!==`, `==?`, reduction `&` `^` `~&`, `< 8'd3`, `- 8'd1`, `1 << u` | stops | stops | stops |
| bare `u`, `$clog2(u)`, `$signed`, `$unsigned`, `signed'(u)`, `u + 8'h1`, `u + 8'b1`, `u + 1`, `u + 1.0`, `+u`, `u[3:0]`, `u[0 +: 4]` | goes on | goes on | goes on |
| `u[3:0] OR 4'h0` and the twelve part-select forms | goes on | **stops (break)** | goes on |
| `8'(u)`, `W'(u)`, `8'(u[0])`, `8'(u + v)`, `8'({u})`, `u inside {..}`, `u[0] inside`, `u + 8'd1`, `8'd1 + u`, `u + 'd1`, `u + 8'sd1`, `u[0] + 8'd1`, `u + v + 8'd1` | stops | goes on (gap) | stops |
| `{u[3:0], v[3:0]} OR 8'h0`, `8'(u[3:0]) OR 8'h0`, `u[3:0] == 4'h1 ? ..` | stops | stops | stops |
| `u + k` (k a local = 8'd3), `(u[3:0] + v[3:0]) + 8'd1` | stops | goes on | goes on (residues r01 r02) |

The unvalued side (grid U): a formal whose actual is a parameter, a literal,
a localparam expression, a genvar, a call over parameters, or a caller's formal
bound to a literal stays valued (no stop, all three agree; u01 u03 u05 keep a
fold divergence of the base); a caller's formal bound to a signal (u06), a
variable (u12), an expression of a signal (u13), a concatenation with a select
(u14) and a mixed call `g(P, q_in)` (u16) stop as golden. Two call sites:
any run that reaches a literal stamps it, golden and ours (u08 u09). An
`always_comb` caller: the three agree (u15).

## Item 4: § pkgMemberSelOpStructTs702 on x03

The law's predicate is pass 624's stamp (a cont_assign whose right side reads
only package parameters, enum values and system calls, a member read of an
imported package struct parameter given by a pattern, not nested, not the whole
right side), with the stamped typespec taken from the walked operation's
struct copy. On x03 every read is out for one of: the left side `o[i]` is an
element of an unpacked array (all eight reads: pass 624's stamp does not reach
such a cont_assign, while golden stamps it as for `o = ..`: K k20 against H
h01; x03 reduced to its one read with a plain left side moves toward golden,
k19), plus per read: a nested member (`D.n.lo`, `D.na[3].lo`), the module's own
parameter `P`, a signal index (`E.b[s]`, golden bare), the whole right side
`D.b[0]` (the h02 fold residue). A second package parameter, a module
parameter in the header, three instances, a literal `a`, a `DW` bound, a
nested member in the struct: each alone keeps the law firing (K k01-k07).
The bulk of x03's 1696 missing objects: golden's per-reference clones of the
struct typespecs (struct_typespec / typespec_member / logic_typespec / range /
constant under a ref_typespec: 516 + 246 + 172 + 158 + 158 + 72), not this
pass's.

## Item 5: § fpRegionDefineDropped702

F f01-f08 rerun with `-filterprotected`, both modes: f01 f02 f04 f06 f07 f08
CMP_FAIL -> STRICT_EQUAL, f03 f05 unchanged STRICT_EQUAL. Held-out edges Q
(both modes, all STRICT_EQUAL on the verified binary): `pragma` prefix (q01),
a define before the region with the same name (q02, base CMP_FAIL), after it
(q03), a region inside an inactive `ifdef` (q04, base STRICT_NOTEQUAL), a
continuation body (q05), two regions with two prefixes (q06), define plus
`undef` in one region (q07, the split stands, unchanged), a block-comment
region (q08, unchanged), a `pragma protect` block (q09, unchanged), a define
inside a balanced `ifndef` in the region (q10).

## Item 6: identity and switch-off

- 494 cells (the implementer's 346: R I G H F-less, v11u546 E, v11u624; mine:
  P V W X Y U M Q K): `R11U702_OFF=1` = pristine bytes 493/493, both modes;
  `R11V702_OFF=1` = implementer's bytes 493/493, both modes (the one cell left
  out, a `logic [7:0]'(u)` cast, is rejected by both tools).
- `R11U702_UNVALUEDOPSTOP_OFF=1` = pristine on 121 replay cells.
- The implementer's 346 cells: the verified binary writes the implementer's
  bytes on all of them, both modes.
- v11u624repro K k20 and k21 (residue cases of pass 624's verifier): CMP_FAIL
  -> STRICT_EQUAL both modes; golden objects missing 61 -> 60 and 102 -> 100.

## Prediction of the gate (written before it ran)

- probe: regressions=0; only-fresh = the implementer's 60 cases and my 66
  (P 41, V 16, U 9), all EQUAL; no change of an existing row.
- surelog: regressions=0, conversions=1: FilterProtectedMacroDef testflags.
- uhdm2rtlil: regressions=0, conversions=4: ibex_pmp and
  genloop_inst_no_override_pkg_param_child, both modes.
- svtests: regressions=0, conversions=0. Functions called with signals stand
  in many sv-tests rows, but a row moves only where a literal is stored after
  a stopping store in such a function; I expect content moves, no verdict move.

## Residues

| Case | First difference |
|---|---|
| tools/probe/v11u702repro/cases/R/r01_add_local_dec | `w = 8'd5` stamped by ours, bare in golden (`u + k`, k a local holding 8'd3) |
| R/r02_add_psel_sum_dec | the same after `(u[3:0] + v[3:0]) + 8'd1` |
| R/r03_cast_typedef | stamp now golden's; a typedef typespec divergence of the base |
| R/r04_x01_mixed_fold, R/r05_bits_fold | golden folds the call to a constant (`f_const`, `f_unused`, `$bits(u)`), ours keeps the func_call |
| K/k20_unpacked_elem_lhs | golden stamps the import copy's operand `b: '0` with the member typespec; ours leaves it bare (pass 624's stamp, unpacked-element left side) |
| K/k14_x03_one_read, K/k19_x03_one_read_plain_lhs | x03 with one read; k19 shows the law fires once the left side is plain |
| Q/* | -filterprotected cells: equal, kept here because the probe stage runs without the flag |

## Gate (verified binary; probe, surelog, uhdm2rtlil, svtests): exit 0

- probe: regressions=0 conversions=0 changes=0 only-fresh=126 only-committed=0
  (the implementer's 60 and my 66 cases, all EQUAL)
- surelog: regressions=0 conversions=1 changes=0
  (CONVERSION FilterProtectedMacroDef testflags CMP_NOTEQUAL -> CMP_EQUAL)
- uhdm2rtlil: regressions=0 conversions=4 changes=0
  (genloop_inst_no_override_pkg_param_child default and testflags, ibex_pmp
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL)
- svtests: regressions=0 conversions=0 changes=0

The movers are the prediction, row for row. The rows the earlier forms of the
replay law regressed read equal, strict `equal`, on the verified binary:
Surelog FuncLocalArrayElemFold and TfItemUnpackedLocal, uhdm2rtlil
func_local_array and func_local_array_elem_fold (both modes, gate csv), and
v11u546repro E e10 e14 e16 e17 e18 e19 e22 e26 (probe stage; STRICT_EQUAL in
both modes on the grid runner too).

Converted rows by object identity (golden / base / verified objects missing
from golden's list): FilterProtectedMacroDef testflags 6 -> 0, beyond golden
31 -> 0 (51 objects, equal lists); genloop 220 -> 216 both modes; ibex_pmp
499 -> 501, and that is the key masking of item 1: the two
`ref_typespec 0:0 ^constant` the base stamped on `matched = 1'b0` and `int r =
0` are gone (golden 240, base 240, verified 238; the row is cmp and strict
equal).

## Content scan (gate against control/ea9096b4a)

332 moved pairs: 126 ONLY_SWEEP (the new probe cases), 204 NOT_EQUAL, 2
STRICT_NOTEQUAL (ApbSlave column), 4 RAW_STRICT_EQUAL. Besides the five
converted row-modes, every moved row is a family the brief names as path
noise of a worktree sweep: the ibex rows and prim_lfsr_perm (uhdm2rtlil, both
modes), MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, ApbSlave (surelog), 156
sv-tests rows (chapter-16 26, chapter-18 63, generated 55, testbenches 11, uvm
1; all UVM or constraint rows). Proof by the pristine binary rerun in this
worktree against the gate's database (`uhdm-strictcmp --canon-fullname 2`):
uhdm2rtlil ibex family and prim_lfsr_perm 48 of 48 row-modes STRICT_EQUAL
(ibex_pmp, the conversion, NOT_EQUAL as it must be); surelog ApbSlave,
MiniAmiq, Scoreboard, SeqDriver, SimpleUVM 9 of 9 STRICT_EQUAL, Tnoc
byte-identical; sv-tests spread sample of 11 (three of chapter-16, three of
chapter-18, three generated, two testbenches) STRICT_EQUAL. No open row moved;
no uhdm2rtlil row moved bytes with its verdict kept not equal, so a downstream
verdict can move only on ibex_pmp and genloop_inst_no_override_pkg_param_child.
The `-filterprotected` Surelog rows: only FilterProtectedMacroDef moved.

## Item 8: the shortest chain among the eight rows left

stamped_gen_param: two cmp sites of one cause (the gen-scope localparam
constant's typespec is golden's unlocated clone `row_t` of the member's
packed-array typespec, parent the ref_typespec q2::impl_t::UnitTypes; ours
binds q2::row_t), one law on a typespec-clone pair. ff_nested_cfg_guard has two
sites too but one is an evaluator fold of a struct-building function
(`buildCfg(setUserCfg())` to a 130-bit constant): a longer chain in work. Then
prim_lfsr_perm (8, sharing DefaultSeedLocal and the unbound references with
ibex_dummy_instr, 14), struct_array_param_pattern 17,
struct_param_indexed_member_read 18, OverriddenTableSelect 31, FuncStructVal 38.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 698 to 705 (it
applied without a conflict), built in the main tree, against the
binary of that head. Four held-out cells (`landing/`) and the
eight cases of four clause pairs, default and `-elabuhdm`, and the
pair of the filter law with `-filterprotected`: every run exits 0,
no cell is further from golden than the base by order-free
distance, none holds more objects beyond golden and no key stands
above golden's and the base's count. Distance of the dumps to
golden (base to patched), default mode (the elaborated mode reads
alike):

| cell | distance | verdict |
|---|---|---|
| x01 functions whose bodies mix stopping and non-stopping operators over signal arguments, literals before and after the stop, calls golden folds | 150 to 128 | CMP_FAIL |
| x02 the same function called with constants and with signals, from a generate-for, a child and a package | 209 to 209 (base's bytes) | CMP_FAIL |
| x03 members of package struct parameters read as operands into elements of an unpacked array | 11719 to 11719 (base's bytes) | CMP_FAIL |
| x04 a function with control flow (if, case, a loop) around the stopping operation | 86 to 86 (base's bytes) | CMP_FAIL |

One named count: in x01 the object list reads two of golden's
objects fewer matched than on the base (10 to 12 missing), key
`ref_typespec ^constant` (golden 18, base 21, patched 16). The
verifier read it literal by literal (its README, item 1): the
patched binary stamps every located literal as golden does (16);
golden's other two stamps stand on the constants of two calls it
folds and ours keeps as calls (residue r04), and the base's five
surplus stamps had matched those two keys by count. So the cell
loses no object golden has at that place; the fold is the residue.
x02 and x04 keep the base's bytes because each of their literals is
reached by a run that does not stop (a second call with constants);
x03 because its left sides are elements of an unpacked array, which
pass 624's stamp does not reach (residue K k20). The clause pairs
read as the laws state.

### The landing gate

Full gate on the binary that holds this pass and pass 704 (one
gate for the two; each is its own commit): exit 0, regressions=0
on all five stages. Movers of this pass: uhdm2rtlil ibex_pmp and
genloop_inst_no_override_pkg_param_child convert (default and
testflags); Surelog FilterProtectedMacroDef converts under its own
flags (equal in default mode before and after); 126 new probe
cases, all EQUAL; the downstream stage and sv-tests: no mover of
this pass. Content scan against the sweep of the previous head:
these rows only; every other database outside the two passes is
identical.
