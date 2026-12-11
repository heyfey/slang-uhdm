# v11u670: verification of pass 670

Verifier of r11u670 on base 66ff7d707 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). The implementer's tree was verified as it stood (patched
binary md5 627dfef8…, identical to its final binary). Grids: `cases/` here
(residues) and `tests/probe/v11u670repro/cases/` (61 cells strictly equal in
both modes, each with a LAW file). Direction: LHS / `<` / golden = Surelog.

## Verdict per law

| Law | Switch | Verdict |
|---|---|---|
| § timeBitsRoot64_670 | R11U670_TIMEBITS_OFF | ACCEPT-WITH-FIX: § timeHierPathKeeps670v (R11V670_TIMEHIER_OFF) |
| § unitOobBodyBindsAsUnitSub670 | R11U670_UNITOOBEAGER_OFF | ACCEPT |
| § blockImportOnModule670 | R11U670_BLKIMPORT_OFF | ACCEPT-WITH-FIX: § blockImportNoRebind670v (R11V670_BLKIMPORTSAFE_OFF) |
| § replicationSelectIsReplication670 | R11U670_REPSEL_OFF | ACCEPT (two named residues) |
| § unpackedPatternNoRangeStamp670 | R11U670_UNPPATOV_OFF | ACCEPT (one held-out pair added) |
| § widePatternFoldBinary670 | R11U670_WIDEPATBIN_OFF | ACCEPT (a named gap: generate-if) |

`R11V670_OFF=1` drops both fixes; `R11U670_OFF=1` drops the pass.

## The fixes

**§ blockImportNoRebind670v** (uhdm_main.cpp, inside the rewrite of
§ blockImportOnModule670). The rewrite moved a block's import to the module
before slang compiled, so slang compiled another program: in lc670 b01 golden
binds `assign a = P;` at module scope to the compilation unit's `P` (ref_obj
`work@top.P`, actual the unit parameter) while it lists pk's `P` on the
module; the moved import made it pk's `P` (constant 2). Surelog lists the
import on the module but binds names by the source's scopes. Writing the
listing at emission (option a) touches every site that reads a module's
import members (dozens of laws in ParamEmit, EmitHelpers, TypeEmit); not done
here. The rewrite is kept behind a check, after the trial compile: a module
keeps its source when any identifier of a module, an interface, a program or
a bind directive (outside import declarations and the right part of a scoped
name) names something one of its moved imports makes visible (a wildcard: a
name the package declares, `PackageSymbol::find`; an explicit import: the
name), unless the identifier stands under an import of that name from the
same package: a block whose import was moved, a block or generate block whose
import stays, or the module's own explicit import. A package with an export
declaration keeps the source. Soundness: an unqualified lookup can change only
for a name the import makes visible; the identifiers scanned are every place
such a lookup starts that can reach a module scope (upward calls from a child
and bind actuals included). Pairs: BS a01/a02 (unit parameter unused/used),
a06/a05 (typedef), a10/a09 (enum constant), a14/a13 (explicit), a08/a07 (a
unit function called in a child), a20/a19 (bind actual), a12/a11 (enclosing
block declares another name/the same name), a03/a04 (module declares another
name/the same name), a21/a22 (module explicit import covers / module
declaration does not), a17/a18 (twice), a25 a26 a27 (generate-for of three,
chain of three, instance array). Every abstaining cell is the base's bytes.
BlockPackageImport stays STRICT_EQUAL in both modes; lc670 b05 (a module
explicit import beside the block's) converts as before.

**§ timeHierPathKeeps670v** (ExprEmit.cpp, `bitsRootWidth95Applies`). The
64-bit fold fired on `$bits(i.t)`: golden keeps the sys_func_call over a
hier_path for every hierarchical path (interface instance, interface port,
modport, child instance, generate block, upward path, select of a path),
`time` and `realtime` alike. Pairs TH h20/h21, h22/h23 (bare name folds, path
keeps; the implementer's binary reads h21, h23, h06, h10 not equal, the base
and the fix equal). A struct member `s.t` folds (h08, unchanged).

## The master's three findings

- **b01 / b06**: settled by § blockImportNoRebind670v: both now write the
  base's bytes (the module-scope name is the unit's). What golden does in
  b06: it answers 21 at the module-scope `assign a = f(1)` (line 13), i.e.
  Surelog resolves a module-scope call through a block's wildcard import,
  and 11 in `sub`; LRM 26.3 says a block's import is visible in the block
  only, so 11 is right at line 13; for parameters (b01) golden binds by the
  scopes. An LRM-decidable Surelog bug; residue, not reproduced. b02 and b04:
  the trial compile fails (an explicit import of a name the module declares;
  two packages' `K` at module scope), the base's bytes; golden lists the
  block's import on the module there too (b02: pk's `x` parameter beside the
  module's `x`; b04: both packages' `K`).
