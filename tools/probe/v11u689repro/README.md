# Pass 689, verifier (v11u689repro)

Base a92cdfca9 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4),
the implementer's patch applied in place (its binary b8e82c0e…, the base's
ea0d043f…). Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Verdict

**§ ifaceBoundLeafGenCond689: ACCEPT-WITH-FIX (three widenings, no break).**
Every operation the law mints is golden's, field for field, in every cell
of the implementer's grid, the master's x01 to x06 and the held-out grid
below, both modes (`opcheck`: ours_not_golden=0 in all 178 cell-mode runs).
No cell loses one of golden's objects the base held, and no key rises above
golden's and the base's count except the base's own surplus reference
(named below). The law was narrower than golden; three switched
widenings take it to golden's rule where the emitter can write it exactly:

| fix | switch | what golden writes (pairs in CLAUSES) |
|---|---|---|
| § condNamedRead689v | `R11V689_CONDNAMED_OFF` | a read that IS the generate condition (bare, parenthesized, under `!`, a case-generate condition or item) leaves the bound's leaf with ifaceBoundLeafTs624's NAMED reference: the read is not counted, 624 writes it |
| § genCondLogOp689v | `R11V689_OPS_OFF` | `===`, `!==`, `&&`, the logical or: the same evaluated copy (op 16, 17, 26, 27) |
| § genvarExitStep689v | `R11V689_STEP_OFF` | the genvar's value in the copy is its exit value for any step (`i = i + 1`, `i += N`, `i -= N`, `i *= N`, `i = i - N`, `i = i * N`, `i--`, `--i`), and its initial value when the loop has no iteration |

All three are guarded by the law's own switch too (`R11U689_OFF`,
`R11U689_GENCONDLEAF_OFF` give the pristine bytes); `R11V689_OFF` gives the
implementer's binary's bytes.

## The master's seven items

1. **The rule on golden, by object identity** (held-out grid V: one
   interface, one instance, `logic dly [0:CFG.W]`, one condition; both
   modes). Golden's evaluated copy is the condition reduced with the member
   leaf as the operand: every BINARY operator (comparisons, `===` 16, `!==`
   17, `&&` 26, `||` 27, `&` 28, `==?` 69), the member on either side; the
   other operand reduced: a decimal literal UINT/64 at its token; a genvar
   its exit value UINT/64 at its token (`i++` 4, `i = i + 1` 4, `i += 1` 4,
   `i += 2` 5, `i *= 2` 4, `i--` from 3 at `>=` 2, from 5 at `>` 3, zero
   iterations: the initial value 4 / 2 / 1 per instance, even `K + 3` -> 4;
   a shift step `i << 1` -> UINT:4 at SIZE 66); a parameter or localparam
   UINT/32 int-typed at its name; a sized/based literal copied as written
   (`32'd1` DEC/32, `'d1` DEC/-1, `'h1` HEX/-1, `4'b0001` BIN/4); `-1`
   INT:-1 at the minus token; `1 + 1` UINT:2; `i - 1` INT:3 at the genvar.
   No copy and a NAMED reference (`work@top.b.dly`, ifaceBoundLeafTs624's
   form): `if (CFG.W)`, `if ((CFG.W))`, `if (!CFG.W)`, `case (CFG.W)`,
   `case (3) CFG.W:`, a bare if with else. An else-if chain, a false
   condition, a false condition with else: the copy, the law writes it.
   Coverage: of the 53 held-out cells where golden writes the copy, the
   implementer's law writes it in 20, the verified law in 37 (each copy
   golden's); the 16 left are A lines (literal forms, parameters, expression
   operands, a loop inside a generate block, a module home, `&`/`==?`, a
   shift step, a non-literal init). Of the 7 named cells the verified law
   writes 7 (the implementer's 0). STRICT_EQUAL per mode: pristine 0,
   implementer 20, verified 33 of the 63 grid cells (A, B, C, D).
2. **x01's seventh `ref_typespec ^constant`** (golden 6, base 1, patched 7,
   both modes): the law's six are golden's six exactly (leaves 3:35, 4:35
   twice, 16:22 and the default's 3:35 / 4:35 by instance). The seventh is
   the BASE's: `ref_typespec (work@top.b2)` on b2's default-value constant
   `p::CFG_DEF` (6:45), actual the struct typespec, written by the base for
   an instance whose CFG is a pattern-literal override; the base holds it
   (base 1 = that one). Same object in V i30 (`work@top.c`), f21, f22 and
   the implementer's c27. Not the law's.
3. **Homes** (x02, x03, x06; V m01, m02): golden writes the same copy for a
   MODULE's array with a generate-for or generate-if (m01 UINT:4, m02
   UINT:1). The base writes no pattern leaf for a module's bound at all
   (INT:3 at the bound's text, law structParamLeaf168's site), so the
   interface-only site is not golden's boundary: an A line (m01, m02). x03's
   nested member `CFG.in.W` and the `logic [3:0]` member `CFG.S` fire and
   their copies are golden's; x06's other reads beside the condition (a
   localparam of the member, always_comb, a function, a continuous
   assignment) make 624 count more reads and the law abstains, as golden's
   c22 shows the named-after-instance form there.
