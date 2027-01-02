# Pass 886 (verifier): ACCEPT-WITH-FIX

Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.
Base: the pushed head 135b6976ab (every pass up to 884); the implementer's
patch moved onto it by `git apply -3` with no conflict. The merge with passes
883 and 884 touches no function of this pass (883: `makeTypespec`,
`emitInstance`'s net loop, ExprEmit; 884: `emitBlock`, `emitModuleArray`,
`writtenActualA`, `emitGenScopes`): the implementer's 56 cells read on the
moved binary exactly as on its own final binary, both views, line for line.

## Verdict per law

| law | verdict | site | written twice? |
|---|---|---|---|
| § connStrReadWidth886 | ACCEPT | src/ModuleEmit.cpp `connReadSize886`, asked by `connNamedConstFold866` (known child and stub port) and the stub override arm of `emitUnknownInsts858` | no: one helper, two callers. § rangedStrLitElabWidth879 decides the param_assign only (golden's param_assign keeps the declared width); the readers now take the width from the value, not from 879's timing. No other reader writes the text width. |
| § stubNarrowChainRead886 | ACCEPT (narrowed by the two fixes below) | src/TypeEmit.cpp `paramConstTrusted863v` (lambda `narrowOk886`), `stubParamTrusted866v` (`whole`) | the refusal was wrong for every caller: § sharedNarrowChain886v lifts it for the range bound and the part-select bound too; the flag remains only where OUR index writer is wrong (below), not because golden differs by position |
| § sharedNarrowChain886v (mine) | new | src/TypeEmit.cpp `boundReadsParamConst863` (the bound's ask), src/ModuleEmit.cpp the part-select visitor of `emitUnknownInsts858` | the one trust test, asked by every reader that copies the chain's constant |
| § narrowChainHops886v (mine) | new | src/TypeEmit.cpp `narrowOk886`'s loop bound | the 8 was a clause that changed bytes; now a loop guard of 64 |

### § stubNarrowChainRead886 is a trust test: the shared test, item (a)(1)

The narrower-chain refusal of § boundParamConstTrusted863v (`A = 1'b1; [3:0]
P = A`: "ours at 4, golden at 1") measured OUR param_assign before passes 879
and 881. Today our param_assign of P is golden's (`1'b1` BIN at 1) and
golden's range bound `wire [P:0]` is that constant; the refusal made the
base's arms write `UINT:1` at 64. Grid A (this directory, 6 chains x 15
readers, both views): with the refusal lifted for the bound every bound cell
converts (a net, a variable, an unpacked dimension, a generate block's net;
`1'b1`, `4'hA`, `3'd5` into `int`, `logic [7:0]`, two and three hops: 23
cells; `int` into an unpacked dimension keeps an unrelated `int`
ref_typespec residue), and so does pass 863's own residue pair
(tools/probe/v11u863repro E e16_r4_chain_b1, H h18_chain2_narrow: see the
neighbours) and the implementer's n19_bound (moved to tests/probe). The
part-select bound of a stub (`v[P:0]`) converts too (6 cells).

Lifted for the stub's bit-select INDEX and replication COUNT as well (an
experiment binary), the stub is written with a reference `P` under the
bit_select / operation where golden folds to `1'b1` (A *_sidx, *_srep, N
n13_sel: a novel `ref_obj P` in 12 cells): the defect is OUR elaborated index
writer, which keeps the reference for a narrower chain at a KNOWN child too
(I i02_known, wrong on the base; `int P = A` with `1'b1`, I i05, likewise).
Golden does not differ by position; our index writer does. So the flag stays,
as an abstention that names that writer, and the bound and the part-select
bound ask as the stub's whole actual does (§ sharedNarrowChain886v).

### The hop limit, item (a)(2)