- **t04**: settled by § timeHierPathKeeps670v: base bytes in both modes (the
  base keeps golden's calls; it was further from golden only by the fold).
- **r02 / r03**: the reached key above golden and the base is the count
  constant of a replication (`constant '' 5:31 ^operation`): golden writes it
  without a parent. The base does the same on a plain replication (RP p02,
  p04, p05: equal cells with the same key), so it is the base's replication
  listing, now reached because the law writes the replication. Golden's one
  object ours lacks in r02 is the elaborated value of the localparam
  `L = {4{2'b10}}[5:2]`: golden `4'b10101010` (the whole replication, the
  select dropped), ours `4'b1010` (residue RP p01, p06, RS r05, r13).

t01: golden folds the range `$bits(t)-1` to 63, ours folds `$bits` alone;
t03: golden folds `f(t)` (a function returning `$bits` of a time formal) to
64, ours keeps the call (as BT b06). t02 equal elements except the struct
member listing (base cause). u01-u03 do not reach § unpackedPatternNoRangeStamp670:
it fires on a parameter with an unpacked dimension, valued by an
assignment-pattern syntax, whose explicit packed range reads an overridden
parameter (the stamp it removes); u01-u03 have no packed range. Golden's
boundary, not the test's shape: held-out OP o_pat, o_dflt, o_repl (pattern
forms: one stamp, as golden) against o_ucat (unpacked concatenation: golden
stamps twice, the law does not fire). w01-w03 do not reach
§ widePatternFoldBinary670: it fires on a module-body continuous assignment
whose right-hand side is a folded assignment pattern wider than 64 bits;
w01-w03 hold variable initializers, procedural assignments and default
arguments, where the base is already golden's (WP w02, w03 equal on both) or
the cause is another (6120 cause 3). Held-out: WP w01 w06 w08 w09 w10
(default, unsized, twice, a parameter element, a module in a generate block)
convert; a gap: a continuous assignment inside a generate-if block (w05, w11:
golden binary, ours decimal as the base).

## The master's 24 cells, implementer's binary against the verified binary

base / implementer / verified, strict verdict (EQ, NE) and dump lines from
golden (gn); "base bytes" = byte-identical to the base.

| cell | base d | impl d | verified d | base e | impl e | verified e |
|---|---|---|---|---|---|---|
| b01 | NE | NE gn=40 | NE gn=154 (base bytes) | NE | NE gn=56 | NE gn=164 (base bytes) |
| b02 | NE | NE gn=193 | NE gn=193 (base bytes) | NE | NE gn=204 | NE gn=204 (base bytes) |
| b03 | NE | NE gn=231 | NE gn=231 | NE | NE gn=495 | NE gn=495 |
| b04 | NE | NE gn=270 | NE gn=270 (base bytes) | NE | NE gn=270 | NE gn=270 (base bytes) |
| b05 | NE | EQ | EQ | NE | EQ | EQ |
| b06 | NE | NE gn=12 | NE gn=20 (base bytes) | NE | NE gn=70 | NE gn=189 (base bytes) |
| q01-q04 | NE | EQ | EQ | EQ | EQ | EQ (base bytes) |
| r01 | NE | EQ | EQ | NE | EQ | EQ |
| r02 | NE | NE gn=6 | NE gn=6 | NE | NE gn=116 | NE gn=116 |
| r03 | NE | EQ | EQ | NE | EQ | EQ |
| t01 | NE | NE gn=37 | NE gn=37 | NE | NE gn=121 | NE gn=121 |
| t02 | NE | NE gn=8 | NE gn=8 | NE | NE gn=22 | NE gn=22 |
| t03 | NE | NE gn=29 | NE gn=29 | NE | NE gn=64 | NE gn=64 |
| t04 | NE | NE gn=159 | NE gn=139 (base bytes) | NE | NE gn=187 | NE gn=35 (base bytes) |
| t05 | NE | EQ | EQ | NE | EQ | EQ |
| u01-u03, w01-w03 | NE | base bytes | base bytes | NE | base bytes | base bytes |

