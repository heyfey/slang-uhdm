# Pass 619, verifier (v11u619repro)

Verdict: **ACCEPT-WITH-FIX** (per law below). Base: the branch head with
passes 617 and 618 in it; the implementer's patch as the master rebased it
(the law pkgTdForeignBoundTs619 removed: pass 618 landed the same rule as
§ foreignPkgBoundComputedTs618).

| Law | Verdict |
|---|---|
| § modTdBoundPkgParamSubst619 | ACCEPT-WITH-FIX: two verifier fixes below |
| § caseItemPkgFoldTsAnyInit619 | ACCEPT-WITH-FIX: § pkgRealConvAbstain619v |
| the law pkgTdForeignBoundTs619 | not in the patch (618's rule); its cases put right |
| § modTdSubstOrphanErased619v (verifier) | new, `R11V619_ORPHAN_OFF` |
| § pkgRealConvAbstain619v (verifier) | new, `R11V619_REALCONV_OFF` |

## The removed law's files

README and CLAUSES of r11u619repro no longer name the law pkgTdForeignBoundTs619.
Its cases: C/c01 and C/c02 read STRICT_EQUAL on the PRISTINE binary in both
modes and are 618's tests/probe/r11u618repro/cases/PB/pb02 and pb01 word for
word: dropped. C/c04 (the typedef's own package keeps the ref_obj) reads
STRICT_EQUAL on the pristine binary too and 618 holds no such cell: its LAW
file now names foreignPkgBoundComputedTs618. The residues C/c07 (untyped)
reads STRICT_EQUAL on the base since 618; C/c08, c09 stay residues of 618's
site.

## Reproduced

- Pristine binary = the base: with `R11U619_OFF=1` the patched binary
  writes the pristine bytes on every cell (below); cases e01, d_case_cast
  read NOT_EQUAL on pristine and STRICT_EQUAL patched.
- `build/slang-uhdm` of the delivered tree = rebased.bin (md5 checked).
- Implementer grid (92 cells after the two dropped ones, both modes): every
  verdict of its README reproduced on the new base except where 618 moved
  the base: e22, e23 elaborated read STRICT_EQUAL on the base already.
- The 13 unpredicted probe conversions (r11u114repro/grid/f2/b01 b02 b06
  b07 b09 b10, r11u210repro/cases/C/c01, v11u114repro/grid/set1/d11 d16
  e01 e12, set2/m07, set3/e06) are NOT_EQUAL in results/golden_probe.csv
  (618 did not convert them). Each reads STRICT_EQUAL with the verified
  binary, NOT_EQUAL with `R11U619_CIANYINIT_OFF=1`, STRICT_EQUAL with
  `R11U619_MODTDSUBST_OFF=1`: all are § caseItemPkgFoldTsAnyInit619, and the
  trace names a package parameter whose initializer is a concatenation the
  package folds (`{12'b0, 13'b0, {OP_SYS}}`, `{4'h7, 4'h3}`,
  `{OTHER[3:0], 4'h2}`, `{A, B}` ...): the clause f_cat / f_catx. The
  change set1/e09 (NOT_EQUAL -> STRICT_NOTEQUAL) is the same law. No law
  fires outside its rule.

## The six idnew cells

Tool: `bin/objwalk.cpp` lists every object with R / U = reached or not by
UhdmListener from the designs, the walk Surelog's
`Serializer::GarbageCollect` keeps: golden's files hold no U object.

| Cell | Mode | idnew key | Reading | Verdict |
|---|---|---|---|---|
| F/f_ref | both | `ref_typespec ^constant` | ours minus base = ONE reached ref_typespec under the case item's constant (golden's stamp); base minus ours = nothing; U lists identical. The key over-counts because the base holds 2 U `ref_typespec ^constant` (default; 12 objects U in elab) beside the import copies' Rhs constant `Q` (5:29): minted twice in `UhdmExporter::emitParameters` (package and instance copies; breakpoint on `Serializer::MakeRef_typespec`), the first one left behind | (b), base's orphans; the law adds golden's object only |
| F/f_int_cast | both | same | same reading (base U: 2 constants `^param_assign` of `int'(8'h73)`, their 2 ref_typespecs, 1 int_typespec) | (b) |
| E/e22_td_two_pkg | elab | `constant ^operation` x2, `ref_typespec ^constant` x2 | the --elabuhdm adjuster reduces the nested `W+W` of the definition's typedef to a minted constant and leaves the replaced operation in the serializer, unreached (the base's orphan: the operation with `ref_obj W` x2). The law runs before the adjuster, on that operation while it is reached, so the orphan held a constant + ref_typespec per name: U 12 -> 14 | (b): fixed by § modTdSubstOrphanErased619v, U 12 -> 9, idnew empty |
| E/e23_td_pkg_and_mod | elab | `constant ^operation`, `ref_typespec ^constant` | same (`W+M`): U 12 -> 13 | fixed: U 12 -> 9, idnew empty |

