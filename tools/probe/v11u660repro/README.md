# Pass 660, verifier (v11u660repro)

Verifier of pass 660 (r11u660repro) on base 5a785412f (Surelog and UHDM
v1.96, uhdm2rtlil v0.71.4); the implementer's patch applied with
`git apply -3` (src/law/LawState.h merged, both pass sections kept).
Direction everywhere: golden (Surelog) first, ours second.

## 1. Verdict per law

| law | verdict | what broke | the fix |
|---|---|---|---|
| § callFoldFlowKind660 (R11U660_CALLFLOWKIND_OFF) | ACCEPT | nothing on the held-out grid (no cell writes a key golden and the base both lack, no surplus rise); two clause lines of CLAUSES corrected (the generate-for is not an abstention: H h15 folds INT like golden) | none |
| § omittedDefaultBound660 (R11U660_DFLTBOUND_OFF) | ACCEPT-WITH-FIX | wider than golden in four places: a call through an instance name, a generate scope, a bare read of the omitted formal (in a branch, or with a sized default), a left side that is a select, a concatenation or a 1-bit four-state net | § omittedDefaultAbstain660v: four switched abstentions (below) |
| § intFoldSharesRetTs660 (R11U660_INTFOLDTS_OFF) | ACCEPT | nothing; the dropped clone was reached by the listener walk through the ref_typespec's actual (not an unreached object): the total falls by one object per INT fold, the unreached count does not change | none |

### § omittedDefaultAbstain660v (src/ModuleEmit.cpp, `r196OmittedDefaultKeeps`)

All four keep the call (the base's bytes) where § omittedDefaultBound660
would fold. Switch-off: `R11V660_OFF=1` or each switch gives the
implementer's bytes.

1. `R11V660_HIERCALL_OFF`: a call written through an instance name
   (`i.f(1)` of an interface instance or port, `u.f(1)` of a module
   instance, `top.f(1)`). Golden keeps the call (a `hier_path`) and writes
   no instance cont_assign; the fold added a cont_assign, its constant and
   its ref_obj (I i14, i18, i19, i23: surplus 1 to 4 in both modes; the
   explicit twins i16, i20, i24 carry the same surplus on the base).
   Pair: Q q07 `f(1)` (folds INT:-1) / Q q06 `top.f(1)` (golden keeps).
2. `R11V660_GENSCOPE_OFF`: a call in a generate block (generate-if or
   generate-for). Golden folds (INT:-1 at the cont_assign, size 64 in a
   generate-for); the base's generate-scope fold writes a parentless
   constant, and under `--elabuhdm` the elaborated scope's cont_assign,
   gen_scope, gen_scope_array and ref_obj that the kept call's arguments
   led to (through their parents) are left unreached (F f09 3 to 7
   unreached, f10 11 to 26, K k46, k47, k49, I i10, i11). The explicit twin
   (G g15, Q q10) is the same shape on the base; the residue is the base's
   generate-scope fold, not this law. Implementer's case F f09 moved to
   tools/probe/r11u660repro/cases/F (it no longer converts).
3. `R11V660_BARERET_OFF`: a formal's value reaches the result as it is
   (a bare read returned, assigned or used as an initializer) inside an
   if, a case or a loop, or, for an omitted formal, with a default that is
   not built from unsized decimal literals. Golden locates the fold at the
   default or the actual (Q q13 `if (a > 0) return b;` 2:55; F f16, K k37,
   k59, k63, k68; the open probe case r11u204verify DF/e07 `if (b > 0)
   return a;` at the actual), where the base's fold is unlocated (surplus
   0 to 1 in each, 0 to 2 in e07); with a sized
   default golden binds the io_decl's own constant, reparented at the
   cont_assign (Q q12 `b = 8'd2`, K k75, k81, k82: surplus 1 to 3), where
   the fold wrote a typed copy. Folds stay: Q q11 `b = 2; return b;`
   (located UINT copy, equal), Q q14 `return b + 0` in the branch, K k56,
   k69, k70, k71, k74, k76, k84. Over-abstention: K k72 and K k60 (the
   bare read is on the branch not taken; golden folds unlocated).