Eight convert in default mode (b05 q01-q04 r01 r03 t05) and four in the
elaborated mode (b05 r01 r03 t05; q01-q04 were equal on the base there).
b01 and b06 are further from golden by dump lines than the implementer's
binary because the rewrite matched golden's listing there by rebinding names;
they are the base's bytes now.

## Attack grids (held out, both modes; equal cells base / verified)

| grid | law | cells | default | elaborated |
|---|---|---|---|---|
| BS | blockImportOnModule670, the fix | 29 | 1 / 14 | 1 / 14 |
| TH | timeBitsRoot64_670, the fix | 23 | 10 / 12 | 11 / 12 |
| RS | replicationSelectIsReplication670 | 20 | 1 / 15 | 1 / 15 |
| RP | replicationSelectIsReplication670 | 6 | 3 / 4 | 3 / 4 |
| QX | unitOobBodyBindsAsUnitSub670 | 13 | 3 / 11 | 11 / 11 |
| WP | widePatternFoldBinary670 | 11 | 4 / 9 | 4 / 9 |
| OP | unpackedPatternNoRangeStamp670 | 5 | 0 / 0 | not run |

RS axes: count (literal, 1, parameter), operand (name, concatenation,
constant, nested replication, unsized constant), select (part, bit, `+:`,
`-:`, variable index, out of range), place (continuous assignment,
always_comb, port actual, localparam, generate-for of three, generate-if, a
function body), the plain-concatenation twin (r14, unchanged). QX: a package
class (law's boundary, unchanged), an extern constructor, a static method
(STRICT_NOTEQUAL fullname, nearer), a default argument, a virtual method,
wait and event controls, a return expression, a nested class (slang rejects
`O::I::f`: out of scope), two classes with the same method, do-while, case,
a class used in a generate-for of three. RS r11 (constant index out of
range) is rejected by slang on both binaries (`-Windex-oob`): out of scope.

No cell anywhere reads equal on the base and not equal on the verified
binary; every run exits 0 except the two slang rejections (exit 3 on both).

## Objects

Every cell of every grid, both modes, with lcobjects (golden, base, ours).
The flagged keys are of three families, none the law's own:
(1) `import_typespec 'pk' ^module_inst` with parents and `constant '' 0:0`
on BS cells that are strictly equal: golden shares one parentless
import_typespec; the base writes the same on the hand-hoisted twin (BS a27h:
byte-equal listing family, strictly equal); (2) the replication count
constant with a parent (see r02/r03 above); (3) unreached copies (TH h19,
RS r05/r19 elaborated cont_assign). No new reached object without a parent.
Unreached objects, base / verified, are listed by the cell files under the
grid directories; they decide nothing.

## Residues by cause

1. Surelog resolves a module-scope call through a block's wildcard import
   (b06, BS a07): LRM-decidable, not reproduced.
2. Golden lists a block's import on the module where a module name shares
   its name (b01, BS a02 a05 a09 a13 a18 a19, a04 a11 a22): the check keeps
   the source; reproducing needs the listing written at emission.
3. Conservative abstentions (BS a16, a24).
4. Base's module-level import listing (import_typespec parents; BS a15, a23,
   b03; hoisted twin a15h not equal on the base).