H grid: a chain of 7 params above P passes; of 8 the implementer's `d < 8`
refused it (golden writes the stub, ours with the walk is golden's: h08_sport,
h08_sstr, h08_bnet). Fixed by § narrowChainHops886v (a loop guard of 64). At 9
and 12 hops (h09, h12) pass 863's `call863` refuses first: its `depth > 8`
reads a chain deeper than 8 as "a function's result" (the trace names it). That
is pass 863's guard, a residue here (tools/probe/v11u886repro/cases/H/h09_*,
h12_*), next-pass material: one line in `call863`.

### Is there already a chain walker, item (a)(4)

No shared function answers "the chain of P ends at a literal in instance
bodies with no hop overridden". The same chain is walked three times in older
laws: `call863` (function results), the narrower / fill / conditional loop of
§ boundParamConstTrusted863v, and `stubParamTrusted866v`'s unsized-based loop;
`realChainSrc879` (ParamEmit.cpp) answers one hop for real values only.
`narrowOk886` adds a fourth walk of another predicate; folding it into the
863 loop would need that loop to continue past the narrower hop to the end,
a rewrite of an older law's bytes: not done. Named here.

### The six abstentions, item (a)(3)

| abstention | our object that is not golden's | writer | fixed? |
|---|---|---|---|
| a select's index, a count (n13_sel, A *_sidx, *_srep) | the index `ref_obj P` (golden constant `1'b1`) | the elaborated index of a connection's bit_select (known child alike, I i02) | no: a pass of its own; minimal source I/i02_known |
| a range bound (n19) | none any more | | YES: § sharedNarrowChain886v, the abstention is gone |
| a generate block's localparam (s34) | our param_assign UINT:4276803 where golden's is STRING | `emitGenScopes`' param_assign of a generate-block localparam | no |
| an overridden middle hop (n16, n18; s17) | n16 our param_assign decompile `4'h3` under 8 bits (golden `8'h3`); n18 size 40 (golden 1) | `emitParameters`' elaborated param_assign of a chain over an overridden parameter | no. s17 (a string override) is golden's on our side; not narrowed: the walk sees slang's symbols, where an overridden untyped parameter's value is a packed integer whether the parent wrote `"AB"` or `16'h4142` (n18's shape), so narrowing needs the override's own expression |
| x or z bits (n17, X x1_xz_sport) | our param_assign of P the reference `A` (golden constant `8'b000000x1`) | `emitParameters` (the fold refuses unknown bits) | no |
| an empty string, a concatenation or replication of strings (s23, s22, T *_emp, *_cat, *_rep) | s23 our param_assign UINT:0 (golden STRING: empty); s22 / T cat, rep ours BIN (golden STRING) | `emitParameters` (string literal and string concatenation param_assign) | no |

### The string table, item (a)

Grid T (this directory, 7 declarations x 13 values at a stub's named port; 13
values x 9 readers under `[40:1]`; 6 declarations x 9 readers for "ABC"; TC:
chains of 1, 2, 3 hops, overrides longer and shorter, defparams, a known child
one level down), elaborated view (the definition view keeps a ref_obj):