4. `R11V660_LHSFORM_OFF`: a left side that is not a whole variable or net
   (a part- or bit-select, a concatenation) or that is a 1-bit four-state
   net. Golden folds INT:-1 (size 64 at a concatenation); the base's
   select, concatenation and scalar fold arms write BIN with a return
   typespec copy (explicit twins X x11, x15, x17, x19 on the base); the
   fold raised the surplus (X x10, x12, x14, x16, x18, x20, x29). Pairs:
   Q q01 `y = f(1)` / q02 `y[31:0] = f(1)`; q01 / q03 `{y} = f(1)`; q05
   `output bit y` (folds, equal) / q04 `output logic y`.

## 2. Reproduction on 5a785412f

`build/slang-uhdm` = scratch rebased.bin (f0a40fba25ca) before my fixes.
The implementer's 112 cells, both modes, pristine against rebased: 82
tests/probe cases STRICT_EQUAL in both modes (reproduced), 77 not
strictly equal on the base, 47 conversions, 0 lost. The seven cells with
keys golden lacks, read per key, reached and unreached split:

| cell | mode | reading on rebased | on the verified binary |
|---|---|---|---|
| f09 | d, t | parentless generate-scope constant (key `constant ^-`); elab: 4 objects of the elaborated scope become unreached (3 to 7) | abstains (fix 2): the base's bytes |
| f10 | d, t | the base's generate-for fold shape (3 parentless constants, 3 int_typespec copies); elab unreached 11 to 26 | abstains (fix 2): the base's bytes |
| f12 | t | `cont_assign ^module_inst 'u'`, `ref_obj` 1 each above golden and base: both in the unreached part (unreached 44 to 33, reached surplus 1 to 0); totals equal the explicit twin G g16's (117) | same, kept |
| f16 | d, t | unlocated `constant ^cont_assign` where golden's is at 2:43: surplus 0 to 1 | abstains (fix 3): the base's bytes |

The target row func_default_args: STRICT_NOTEQUAL in both modes on the
verified binary (the gate's lines below). The one strict difference left:
the int_typespec that y4's cont_assign constant (the copy of
`localparam int G = g(1)`) refers to, field line: golden 5:22-5:25 (a
clone of g's return type `int`, in the weakly referenced tail), ours
12:14-12:17 (the localparam's declared `int`). That is pass 651's ground
(caCopyCallValueTs651, patch r11u651, not landed); not closed here.

## 3. Attack grid (held out, written before reading the implementer's cases)

342 cells under scratch (A A2 ... A8, Q), both modes. Axes:
the actual's literal form (unsized and sized decimal, negative, unsized
and sized hex, octal, binary, `'0` `'1` `'x`, a real, `'d`, signed sized,
an expression of literals, a cast, a system function), the actual's
source (localparam, typed and untyped parameter, package parameter, enum,
a nested call), the formal's type (int, integer, shortint, byte, longint,
int unsigned, bit and logic vectors, signed, typedef, enum, implicit),
the return type (14 types, each over `a - b` and `a + b`), the body (34
forms: function-name assignment, local, loop, if, case, `?:` of two
kinds, every operator class, nested call, recursion, a static function),
the place (localparam value, range bound, always_comb, initial, override
actual, parameter default, net declaration assignment, LHS widths 1, 2,
8, 32, 64, a select, a concatenation, a cast and an expression around the
call), generate scopes (generate-for with three iterations and a genvar
actual, generate-if, case-generate, a function declared in a generate
block, a module in a generate-for and a generate-if, a module twice, a
parameter override), the import axis (a package function called bare
after a wildcard import, qualified without and with an import, imported
in the module header, imported by name, `$unit`, an interface function,
a class static), omitted defaults (20 default forms each over `+` and `-`,
a localparam, parameter, package parameter and call default, `f()`, one
and two of three, an empty middle and trailing slot, named calls, a first
default only, a task, a const ref formal, the bodies above, generate
scopes, a module in a loop and twice, an instance call, two calls in one
assignment, a non-constant actual).