The same reading in the verifier's cells: T/t39, t43, t19 and K/k33, k36
(STRICT_EQUAL, one idnew key each): ours minus base = golden's reached
stamp or substituted constant; U lists identical to the base's.

All six cells read STRICT_EQUAL in both modes and come into the gate:
tests/probe/r11u619repro/cases/F/f_ref, F/f_int_cast, E/e22_td_two_pkg,
E/e23_td_pkg_and_mod.

## Verifier fixes

1. **§ modTdSubstOrphanErased619v** (src/TypeEmit.cpp
   `modTdSubstOrphans619v`, called in uhdm_main.cpp after the adjuster;
   state `modTdMade619` in LawState.h; `R11V619_ORPHAN_OFF`). After the
   elaborated tree is final, every constant § modTdBoundPkgParamSubst619
   wrote that UhdmListener does not reach is erased together with the
   detached operation subtree holding it, only when the subtree's holder is
   reached, every object of the subtree is unreached and of a modelled kind
   (operation, constant with its own ref_typespec, ref_obj), and only live
   constants are read. Default view: not called. Pair e22 (`W+W-1`,
   detached) / v11u619repro T/t44 (`W-1`, kept), word-for-word.
2. **§ pkgRealConvAbstain619v** (src/TypeEmit.cpp `pkgInitRealConv619v`,
   used by both laws; `R11V619_REALCONV_OFF`). Both laws took the package
   value for a constant where the initializer converts a real to an integer
   explicitly; golden keeps that value an operation (the bound's ref_obj;
   no folded constant at the case item). Break cells, all wrong before,
   further from golden after (an added object golden lacks): T/t36
   `int'(10.0)` 30 -> 33 objects off, t37 `$rtoi(10.0)` 24 -> 27, t40
   `Q = int'(10.0); W = Q + 0` 56 -> 59; K/k06 `int'(2.0)` 25 -> 26, k31,
   k34, k35 the same (+1). The abstention follows the parameters the
   initializer reads (k35, t40). Same predicate as 618's verifier fix at the
   package typedef. Pairs t39/t36, k33/k06, k36/k35, t43/t40.

## Attack grid (held out: tools/probe/v11u619repro/cases, tests/probe/v11u619repro/cases)

Axes of law 1 (T): instances (twice, under two parents, generate-for,
instance array: t01-t04), definition kind (program t05; class in module
t26), place (function-local typedef t06, struct member t09), typedef form
(enum base t08, packed union t10, two packed dims t11, typedef of typedef
t12, typedef used by ports t13, unused t32, two typedefs t34, signed t22,
bit t23, ascending t25), bound form (`W*2-1` t15, `$clog2(W)` t16,
conditional t18, `p::W+W` t31, part-select use t33), import (export chain
t19, explicit in body of a child t35), parameter (package `parameter` with
other names t27, `logic [7:0]` typed t28, shadowed by a module parameter
t20, module localparam of the package value t30, overridden module
parameter in the same bound t21), initializer (`int'(10.0)` t36,
`$rtoi` t37, implicit real t38, `int'(10)` t39, via a reference t40, t43),
helper encoding controls t41, t42; the orphan pair t44.