| reader / value | golden | base | patched |
|---|---|---|---|
| stub port, `[40:1]`, "ABC" | STRING:ABC 24 | stub absent | 24 |
| `[16:1]` (narrower), "ABC" | STRING:ABC 24 (no truncation) | 16 | 24 |
| `[24:1]` equal | 24 | 24 | 24 |
| `bit [7:0]`, "ABC" | STRING:ABC 24 | 8 | 24 |
| `integer`, "ABC" | STRING:ABC 24 | stub absent | 24 |
| untyped / `string` | 24 | 24 | 24 |
| `\n`, `\t`, `\"`, `\\` | STRING:A\nB 32 (the text as written, 4 characters) | declared width or absent | 32 |
| `\101BC`, `\x41BC`, `A\000B` | 48 (6 characters as written) | declared | 48 |
| `%s` | 16 | declared | 16 |
| one character "A" | 8 | declared | 8 |
| empty "" | STRING: (no size) | UINT:0 / absent | unchanged (abstention) |
| `{"AB", "C"}`, `{2{"AB"}}` | STRING:ABC 24, STRING:ABAB 32 | BIN | unchanged (our param_assign BIN: residue) |
| `string SR` with an escape | STRING:A\"B 32 | STRING:A"B 24 (escape processed) | unchanged (base's param_assign writer; not this law) |
| known child port, `[40:1]` | 24 | 40 | 24 |
| stub override named | 24 | absent | 24 (equal) |
| stub override ordered | no param_assign | = | = |
| known child override | STRING:ABC 24 | UINT:4276803 32 | unchanged (another writer: the child's override param_assign, residue T *_ko) |
| `{SR, 8'h0}` at a stub | STRING:ABC00000000 88 | stub absent | unchanged |
| `SR[8:1]` at a stub | BIN of the byte | absent | unchanged |
| continuous assignment `wire [63:0] w = SR` | STRING:ABC at 64 (the left side's width) | 64 | 64 |
| chain 1, 2, 3 hops | 24 | 24 / absent | 24 |
| parent override longer "ABCDEFGH" | 64 | 40 | 64 |
| parent override shorter "A", defparam | 8, 56 | absent | absent (overridden hop abstention) |

Golden's rule in one sentence: where golden folds a read of a string-valued
parameter outside its param_assign and outside an assignment (a port
connection, a stub override, an operand of a connection's concatenation) the
constant is STRING:<the text as written, escapes unprocessed> at 8 x the
length of that text, whatever the declared width (no truncation); an
assignment's right side is sized at its left side and the param_assign at the
declared type. So the law's stop at the connection is golden's boundary
against the continuous assignment (pair T w40_abc_sn / w40_abc_ca); the
readers that owe it are the known child's override param_assign and a
connection's concatenation or select (both outside this pass).

## Item (b): the rows and the stubs now written

vg.sh on the verified binary, the 20 rows of the brief, both modes, every row
`golden cache hit`: 38 lines CMP_EQUAL with the strict comparator equal (the
19 Unisim tests), UtdSV sctag_snpdp CMP_NOTEQUAL both modes.

Object by object (idlist23, the cached golden against ours, default mode):
ISERDESE3 1678 keys each side, 0 differ (the stub: 19 ports, 6 constants);
GTHE3_CHANNEL 42217 keys, 0 differ (885 ports, 532 constants at ports, 4
param_assign under the stub); HSDAC 2535 keys, 0 differ (61 ports, 1 string
constant). All three STRICT_EQUAL.

Attack cells where the trust test passes (grid B, 35 cells; T; A): a stub with
ten actuals of which one is a select index over the chain (b01: abstains
whole, the base's bytes; b02 without the index: written, equal), a chain
through a package parameter (b03, b04, b05: abstain, the base's bytes), the
parent's parameter through an override (b06: abstains), a type parameter
(b07), literals sized / unsized / signed / negative / real / time / octal /
wide (b08_*), an override reading a genvar (b09), a generate-block localparam
(b10), an instance array (b11: toward golden, no novel key; the module_array
is missing on the base too), a generate-for and generate-if (b12, b13), an
interface (b14), two stubs of one unknown module (b15), an unconnected `.a()`
(b16), a stub beside a known child (b17), a stub in a child instantiated once
and twice (b18, b19), `signed [3:0]` (b20: toward golden, the `int`
ref_typespec residue), parameter with two overrides (b21, b22), index beside a
bare actual (b23), parentheses (b24), a wider middle hop (b25), fill, z, an
operation at the end (b26..b28).

Count of cells where a stub is written with a constant that is not golden's:
0. The definition view of an ORDERED actual (A *_sord, T *_so, default mode)
lacks golden's `vpiActual` from the actual's ref_obj to its constant: the
base writes the same on a direct ordered actual (X x2_ord_direct, base
CMP_FAIL in the default view): the ordered-actual writer's, not a constant.

sctag_snpdp's residue: tools/probe/r11u886repro/cases/O/o01_idx_op,
`foo u1(.x(v[22-1]), .y(y));` at a module no file defines: golden writes the
stub with `bit_select v` whose index is a constant INT:21, size 64, decompile
`21`, at the span of `22` (7:15-7:17); ours leaves the stub out:
`stubActualWrites866` (§ stubReducedActualWritten866, a05) refuses an
operation index.

## Item (c) and (d): the neighbours, pristine against verified, both views

Probe directories of passes 858, 863, 865, 866, 871, 873, 875, 878, 879, 881,
882, 883, 884 (implementer and verifier, tests and tools: 2986 cases, both
views), byte for byte: see "Neighbours" below.

## Switch-off identity

`R11V886_OFF=1`: the verified binary gives the implementer's (moved) binary's
bytes on all 471 cases of both passes' directories, both views (942 runs).
`R11U886_OFF=1 R11V886_OFF=1`: the base binary's bytes on the 470 cases.
(One case per view exits 3 on all binaries: T str_abc_se, slang rejects a
slice of a `string`.)

## Attack grid summary (verified binary, 470 cells)

| | default | elaborated |
|---|---|---|
| base wrong, verified equal | 170 | 187 |
| equal on both | 91 | 96 |
| not equal on both, same bytes | 183 | 178 |
| not equal on both, moved (toward golden, no novel key) | 26 | 9 |
| base right, verified wrong | 0 | 0 |
| cells with an object neither golden nor the base has | 0 | 0 |

No SURELOG_FAIL cell; every run of ours exits 0 except the slang rejection
above. Equal cells moved to tests/probe/v11u886repro/cases (143, each with a
LAW file); the implementer's n19_bound moved to tests/probe/r11u886repro.

## Axes held fixed by every template, and the cell that flips each

one instance (b15, b19, b11, b12); the stub in the top (b18, b19); a named
port `.x(...)` (sord, so); the actual is a bare name (spsel, sidx, srep, scat,
b24 parentheses); the chain in a module body (b03..b05 package, b10 generate,
b14 interface); a localparam P (b21 parameter); unsigned P (b20); one output
connected (b16 unconnected); one file per cell (not varied: the connection
reads the same symbol).

## Neighbours (pristine against verified, 2986 cases, both views)

Six cases move, all residues of older passes that the pass's cause explains,
each STRICT_EQUAL after in both views, no novel key:
tools/probe/r11u882repro Q k_str_narrow, s_str_narrow and v11u866repro G
g2_cu_narrow, p_str_chain (the implementer's four: G-5 / G-7 / G-3 -> 0), and
tools/probe/v11u863repro E e16_r4_chain_b1 and H h18_chain2_narrow: the two
cells the narrower-chain refusal was measured on, now golden's under
§ sharedNarrowChain886v (the refusal's own evidence has gone equal). Exit
statuses: 86 runs exit 3 or 4 on both binaries (slang's rejections), no other.

## Prediction of the gate (written before it ran)

- probe: regressions=0; only-fresh = 37 (implementer) + 1 (n19_bound, moved
  to tests/probe) + 143 (mine) = 181, all EQUAL; the evidence census: no death
  the base does not have.
- surelog: the 38 CONVERSION lines of the 19 Unisim tests; further
  conversions possible only in rows with a range bound or a stub part-select
  over a narrower parameter chain (none named in advance); regressions=0.
- uhdm2rtlil: no mover, regressions=0 (a row with a bound over a narrower chain
  could convert; none named).
- svtests: no mover, regressions=0.

## The gate (verified binary, stages probe surelog uhdm2rtlil svtests)

Exit 0.
- probe: `regressions=0 conversions=0 changes=0 only-fresh=181
  only-committed=0` (as predicted). Evidence census: runs=150930 deaths=4
  (exit5=4, all listed in results/known_deaths.txt: r11u853 tu03_packed_fn
  and v11u511 cq04_param, both views), 0 the base does not have; signal 0,
  timeout 0.
- surelog: `regressions=0 conversions=38 changes=0`: the 19 Unisim tests of
  the brief in both modes, nothing else (the prediction held; no suite row
  moved by the bound lift).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0` (TIMEOUT=1: tnoc under
  load, known).

## Content scan against control/base883 (two jobs, outside the lock)

219 rows moved in content: 38 NOT_EQUAL, exactly the 38 Unisim conversion
lines; 181 ONLY_SWEEP, exactly the pass's new cases (37 + 1 + 143). Two
RAW_STRICT_EQUAL, the known noise of every scan (probe r11u123canon t07, and
sv-tests tnoc: read here by bytes against the control that holds pass 881,
so the pass does not move tnoc). No open row moved. No uhdm2rtlil row's bytes
moved (no downstream verdict can move).

## Landing check (master, land-change 1a)

The verified patch was applied on the head that holds passes 885 and
887 (the verifier's base held neither). src/TypeEmit.cpp and
src/ModuleEmit.cpp merged without a conflict, and the pass's own
hunks are the verifier's line for line. The base binary of this check
is the landing build of pass 887, both views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`), written before
the patch was read:

| Cell | What it holds | Before | After |
|---|---|---|---|
| z01 | a stub in a bare generate block whose actuals are localparams that hold parameter values | not equal, the stub left out (19 keys only golden has) | not equal, the stub written (5 keys only golden has), both views |
| z02 | stubs with parameter overrides: named, ordered, and values of several kinds | not equal | the same bytes, both views |
| z03 | stubs in named, conditional and loop generate blocks, actuals reading parameters of several types | not equal | the same bytes, both views |
| z04 | a stub beside a defined child with the same actuals, and a stub whose actuals are nets only | not equal | the same bytes, both views |

z01 holds a chain through a string parameter and a narrower
localparam, so the pass writes its stub. Two things in it are not
golden's, and both are the base's, shown now that the stub exists:

- The actual `.RATE(RATE_BIN)` with `localparam [63:0] RATE_BIN =
  $realtobits(RATE)`: golden keeps the `sys_func_call` at the stub's
  port, ours writes the constant UINT:4612811918334230528 at 64. On
  the minimal source `localparam [63:0] L = $realtobits(R); nodef u
  (.A(L), .C(clk));` the base writes the same constant, so the rule
  is the older stub writer's, not this pass's. The same on `$rtoi(R)`
  (golden the call, ours UINT:2) and on `real L = $itor(N)` (golden
  the call, ours a ref_obj). `$clog2`, `$bits`, `$unsigned` and
  `N + 1` are golden's constant. `[7:0] L = $signed(N)` is INT:9 in
  golden and UINT:9 in ours, on the base too.
- One ref_obj more than golden under each net actual: the base writes
  the ports of the `ref_module` of a bare generate region twice.

Deaths: the patched binary was run on every source of the pass's four
directories (476 sources) in both views: 950 runs exit 0 and 2 exit 3
(slang rejects the source).

Held cells (the landing cells of the earlier passes, passes 885 and
887 included: 368 and 366 a view): every one writes the same bytes
before and after in each view. Two cells of the elaborated view,
`v11u771repro/landing/z02` and `v11u793repro/landing/z03`, were
compared by hand (the same bytes): Surelog did not give a golden for
them in this run. `v11u844repro/landing/z04` has no database on
either binary.

Own cells (472 a view): the 181 gated cases (38 of the implementer,
143 of the verifier) are STRICT_EQUAL after in both views (11
before). Of the 291 evidence cells 80 are equal in the default view
and 103 in the elaborated view (80 and 86 before). The others are the
residues the two READMEs name. By reached object keys no cell view is
further from golden than before, 244 are nearer, and none holds a key
that neither golden nor the base has.

### The landing gate

The landing binary, all five stages, exit 0, one gate with pass 888:

    probe       regressions=0 conversions=0 changes=0 only-fresh=284 only-committed=0
    evidence    runs=152307 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=55 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's rows are the ones the verifier's gate read: the 19
Unisim tests in both modes (38 lines) and the 181 fresh probe cases
(38 of the implementer, 143 of the verifier), all EQUAL. Content scan
against the control sweep of the head: the 344 moved databases are
the 219 the verifier's scan names and the 125 of pass 888, and none
else.