| grid | mode | cells | base not equal | verified STRICT_EQUAL | conversions | lost |
|---|---|---|---|---|---|---|
| implementer's | d | 112 | 77 | 81 | 46 | 0 |
| implementer's | t | 112 | 77 | 81 | 46 | 0 |
| held out | d | 342 | 247 | 209 | 114 | 0 |
| held out | t | 342 | 247 | 209 | 114 | 0 |

(81 and 46: F f09 left the implementer's counts with fix 2.)

All objects, every cell, both modes, base against verified (sums over
the cells; surplus and deficit are per key against golden):

| grid | mode | total base / verified | surplus | deficit | unreached |
|---|---|---|---|---|---|
| implementer's | d | 5253 / 5286 | 127 / 90 | 180 / 110 | 32 / 32 |
| implementer's | t | 7206 / 7223 | 659 / 608 | 180 / 112 | 611 / 600 |
| held out | d | 19565 / 19868 | 569 / 502 | 754 / 384 | 167 / 167 |
| held out | t | 26140 / 26349 | 2420 / 2267 | 769 / 407 | 2032 / 2024 |

On the verified binary no cell in either grid and either mode has a
reached key above both golden's and the base's count, no cell has a
surplus above the base's, and no cell has a new unreached key (the
census script: scratch census.py; the only unreached-only key surplus is
f12 and K k50, whose totals and unreached lists equal their explicit
twins G g16 and G g15 on the verified binary, unreached falling 44 to 33
and 110 to 104).

Generate-scope and import cells (totals d, base / verified): G g01-g06
generate-for 3 iterations: unchanged where UINT (g01 g02 g03 g06), INT
moves the kind toward golden and drops the copy (g04, g05: gn 36 to 12,
42 to 12); generate-if g07-g10, case-generate g11, nested if in a for g21:
toward golden, no new key; a function in a generate block g12 converts;
a module in a generate-for g15 and generate-if g18, twice g16: convert;
the import axis I i01-i09 (bare after a wildcard, qualified with and
without an import, header import, explicit import; explicit and omitted):
all STRICT_EQUAL in both modes, totals equal golden's in the default mode
for the qualified forms (68 / 67) and 70 / 71 with an import (the base's
import surplus, unchanged).

Residues (tools/probe/v11u660repro/cases, 59 cells), ranked by what they
would convert:
1. the location and sharing of a bare-returned formal (K k37, k59, k60,
   k63, k68, k72, k75, k81, k82, Q q12, q13): the base has the same gap
   for the explicit formal returned in a branch (G e05, K k61, k62);
2. the base's generate-scope fold shape (parent, size 64, elab
   reachability): K k46-k49, I i10, i11, Q q09; G g04, g05, g09-g11, g21;
3. the base's BIN fold arms at a select, concatenation or scalar left side
   (X x10-x20, x29, Q q02-q04);