Axes of law 3 (K): initializer (shift k01, comparison k02, `$bits` k03,
sized cast of a reference k04, string k05, `int'(2.0)` k06, enum constant
k07, struct pattern k08, a second package k09, untyped k10, negative sum
k21, integer k22, bit cast k23, localparam k24, replication k26, x value
k29, conditional k30, `$rtoi` k31, implicit real k32, `int'(2)` k33, via a
reference k34-k36), case form (casez k11, case inside k12, unique k13, item
list k14, range item k15, parameter as selector k16, in a function k17,
generate case k18), instances (k19), import (explicit k20, in the body
k25, qualified read k27), a non-case read (k28).

Common to every cell, and the cell that flips it: one source file
(not flipped: the gate runs one file); the package declared before the
module (not flipped); names `p`/`pk`, `W`/`P` (flipped: t27 `pkgx`,
`WIDTH`, `word_t`); `--nobuiltin` (the gate's flag).

| verified binary vs golden (both modes) | cells |
|---|---|
| STRICT_EQUAL, base not (law works) | T: t11 t13 t15 t18 t19 t22 t23 t25 t27 t32 t33 t34 t35 t39 t43 t44; K: k07 k09 k14 k23 k26 k33 k36 |
| STRICT_EQUAL, base too (controls) | T: t06 t09 t20 t30; K: k01 k08 k11 k12 k13 k15 k17 k19 k20 k21 k22 k24 k25 k27 k28 k29 |
| not equal, nearer golden than base | T: t01-t04 (child module listed as a top, pre-existing), t12, t21, t28, t31, t38; K: k03 k04 k05 k30 k32 |
| not equal, unchanged (law abstains) | T: t05 t08 t10 t16 t26 t36 t37 t40 t41 t42; K: k02 k06 k10 k16 k18 k31 k34 k35 |
| base right, ours wrong | none |
| ours adds an object golden lacks | none after the fixes (before: t36 t37 t40 k06 k31 k34 k35) |

Coverage, law 1: golden substitutes the package parameter in a module
typedef's bound in 29 T cells; the law fires and reproduces it in 25
(t01-t04 t11 t12 t13 t15 t18 t19 t21 t22 t23 t25 t27 t28 t31 t32 t33 t34
t35 t38 t39 t43 t44; t12 t31 partly, t28 with the helper's encoding); the
gaps are program t05, enum base t08, union member t10, `$clog2(W)` t16.
Controls where golden keeps the reference (t20 shadowed by a module
parameter, t30 module localparam, t36 t37 t40 explicit real conversion):
the law does not fire. Law 3: golden stamps a case item that § 116 / § 423
do not reach in 14 K cells; the law reproduces it in 12 (k03 k04 k05 k07
k09 k14 k23 k26 k30 k32 k33 k36; k03 k04 k05 k30 k32 have another first
difference); gaps k10 (untyped), k16 (case condition).

Per cell (both modes, every cell of both grids, 169 cells): idnew prints
nothing except the explained keys above; the U list of ours equals the
base's in every cell but e22 and e23 elaborated, where it is shorter
(orphans erased); `dist.py` (reached objects, multiset distance to
golden): ours <= base in every cell.

Parents (`strictcmp --parent 3`): law 1's constants are parented at the
bound's operation in golden and ours. Their ref_typespec's actual is the
parameter's declared int_typespec (parent: the parameter) where golden
clones it per reference (parent: the ref_typespec): one record per
substituted name, the same record the base already writes for a variable's
and a struct member's bound (E/e02, e03). Law 3's constant is parented at
the import copy's param_assign in golden and at nothing in ours, exactly
as § caseItemPkgFoldTs116's d_case_lit in the base. Both are residues of
the helpers the laws share, not new.

e16, e21 (abstentions that leave a copy wrong): nearer golden than the
base in both modes, by dump lines (44 -> 28, 45 -> 30 default; 44 -> 28,
47 -> 30 elab) and by reached objects (8 -> 5, 11 -> 8). e24 (non-top):
71 -> 56 lines default, 227 -> 210 elab. The other abstentions e25, e29,
e33: unchanged.

Pass 617's TP/t20, TP/t26: NOT_EQUAL on pristine and verified, both
modes; on t26 the first difference moved from the definition's typedef
bound (now golden's) to the type-parameter clone `work@dut.c.T.tag_t`,
617's abstention. Not dropped here; whether they read equal without the
abstention is not measured.

## Switch-off identity

`R11U619_OFF=1`, and `R11U619_MODTDSUBST_OFF=1 R11U619_CIANYINIT_OFF=1`:
byte-identical to the pristine binary; `R11V619_ORPHAN_OFF=1
R11V619_REALCONV_OFF=1`: byte-identical to the implementer's rebased
binary. Every cell of both grids (the implementer's 92 and the verifier's
77, each run again after the cells moved to tests/probe), both modes: 0
differ.

## Residues (ranked by cells)

1. Non-top module listed as a top / typedef parent (t01-t04, t21, e24): pre-existing.
2. The package's own param_assign value (f_cond f_psel f_func f_neg, k02 k03 k04 k30) and the real encodings (t38, k32).
3. Law 1 gaps: program t05, enum base t08, union t10, `$clog2(W)` t16, `p::W+W` t31, copies e16 e21 t12, sized-literal encoding t28 (helper, also t41 t42 in the base).
4. Law 3 gaps: case condition k16, untyped k10, a typedef-typed parameter k37 k38 (the predicate holds, no stamp is written: the shape of UVM_CHECK_FIELDS in the sv-tests UVM rows), generate case k18 (other first difference), string encoding k05.
5. Explicit real conversions t36 t37 t40 k06 k31 k34 k35: abstained, NOT_EQUAL as in the base.
6. Object identity (opt-in parent field): the shared int_typespec of substituted constants; the case item constant's parent.

## Predicted movers (written before the gate)

- probe: the 13 conversions above and the change set1/e09 (NOT_EQUAL ->
  STRICT_NOTEQUAL); only-fresh 75 (32 r11u619repro + 43 v11u619repro
  cases, all STRICT_EQUAL); regressions 0.
- surelog: no conversion; content may move in rows with a module typedef
  bounded by an imported package parameter or a case item of a computed
  package parameter.
- uhdm2rtlil: ibex_tracer default and testflags to EQUAL; content moves in
  ibex_top_tracing and param_shadows_wildcard_import (implementer's scan).
- svtests: no conversion predicted (a grep finds no test file that both
  imports a package and holds a typedef or case on it outside the UVM
  testbenches and chapter-18 random-stability tests); content may move in
  the core rows (generated/black-parrot, basejump, scr1, rsd, tnoc, rggen).

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary (`R11U619_TRACE` set to list the firing rows), exit 0:

- probe: `regressions=0 conversions=13 changes=1 only-fresh=75
  only-committed=0`; the 13 conversions and the change are the predicted
  ones (§ caseItemPkgFoldTsAnyInit619, read above).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2` (ibex_tracer default,
  testflags), as predicted.
- svtests: `regressions=0 conversions=0 changes=0`, as predicted.

Rows where a law of the pass fired outside the probe set (trace):
ibex_tracer and ibex_top_tracing (both modes; § caseItemPkgFoldTsAnyInit619
on INSN_DRET, INSN_EBREAK, INSN_ECALL, INSN_FENCEI, INSN_MRET, INSN_WFI),
sv-tests generated/easyUVM/top and testbenches/uvm_agent_active,
uvm_agent_passive, uvm_driver_sequencer_env, uvm_monitor_env,
uvm_scoreboard_env, uvm_scoreboard_monitor_agent_env,
uvm_scoreboard_monitor_env (§ caseItemPkgFoldTsAnyInit619 on
UVM_CHECK_FIELDS, a typedef-typed parameter: no byte written, K/k38).
§ modTdBoundPkgParamSubst619 fired in no suite row;
param_shadows_wildcard_import does not move on this base (its typedef bound
is 618's).

## Content scan (gate against the control sweep of the base)

`scripts/content_scan.sh`: 48032 pairs differ in bytes, 296 in content
(219 NOT_EQUAL, 75 ONLY_SWEEP = the new probe cases, 2 STRICT_NOTEQUAL =
ApbSlave's column, 4 RAW_STRICT_EQUAL). Read:

- Suite rows (11 surelog, 38 uhdm2rtlil, all of them) and 38 sv-tests rows
  (the 8 rows where the law fired and every fifth other row): the PRISTINE
  binary rerun on the gate's own command line in this worktree reads
  STRICT_EQUAL (`--canon-fullname 2`) against the gate's database in 81 of
  87: the checkout path (`__FILE__` strings, `$error` columns), not the
  pass. Tnoc (both modes) is too large for the re-expanded walk
  (RAW_STRICT_EQUAL in the scan; no law fired there). The 4 others are the
  pass's own: ibex_tracer (conversion) and ibex_top_tracing.
- ibex_top_tracing (default, testflags), open: patched minus control = 6
  reached `ref_typespec ^constant` (the stamps of the six INSN_* case
  items); 184352 -> 184358 objects (golden 194315); no key beyond golden
  and control. Toward golden. This is the uhdm2rtlil row whose bytes moved
  while its verdict stayed not equal.
- Probe rows moved without a verdict change: r11u114repro/grid/f2/b13,
  v11u114repro/grid/set1/e03, r11u252repro/cases/F/f16_repl_operand_ctl,
  v11u114repro/grid/set2/m02: reached objects off golden 11 -> 10, 18 ->
  16, 29 -> 28, 29 -> 28; dump lines 83 -> 80, 72 -> 66, 118 -> 111, 118 ->
  111; idnew empty. Toward. set1/e09 (the change): 36 -> 33 lines.

## Landing check (master, land-change 1a)

The verified patch on the head it lands on. 45 held-out cells (sources
under `landing/`), default mode and `--elabuhdm`, judged by the lines
the patched dump adds to or removes from the base's against golden's,
by the list of all objects of the database, and by the comparator's
opt-in parent field.

- m01-m22 (§ modTdBoundPkgParamSubst619): the typedef beside a net, a
  parameter and a second typedef that name the same package parameter;
  two package parameters in one bound, the parameter in both bounds, in
  the right bound alone, in parentheses, `W-2`, three packed
  dimensions, a struct member's range, a packed dimension on a typedef
  of `logic`; the typedef used by an unpacked array, in a cast, in
  `$bits`, as a function's formal and return; in a generate-if and a
  generate-for; a child twice under a top that has the typedef too,
  three levels with the middle one twice, a child twice with an
  overridden parameter of its own beside the package one, two modules
  importing two packages that both declare `W`.
- k01-k20 (§ caseItemPkgFoldTsAnyInit619): the case in an always_ff, an
  initial, a task, a package function, an interface, a generate-for;
  two cases with the same item, the item also read by an assignment,
  two items, the same item twice in a list, an item that is an
  expression, a part select or a concatenation of the parameter, a
  nested case, no default, `priority`, `casex`, an `if` in place of the
  case, a child under a twice-instantiated parent beside a case in the
  top, both laws in one module.
- q01-q03: the generate-for cell with a literal initializer (the older
  law's ground), a generate-if, a named block.

Read: 25 cells from not equal to STRICT_EQUAL in default mode (24
elaborated), 7 (8) equal before and after, 9 not equal before and
after of which two hold the base's bytes. No cell is further from
golden than the base by lines. By objects, base against patched is the
same in every cell: a law-1 cell loses the `ref_obj W` under the
bound's operation and gains a constant and its `ref_typespec`; a
law-3 cell gains one `ref_typespec` under the case item's constant per
stamp and nothing else (the dump gains its seven lines, all reached),
so the unreached objects of every cell are the base's.

Counted as keys against golden's list, the law-1 cells stand nearer
golden or level in both directions (keys beyond golden's, keys golden
has beyond ours). The law-3 cells k01-k03, k06-k09 and k12-k18 count
one key MORE beyond golden per stamp, in both modes, and `idnew.py`
prints `ref_typespec ^constant` for them and for m02: the base holds
two unreached objects of that key in every such cell (k01: golden 11,
base 12, patched 13: the base lacks golden's stamp and holds two
golden lacks), so the count was level only because a surplus hid a
missing object. The stamp is golden's (the cells read STRICT_EQUAL);
the two unreached objects are the base's surplus, which the verifier
traced to `emitParameters`, and are named for the pass that removes
unreached objects.

One residue the grid shows: inside a generate scope or a named block
the stamp's `ref_typespec` is named after the scope (`work@dut.g[0]`,
`work@dut.blk`) where golden names it after the module instance
(`work@dut`): k18, q02, q03 go from not equal to STRICT_NOTEQUAL
(fullname). The older law writes the same name for a literal
initializer on the base (q01: STRICT_NOTEQUAL fullname before and
after), so the widened law inherits it; named for the pass that takes
the stamp's name.

Parents (`--parent 3`) in the cells that became equal: the import
typespec's parent, the shared int_typespec's parent and the case item
constant's parent differ from golden's, as they do in the base's own
equal cells of the older laws (q01 on the base: 4 records). The gate
does not compare parents; these records are for the day it does.

Pairs rerun: d_case_cast / d_case_lit differ in the initializer alone
(`32'(7'h73)` against `32'h73`), e22 / t44 in the bound (`W+W-1`
against `W-1`), t39 / t36 and k33 / k06 in `10` against `10.0` inside
the cast. e01 / e18 varies two things (the localparam is declared in
the module AND is named `M`); the single-property cells are the
verifier's t30 (a module localparam that takes the package value) and
t20 (a module parameter of the same name).

### The landing gate

The full gate on the landing binary: exit 0, no regression in any of
the five stages.

| stage | regressions | conversions | changes | new cases |
|---|---|---|---|---|
| probe | 0 | 13 | 1 | 75 |
| surelog | 0 | 0 | 0 | |
| uhdm2rtlil | 0 | 2 (ibex_tracer default and testflags) | 0 | |
| downstream | 0 | 0 | 0 | |
| svtests | 0 | 0 | 0 | |

The probe movers are the fourteen the verifier's gate read and
attributed to § caseItemPkgFoldTsAnyInit619 by switch.

Bytes against the control sweep: surelog 0 of 1242; uhdm2rtlil 4 of
3132 (ibex_tracer and ibex_top_tracing in both modes); downstream 2 of
1570 (the same two tests; their verdicts stay IDENTICAL and
EQUIVALENT). ibex_top_tracing stays open: against golden the patched
database has six objects more (184352 to 184358 of golden's 194315 in
default mode, 184268 to 184274 of 194231 with the test's flags) and no
object key that golden and the control both lack.

Content scan (our databases against the control's, all four stages
that keep them): 22 pairs read NOT_EQUAL, 75 are the new cases, 174
byte movers read equal. The 22: the fourteen probe movers, ibex_tracer
and ibex_top_tracing in both modes, and four open probe cases
(r11u114repro f2/b13, r11u252repro F/f16_repl_operand_ctl, v11u114repro
set1/e03 and set2/m02). Each of the four, read against golden on the
control and the landing binary: it stays not equal, the differing dump
lines fall (81 to 78, 116 to 109, 70 to 64, 116 to 109), what the
object list gains is one `ref_typespec` under a constant per stamp,
and `idnew.py` prints nothing.