5. A select of an all-constant replication: golden's value is the whole
   replication (RP p01 p06, RS r05 r13; r02's L).
6. An unsized replication operand: golden folds to a size -2 constant (RS r19,
   r17 in a generate-if).
7. `time` paths stay not equal for base causes (TH h02-h05, h11-h14, h16-h18).
8. `$bits(t)-1` range fold and function-call fold over a time formal (t01, t03).
9. A wide pattern in a generate-if continuous assignment (WP w05, w11).
10. A static out-of-body method: fullname (QX x04).
11. The implementer's residues stand as written in r11u670repro.

## Switch-off identity

On every cell of both passes' grids and the 24 cells (616 runs, both modes):
`R11U670_OFF=1` on the verified binary = the base binary, byte for byte;
`R11V670_OFF=1` = the implementer's binary, byte for byte;
`R11V670_TIMEHIER_OFF=1 R11V670_BLKIMPORTSAFE_OFF=1` on TH, BS and lc670 b/t
cells = the implementer's binary; `R11U670_TIMEBITS_OFF=1` on TH and
`R11U670_BLKIMPORT_OFF=1` on BS = the base binary.

## Gate prediction (written before the gate)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:
- probe: regressions=0, conversions=0, only-fresh = the 143 implementer
  cases and the 61 verifier cases (all equal).
- surelog: conversions BitsTimeReal d/t, BlockPackageImport d/t,
  QueueSliceVarBound d, SelectOnConcat d/t (7); no other mover.
- uhdm2rtlil: none.
- svtests: none.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, after `scripts/law_index.py`: exit 0.

- probe: regressions=0 conversions=0 changes=0 only-fresh=208 (143 + 65, all EQUAL)
- surelog: regressions=0 conversions=7 changes=0: BitsTimeReal d/t,
  BlockPackageImport d/t, QueueSliceVarBound d, SelectOnConcat d/t (as predicted)
- uhdm2rtlil: regressions=0 conversions=0 changes=0
- svtests: regressions=0 conversions=0 changes=0

## Content scan against the control sweep of 66ff7d707

`scripts/content_scan.sh` (gate against control): 54303 pairs differ in
bytes; 53879 STRICT_EQUAL, 208 ONLY_SWEEP (the new cases), 210 NOT_EQUAL,
2 STRICT_NOTEQUAL (ApbSlave d/t, column), 4 RAW_STRICT_EQUAL (Tnoc d/t,
svtests tnoc, probe r11u123canon t07).

| rows | reading |
|---|---|
| BitsTimeReal, BlockPackageImport, SelectOnConcat d/t, QueueSliceVarBound d | the gate's conversions |
| func_param_table_wrapper_override d/t | toward golden: same object keys as the control, dump lines from golden 88 -> 87 (the overridden stamp) |
| yosys_issue_6120_default_assignment_pattern d/t | toward golden: same keys, dump lines 56 -> 51 (the binary fold) |
| svtests uvm_wait_for_signal, uvm_slave_agent, uvm_slave_agent_multi_seq_item | toward golden: § blockImportOnModule670 lists `import uvm_pkg::uvm_config_db;` of an initial block on hdl_top; golden has that import_typespec (176:12, 78:10); golden's objects ours lacks -1, ours beyond golden +3 (the import_typespec with the base's module_inst parents, the same family as the module-level imports, and its two constants) |
| SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave, Tnoc (d/t); ibex_*, prim_lfsr_perm (uhdm2rtlil d/t); probe t07 | path noise: the base binary rerun in this worktree on the rows' own command lines reads STRICT_EQUAL to the gate's databases (Tnoc by the raw walk), t07 byte-identical |
| the other 153 sv-tests rows (UVM, chapter 16 and 18) | path noise: a spread sample of 16 rerun with the base binary reads STRICT_EQUAL (15; the 16th is uvm_wait_for_signal above); the pass-670 trace of the verified binary over all 156 NOT_EQUAL sv-tests rows and tnoc fires only in the three rows above |

No open row moved away from golden. uhdm2rtlil rows whose bytes moved while
open (a downstream verdict can move only there): func_param_table_wrapper_override
and yosys_issue_6120_default_assignment_pattern (both modes).

## Landing check (master, land-change 1a)

On the landing binary (the verified patch on the head after passes
669, 667 and 668; the save collects what no walk reaches): the 24
held-out cells of `landing/` and the first pair of every law's clause
table, 38 cells, in both modes. Every run exits 0 and none is further
from golden than the base. Default mode: 14 cells convert to
STRICT_EQUAL, 7 were and stay equal, 17 stay open (9 of them nearer);
elaborated: 9 convert, 12 were and stay equal, 17 stay open. Reached
objects beyond golden over all cells fall from 269 to 197. Four cells
hold a key above golden's and the base's count, each named:
`landing/r02` and `landing/r03` the replication's count constant
(golden writes it without a parent, as the base does for a plain
replication); `landing/b03` and the first block-import clause case the
moved import's import_typespec under the module where golden's stands
without a parent (the base's own form for an import written at module
scope; the clause case reads STRICT_EQUAL). `landing/b01`, `b02`,
`b04` and `b06` (a name of the module shared with the package; two
blocks importing packages with a common name; an explicit import of a
name the module declares) write the base's bytes: the law abstains.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. Surelog: 7 conversions (BitsTimeReal, BlockPackageImport,
SelectOnConcat in both modes; QueueSliceVarBound in default mode).
uhdm2rtlil and sv-tests: no row changed. Downstream:
func_param_table_wrapper_override EQUIVALENT to IDENTICAL. Probe: 208
new cases, all equal. Content scan against the control sweep: besides
the seven converted rows, func_param_table_wrapper_override and
yosys_issue_6120_default_assignment_pattern in both modes and the
sv-tests rows uvm_wait_for_signal, uvm_slave_agent and
uvm_slave_agent_multi_seq_item moved, as the verifier's scan read
them (toward golden, still open); no other open row moved.