4. calls through instance names (I i14, i18, i19, i23, Q q06; explicit
   i16, i20, i24, q08 keep the base's surplus);
5. kinds the model does not answer (A a13 `'d7` INT, B b01 a localparam
   int INT, E e16 `a < b`, e21 a nested call, e35 recursion, D d13 a `bit`
   return INT:-2), and narrow unsigned returns (D d08, d09, d10: golden
   INT:-2 untruncated, ours INT:254, kind fixed by the pass);
6. others: K k17 `8'sd2` default (file), X x05 a cast around the call, D
   d15 a typedef return (line), I i12 `$unit`.

## 4. Probe movers (the implementer's list, read on the verified binary)

All objects of golden, base and verified, default mode (d) and
`--elabuhdm` (t); surplus and deficit per key against golden.

| case | baseline | verified | total g / base / verified | surplus | deficit | reading |
|---|---|---|---|---|---|---|
| v11u497repro k39_default_formal | NOT_EQUAL | STRICT_EQUAL | 44 / 39 / 44 | 0 / 0 | 5 / 0 | conversion |
| r11u196repro DF/d03 | NOT_EQUAL | NOT_EQUAL | 84 / 79 / 84 | 2 / 2 | 7 / 2 | module-scope `p::f(1)` folds; the generate-if call abstains (fix 2: on the implementer's binary it read STRICT_EQUAL with a parentless `constant ^-` golden lacks) |
| r11u204verify DF/e07 | NOT_EQUAL | NOT_EQUAL | 189 / 169 / 179 | 0 / 0 | 20 / 10 | f and g (a given formal returned in a branch) abstain (fix 3: on the implementer's binary surplus 0 to 2, unlocated folds); h and k fold |
| v11u196repro DF/x06 | NOT_EQUAL | NOT_EQUAL | 136 / 122 / 131 | 0 / 0 | 14 / 5 | f (`return b` in a case arm) abstains (fix 3: was surplus 0 to 1); g and h fold |
| r11u204verify X/x1 | NOT_EQUAL | NOT_EQUAL | 195 / 191 / 199 | 12 / 12 | 16 / 8 | toward golden |
| v11u273repro VF/vf02, v11u275repro VA/va06, v11u276repro VO/vo07, v11u497repro h12 | STRICT_NOTEQUAL | STRICT_NOTEQUAL | equal totals | equal | equal | the fold's kind or the clone; the strict difference is the baseline's |
| r11u137repro eb03, r11u546repro P/p10, v11u276repro VC/vc15, v11u425repro VQ/vq32, v11u608repro x05, v11u621repro S/s11 | STRICT_EQUAL | STRICT_EQUAL | verified = golden's or one closer | 1-2 / 0 | 0 / 0 | § intFoldSharesRetTs660 drops the clone golden lacks |
| v11u553repro B/b30 | STRICT_EQUAL | STRICT_EQUAL | 69 / 69 / 69 | 0 / 0 | 0 / 0 | kind of an argless fold |

No case has a reached key above golden's and the base's count, a surplus
rise or a new unreached object, in either mode. Parent records
(`uhdm-strictcmp --parent 3`, every moved cell of every grid, 442 runs):
the only parent differences on an object a law touches are the
generate-scope fold constant (`constant ^-` where golden's is at the
cont_assign: G g27, g29, g48, g51, H h11, G g12, Q q10), which the base
writes parentless alike (G g15 on the base, the same key and count in
g27's base database); the laws change its kind only.

## 5. Switch-off identity

Every probe case of this worktree (48175 case directories, the gate's
command line `dut.sv --single-unit --nobuiltin`): the verified binary with
`R11U660_OFF=1` writes the pristine binary's bytes in 48175 of 48175, and
with `R11V660_OFF=1` the implementer's binary's bytes (rebased on
5a785412f) in 48175 of 48175. Each fix switch alone
(`R11V660_HIERCALL_OFF`, `_GENSCOPE_OFF`, `_BARERET_OFF`, `_LHSFORM_OFF`)
gives the implementer's bytes on its own cells in both modes (I i14, Q
q06, q09, K k48, Q q13, q12, q02, q04), where the verified binary differs.

## 6. Predicted movers of the gate (written before it ran)

- probe: `regressions=0`, one conversion v11u497repro/cases/k39_default_formal;
  no change (r11u196repro DF/d03, r11u204verify DF/e07, v11u196repro DF/x06
  move in content and stay NOT_EQUAL: the implementer's conversion d03 and
  its changes e07 and x06 are taken back by fixes 2 and 3); only-fresh 196
  (81 cases of r11u660repro, 115 of v11u660repro).
- surelog: no mover.
- uhdm2rtlil: two changes, func_default_args default and testflags,
  CMP_NOTEQUAL to STRICT_NOTEQUAL (line, 1 object: pass 651's typespec).
- svtests: no status mover predicted; content may move in rows whose
  module-scope continuous assignment folds a constant function call with
  arguments (the kind, the clone), read in the content scan.

## 7. Gate

One run on the frozen verified binary, `tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"`, exit status 0:

- probe: `regressions=0 conversions=1 changes=0 only-fresh=196 only-committed=0`;
  CONVERSION v11u497repro/cases/k39_default_formal NOT_EQUAL -> EQUAL
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=0 changes=2 only-fresh=0 only-committed=0`;
  CHANGE func_default_args default and testflags CMP_NOTEQUAL -> STRICT_NOTEQUAL differ:line(1)
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1788 of 2346)

Every mover is the predicted one (section 6).

Content scan against the control sweep of 5a785412f: 52886 pairs, 52474
STRICT_EQUAL, 196 ONLY_SWEEP (the new cases), 4 RAW_STRICT_EQUAL, 7
STRICT_NOTEQUAL, 205 NOT_EQUAL. The probe pairs are the movers of section
4. Of the suite pairs, func_default_args (both modes) is the predicted
mover; every other one (ApbSlave, SimpleUVM, MiniAmiq, SeqDriver,
Scoreboard, 17 ibex and prim_lfsr_perm rows in both modes, 134 sv-tests
UVM rows) is the checkout path: the pristine binary on the row's own
command line writes the verified binary's bytes (45 rows) or a database
`uhdm-strictcmp` reads STRICT_EQUAL to it (134 sv-tests rows).

## Landing check (master, land-change 1a)

On the head after passes 657 and 661 (the patch rebased over passes
657, 658, 659 and 661; one conflict in src/law/LawState.h, both sides
kept), the landing binary against the binary of the head, 30 held-out
cells under `landing/` (`c01` to `c30`), both modes: the call in an
assignment and a localparam, omitted beside explicit, two defaults,
sized, hex and unsized based defaults, an unsized hex actual, `logic`
and `bit` vector returns, a package function read bare after an
import, qualified without and with an import, a child instantiated
twice and in a loop, a generate-if, a generate-for of three, a branch
returning a formal bare, a select and a concatenation on the left, an
operand and a nested call, a port actual and an override, negative
actuals, a chain of localparams, a procedural call, a static function
declared after its use, a `$unit` function, an interface, a net
initializer, a function calling the function, a range bound, a
generate condition, no arguments at all, a one-bit left side.

| | default | elaborated |
|---|---|---|
| cells with a golden | 30 | 30 |
| exit status 0 | 30 | 30 |
| STRICT_EQUAL on the base | 4 | 4 |
| STRICT_EQUAL on the landing binary | 13 | 14 |
| nearer golden by dump lines, verdict unchanged | 2 | 1 |
| the base's distance (abstentions and older causes) | 15 | 15 |
| further from golden | 0 | 0 |

Objects, all of them, split into reached and unreached (76 cell runs
with the clause pairs): no new unreached object and the reached
objects beyond golden rise in no cell. Two elaborated cells hold a key
above golden's and the base's count, read by key: `c10` (golden's
second cont_assign and its reference in each of the four instances,
reached, beside the four unreached copies the base writes for the
instances in the loop) and `c21` (golden's int_typespec under the
fold's reference, reached, beside the one unreached copy of the base).
Both cells go to STRICT_EQUAL and their unreached objects are the
base's.

The first clause pair of every law of both tables rerun in both modes
(8 cells): every pair reads as its line says.

### The landing gate

Full gate on the landing binary (the head after pass 661 with this
patch), exit 0, `regressions=0` on all five stages:

    probe      regressions=0 conversions=1 changes=0 only-fresh=196 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=2 only-fresh=0 only-committed=0
    downstream regressions=0
    sv-tests   regressions=0 conversions=0 changes=0

Movers, all predicted: probe v11u497repro k39_default_formal to EQUAL;
uhdm2rtlil func_default_args in both modes from CMP_NOTEQUAL to
STRICT_NOTEQUAL with one `line` difference (objects golden holds and
ours lacks from 5 to 1; the one left is the typespec of the
assignment's copy, the rule of pass 651). Content scan against the
control sweep of the head: the 196 new cases, those rows and the eight
open probe cases section 7 names (DF/d03, DF/e07, DF/x06 and X/x1
nearer golden, vf02, va06, vo07 and h12 with their baseline
difference); no other row moved.