4. **x04** (base 155, implementer 75, verified 68 by the order-free
   distance; go 45 -> 29 -> 28): the implementer's law fired in a (`==`),
   b (literal left), e (`!=` with else) and f (else-if after a bare
   member); the verified law adds d (the case-generate: named, 624's form).
   c (`CFG.W > 1 && !CFG.H`, the member inside a larger operand) abstains
   (A, the implementer's c19). Each copy is golden's.
5. **GenForStructParamBound**, by object identity in both modes: STRICT_EQUAL
   by both comparators; go 70 -> 66, oo 17 -> 16 (default) and 70 -> 66,
   15 -> 14 (testflags). No key held by golden and the base is lost (count
   by key, multiset), no key above both. The 66 are the base's debt, all
   reached in golden and missing in the base too: 16 ref_typespec, 14
   typespec_member, 9 struct_typespec, 7 int_typespec, 6 logic_typespec,
   5 constant, 4 string_typespec, 3 operation, 1 parameter, 1
   import_typespec (the struct-copy family neither comparator reads).
6. **Abstentions, residues, switch-off identity**: below.
7. **The gate**: below.

## Held-out grid V (tests/probe/v11u689repro/cases/V, tools/probe/v11u689repro/cases/V)

Template: package `p` with `cfg_t {int unsigned W; logic H;}` and
`CFG_DEF = '{W: 3, H: 1'b0}`; interface `bus_if #(p::cfg_t CFG = p::CFG_DEF,
int K = 1)` with `logic dly [0:CFG.W]`; `top` instantiates it once. Axes
varied: the operator (all six comparisons, `===`, `!==`, `&&`, `||`, `&`,
`==?`, none, `!`), the side of the member, the other operand's form
(decimal, sized, based, hex, binary, negative, expression, parameter,
localparam, genvar, genvar expression), the step (`++`, `++i`, `--`, `--i`,
`+= 1`, `+= 2`, `-= 1`, `*=`/`* 2`, `= i + 1`, `= i - 1`, `<< 1`), the
iteration count (0, 1, 2, 3; counting down; 0 by an override), the
generate form (if, if-else, else-if, case condition, case item, a loop in an
if block, a loop in a generate region, an outer genvar), the condition true
and false, the home (interface, module), instances (1, 2, 3 with
pattern-literal overrides, 3 in a top generate-for).

What every cell shares: the struct is packed with an `int unsigned` member
first (x03 covers `logic [3:0]` and nested members), the parameter's default
comes from a package localparam (x01/c09 cover overrides and imports), the
array is one-dimensional ascending (x03 covers descending, 2-D, packed,
size form), the module reads `b.dly[1]`.

Cells written in one line (`for (...) begin : g ... end`) read not equal in
the base and after for another cause (golden's def view keeps a
named_begin there, ours a begin); the same cells inside a `generate`
region (`*_rg`) read STRICT_EQUAL, so the equal cases are those.

| cell | golden | base | implementer | verified |
|---|---|---|---|---|
| i01..i06, i15, i17, i18, i21 (comparisons, else-if, false) | copy | not equal | STRICT_EQUAL | STRICT_EQUAL |
| i14, i16, i26..i29 (bare, case, `!`, parens, case item, bare-else) | named 624 | not equal | not equal (abstains) | STRICT_EQUAL |
| i22, i24, i25 (`&&`, `||`, literal left) | copy op 26/27 | not equal | abstains | STRICT_EQUAL |
| i13, i23 (`===`, `!==`) | copy op 16/17, NO generate block | not equal | abstains | copy golden's; not equal (golden drops the block) |
| f01..f06, f12, f13, f17..f20 `_rg` (steps, 0 iterations, counting down) | copy, exit value | not equal | f01 only | STRICT_EQUAL |
| f21, f22 `_rg`, i30 (pattern-literal overrides) | copies / named | not equal | partly | copies golden's; base surplus reference stays |
| f24 (3 instances in a top generate-for) | 3 copies | not equal | 0 (`i = i + 1`) | 3 copies golden's; not equal elsewhere (as c10) |
| i07, i08, i09..i12, i19, i20, f16, f11, f26, f27, i31, i32, m01, m02 | copy | not equal | abstains | abstains (A lines) |

Object lists (lcobjects, both modes, every cell): no cell with go_n > go_p,
oo_n > oo_p or a new unreached object except where the base's surplus
`ref_typespec (work@top.X)` on a pattern-literal override's default
constant meets golden's unnamed leaf references under the same key (x01,
c27, f21, f22, i30: idnew=1 by key; by name the law's references are
golden's, the surplus one the base's). i30's oo 5 -> 6 is the same key.
Order-free distance (dump lines, ids stripped): no cell further from golden
than the base; x01 607 -> 487, x02 577 -> 557, x03 2219 -> 2183, x04 155
-> 68, x05 586 -> 526 (the implementer's law did not fire there), x06 554
-> 534.

## Switch-off identity

178 cell-mode runs (the implementer's 31 cells, the master's 6, the V grid,
624's r01 and r02, both modes): `R11U689_OFF=1` and
`R11U689_GENCONDLEAF_OFF=1` give the pristine binary's bytes in 178 of
178; `R11V689_OFF=1` gives the implementer's binary's bytes in 178 of 178.
Each of the pass's cases reads not equal on the pristine binary.

## Gate prediction (written before the run)

probe: conversions 0, only-fresh 37 (the implementer's 14, mine 23), no
change; surelog: GenForStructParamBound default and testflags, CMP_NOTEQUAL
-> equal, nothing else; uhdm2rtlil and svtests: no mover. The content scan
against control/a92cdfca9: the two converted rows, the 37 new cases, the
known path-embedding rows (ibex, prim, UVM and the rows the implementer
named), nothing else.

## Gate (verified binary a8ecd052…, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

- probe: `regressions=0 conversions=0 changes=0 only-fresh=37 only-committed=0`
- surelog: `regressions=0 conversions=2 changes=0`: CONVERSION
  GenForStructParamBound default and testflags, CMP_NOTEQUAL -> CMP_EQUAL
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1791 of 2346)

The movers are the prediction, row for row. Not run: the downstream stage
(the master's landing gate).

## Content scan (gate against control/a92cdfca9)

`scripts/content_scan.sh`: 56673 pairs differ in bytes; 56429
STRICT_EQUAL, 37 ONLY_SWEEP (the 37 new cases), 201 NOT_EQUAL, 2
STRICT_NOTEQUAL (ApbSlave, both modes, the known column), 4
RAW_STRICT_EQUAL (Tnoc both modes, sv-tests tnoc, the probe row
r11u123canon arms t07). Of the 207 not STRICT_EQUAL pairs, 2 are the
gate's conversions (GenForStructParamBound, both modes). The other 205:
the pristine binary run in this worktree on the row's own command line
writes the gate's bytes exactly (BYTES_SAME) for every suite row (9
surelog: SimpleUVM, MiniAmiq, SeqDriver, ApbSlave, Scoreboard, Tnoc; 36
uhdm2rtlil: the ibex and prim rows), a spread sample of 32 of the 157
sv-tests rows (every fifth) and the probe row (both modes): 79 of 79
plus the probe row. They are the control sweep's checkout path (it ran in
the main checkout), not this pass. No open row moved; no uhdm2rtlil row's
database moved, so no downstream verdict can move.

## Landing check (master, land-change 1a)

The verified patch on head 23ba85b55 (it applies without a conflict;
passes 685 and 686 landed after the pass's base), the landing binary
against the head's binary, both modes, on six held-out cells of the
master (`landing/`: instances and overrides, module and program
homes, member and bound kinds, condition forms, loop forms, other
reads beside the condition) and the six cells of the clause pairs.
Every run exits 0. No cell is further from golden; the order-free
distance of the dumps (default mode; the elaborated mode moves by
the same amounts):

| cell | base | landing | golden's objects missing | ours beyond golden |
|---|---|---|---|---|
| x01 | 607 | 487 | 95 to 72 | 21 to 16 |
| x02 | 577 | 557 | 97 to 93 | 30 to 29 |
| x03 | 2219 | 2183 | 365 to 357 | 79 to 77 |
| x04 | 155 | 68 | 45 to 28 | 29 to 25 |
| x05 | 586 | 526 | 113 to 101 | 50 to 47 |
| x06 | 554 | 534 | 108 to 104 | 32 to 31 |

Four of the six pair cells convert to STRICT_EQUAL in both modes, one
is nearer (74 to 54), one is equal on both binaries. No key holds
fewer of golden's objects than the base. One key stands above
golden's and the base's count: in x01, `ref_typespec ^constant`
reads golden 6, base 1, landing 7: the law's six are golden's six
and the seventh is the base's own reference on an interface
parameter's default constant (item 2 above), in the file before
this pass.

### The landing gate

The full gate on the landing binary exits 0 with `regressions=0` on
all five stages. Movers: GenForStructParamBound (Surelog suite),
default and with the test's flags, CMP_NOTEQUAL to EQUAL; 37 new
probe cases, all EQUAL. No uhdm2rtlil, downstream or sv-tests row
moves. The content scan against the control sweep of the head names
the converted row in its two modes and nothing else.
