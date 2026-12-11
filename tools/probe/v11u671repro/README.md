# Pass 671, verifier (v11u671repro)

Base 7225cf231 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Independent verifier of tools/probe/r11u671repro. Direction in every diff:
golden (Surelog) first, ours second. Cells are run by the campaign's cell
runner (golden, the base binary, the patched binary), default view and
`-elabuhdm` / `--elabuhdm`; objects are judged by key (kind, name, line,
parent kind), reached and unreached apart.

## Verdict per law

| Law | Switch | Verdict |
|---|---|---|
| § unitParamBoundKeepsRef671 | R11U671_UNITBOUND_OFF | ACCEPT-WITH-FIX (landing check send-back): § genCaSelLiteralHoldsCopy671v (R11V671_SELLITHOLD_OFF), § unitBoundBlockLhsAbstains671v (R11V671_BLOCKLHS_OFF, written at the rebase) |
| `implicitParamTsFirstDim671` | R11U671_IMPFIRSTDIM_OFF | ACCEPT on 7225cf231; DROPPED at the rebase (§ untypedMultiDimRanges677 of pass 677 owns the site, section Rebase) |
| § genNdaBindsBlockOnly671 | R11U671_GENNDABIND_OFF | ACCEPT-WITH-FIX: § genNdaFirstOperandOnly671v (R11V671_NDAFIRST_OFF), § ndaWholeSysCallAbstains671v (R11V671_NDASYSCALL_OFF) |
| § unitBoundRefNameFromChain671 | R11U671_UNITREFCHAIN_OFF | ACCEPT-WITH-FIX: § unitRefChainTypedefAbstains671v (R11V671_UNITREFTD_OFF) |

`R11V671_OFF=1` drops the four fixes (the implementer's bytes);
`R11U671_OFF=1` drops the pass (the base's bytes; the fourth fix is
`lawFixOn`, so it goes with the pass).

## Reproduction

The implementer's binary (md5 a28fe718..., its final.bin) on its 166 cells,
both modes: 74 / 57 cells moved, every one of the 76 cases under
tests/probe/r11u671repro STRICT_EQUAL in both modes, no STRICT_EQUAL cell of
the base lost. Switch-off identity: with `R11U671_OFF=1`, and with the four
law switches set together, the implementer's binary wrote the base's bytes
on all 166 cells in both modes.

## What broke, and the fixes

### § genNdaFirstOperandOnly671v (break: 13 STRICT_EQUAL cells lost)

§ genNdaBindsBlockOnly671 files the block's nets in the initializer's map, so
every read of a block net is bound. Golden binds a block net only at the
FIRST operand: the bare initializer, or the left operand of a binary
operator, through a left-nested chain. Held-out grid (cases NX, GC, GB, GS;
the template is a generate block with `wire [7:0] gl; assign gl = a;` and
`wire [7:0] w = <expr>;`):

| expr | golden gl | base | implementer |
|---|---|---|---|
| `gl ^ 8'h1`, `gl + 8'h1`, `gl == a`, `gl << 1`, `(gl ^ a) ^ a` | bound | unbound | bound |
| `8'h1 ^ gl`, `a ^ gl`, `a ^ (gl ^ a)` | unbound | unbound | bound |
| `gl ^ gl`, `gl & gl & gl` | first bound, rest unbound | all unbound | all bound |
| `~gl`, `-(gl)`, `{gl}`, `{gl, a}`, `a[0] ? gl : a`, `f(gl)` | unbound | unbound | bound |

Every `*_later` cell of NX (if, unnamed, else, case, nested, generate-for of
three, `tri`, `wand`, the module instantiated twice) and GC u04, u09, u11,
u17 read STRICT_EQUAL on the base and CMP_FAIL with the law: 13 cells lost
(r_gl_later, t_gl_later, the five b_*_gl_later, d_tri and d_wand gl_later,
GC u04, u09, u11, u17; SC s12 `f(gl)` fell from STRICT_NOTEQUAL to CMP_FAIL
as well). No corpus row or probe case has the shape: the implementer's gate
did not show it. The fix
walks the emitted initializer after the law's emission and unbinds every
reference to a block net the law filed except the first operand. Selects of
a block net carry no binding in golden and are untouched (GS, equal).

### § ndaWholeSysCallAbstains671v (the abstention narrowed to golden)

The implementer's abstention "the initializer calls a system function" came
from six regressions of pass 228's cases (`$size(bq)` of a module bit
vector, the whole initializer). Golden on pairs (SK, SQ, SC; module objects
`bm` `bit [3:0][1:0]`, `lm`, `b1`, `l1`, a `bit` port `pp`, a logic port `a`):

| initializer | golden |
|---|---|
| `$size(bm)`, `($size(bm))`, `$size(bm, 2)`, `$left(bm)`, `$high(bm)`, `$size(pp)` | folded to a constant |
| `$size(bm) + 8'h1`, `8'h1 + $size(bm)`, `$size(bm) ^ a`, `a ^ $size(bm)`, `$size(lm) + 8'h1`, `$size(a) + 8'h1` | the call kept, `bm` / `lm` / `a` unbound |
| `a ^ $size(m)`, `m ^ $bits(a)`, `$unsigned(a) ^ gl`, `m ^ $signed(gl)`, `a ^ $clog2(P)` | every port and module object unbound |
| `$signed(a)`, `$signed(m)`, `$dimensions(bm)` | unbound |

So a call does not change golden's binding; golden folds a query only when
it IS the initializer, and our fold of that query reads the map (with the
law's map it declines: the six regressions). The law now abstains only when
the initializer, parentheses stripped, is a system call. Named residues
(the base's binding stays): SC s05 `$signed(a)`, s17 `$signed(m)`, SQ q13
`$dimensions(bm)`, q07 `$clog2($size(bm))` (golden folds it whole). The
implementer's b17 (`a ^ $bits(a)`) moved nearer (19 to 17 dump lines); what
is left is our fold of `$bits(a)` (golden keeps the call), another cause.

### § unitRefChainTypedefAbstains671v (the ur22 move)

Probe r11u426repro UR/ur22 (`typedef logic [k:0] pk_t; wire pk_t w;`): the
law's ref_typespec read `work@test.w.pk_t`, golden `pk_t`, the base
`work@test.w`: by key the same distance (one ref_typespec key differs on
each side), not toward. The cause: golden's alias copy of `pk_t` has no
parent, ours hangs on the net `w`, so UHDM's chain naming (which the law
relies on, and which is golden's mechanism) reads the net. Grid UR2:

| cell | golden | base | implementer | verified |
|---|---|---|---|---|
| r01 `wire pk_t w;` | `pk_t` | `work@test.w` | `work@test.w.pk_t` | base |
| r05 `wire pk_t w; assign w = a;` | `pk_t` | `work@test.w` | `pk_t` | base |
| r10 `module test(input pk_t a)` | chain | stored | STRICT_EQUAL | STRICT_EQUAL |
| r11 `output pk_t b` | chain | stored | STRICT_EQUAL | STRICT_EQUAL |
| probe v11u581repro X/x02 (port of a typedef) | chain | stored | EQUAL | EQUAL |

The law abstains where the bound is written in a typedef and the declaration
is no port (r01, r05, ur22 keep the base's bytes; r05's improvement is given
up with it, named). The typedef copy's parent is the open cause of those rows.

## The master's questions

1. Golden's rule for a compilation-unit parameter in a part-select bound
   (grid UB: 7 places x 7 forms, both modes):

   | place | golden | base | law |
   |---|---|---|---|
   | module body, `always_comb` in the body or in a generate block | reference, bound | same | not firing |
   | if / else / case generate, select an operand (`{a, ..}`, `~`, `?:`, `^`) | reference, unbound | constant | reference, unbound (STRICT_EQUAL, 12 cells) |
   | same, select a call argument | reference, bound | constant | reference, unbound (nearer) |
   | same, select the whole or parenthesized right-hand side | reference, bound | constant | abstains (constant) |
   | generate-for, operand | reference, unbound | same | not firing (equal) |
   | generate-for, whole / parenthesized / call argument | reference, bound | reference, unbound | not firing |
   | if-generate nested in a generate-for, operand (a02) | reference, bound | reference, unbound | not firing |

   Golden never folds the parameter: it is a reference in every place, and its
   binding follows the place's own binding rule (bound in the module body and
   procedural code, unbound under an operator of a generate scope's
   continuous assignment, bound as the whole side or a call argument). The
   base folded it in one arm only (non-loop generate scopes); the law removes
   that fold, which is golden's rule there, so it is not the test's shape. The
   whole-side abstention is a named gap (golden binds; the law would write an
   unbound reference, nearer than the constant by key but not equal); the
   bindings of the call argument, the generate-for and the nested scope are
   residues the base already had. a01 / a02 / a03 elaborated: the keys above
   golden and the base (a01 `ref_obj ZB 11:21`, a02 `ZB 15:24`, `ZB 15:31`,
   a03 `LO 8:22`, `UT 8:27`) are unreached copies; reached counts equal
   golden's. What is left in a01: the call argument's binding and constant
   parents of the definition copy; a02: the nested if-in-for binding.
2. § genNdaBindsBlockOnly671 crossed (grid NX, 52 cells, both modes): block
   net, block variable, module variable, module net, port, parameter, genvar,
   a net of the enclosing block, hierarchical names (`top.mn`, `g.gl`); wire,
   tri, wand, a delay, a strength, signed, a `logic` variable; if, unnamed,
   else, generate-for of three, case, nested; the module instantiated twice.
   Ports, module nets and variables, the enclosing block's net: unbound in
   golden everywhere, as the law has it; parameter, genvar and hierarchical
   names unchanged and equal. The elaborated view does not move (46 / 46
   equal). The breaks were the block nets (fixed above). Residues: a block
   variable (golden binds it in either position, r_gv), a delay net and a
   signed net (other differences of the cell), a `logic` variable with an
   initializer (not a net: not the law's place, base bytes).
3. `implicitParamTsFirstDim671` on WildcardConcatExtend: object keys against
   golden, default: golden-only 15 to 0, ours-only 0 to 0; testflags: golden-
   only 15 to 0, ours-only 58 to 61, and all 61 are the unreached objects of
   the base's save (the three new ones are the ranges on the unreached
   int_typespec copy). Toward golden in both modes in reached objects.
4. UR/ur22: see the fix above; with it ur22 keeps the base's bytes.
5. The four unpredicted probe conversions: r11u113repro grid/b/b26_unit_ius
   (`logic [P:0] x` assigned: a variable a continuous assignment makes a net),
   v11u520repro U/u01_port (`input logic [K:0] a`: a port), U/u19_used
   (ports and an assigned net), v11u581repro X/x02_port_both (a port of a
   typedef whose bound is `K`): all § unitBoundRefNameFromChain671, clauses
   "a port's typespec reads none" and "a declaration a continuous assignment
   turns into a net reads none"; x02 stays converted with the typedef fix
   (a port).
6. Objects: see the table below; no reached key above golden's and the
   base's count in any cell of either mode, no reached object beyond golden
   added, no cell further from golden than the base by dump lines.

The master's 16 cells (dump lines golden-patched / golden-base, verdict):

| cell | default, implementer | default, verified | elaborated, implementer | elaborated, verified |
|---|---|---|---|---|
| a01 | 74 / 186 CMP_FAIL | same | 290 / 446 | same |
| a02 | 10 / 42 CMP_FAIL | same | 30 / 124 | same |
| a03 | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL |
| a04 | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL |
| a05 | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL |
| n01 | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL (base too) | same |
| n02 | 59 / 63 CMP_FAIL | 55 / 63 STRICT_NOTEQUAL depth | STRICT_EQUAL (base too) | same |
| n03 | 113 / 119 CMP_FAIL | 111 / 119 CMP_FAIL | 504 / 504 | same |
| n04 | STRICT_EQUAL | STRICT_EQUAL | STRICT_EQUAL (base too) | same |
| n05 | 74 / 74 (base bytes) | 68 / 74 CMP_FAIL | 387 / 387 | same |
| p01 | 54 / 256 | same | 132 / 334 | same |
| p02 | 138 / 274 | same | 238 / 382 | same |
| p03 | 114 / 280 | same | 534 / 704 | same |
| p04 | 234 / 314 | same | 338 / 418 | same |
| u01 | 325 / 325 (base bytes) | same | 893 / 893 | same |
| u02 | 41 / 50 | same | 41 / 50 | same |

What is left: n02 the depth of `w0 = f(gl, a)` (a call initializer, another
cause); n03 `tri t = gl` (the bare initializer's Lhs net) and the signed
net's vpiSigned; n05 `$bits(a)` folded by us where golden keeps the call,
`$signed(gl)`'s typespec, vpiSigned. p01 to p04: the three clauses hold in a
package and an interface (and the module, header and body); what is left is
the unlocated first-dimension logic_typespec of the value constant (the
implementer's named residue), the class parameter (C::CP, written at the
whole declaration by another site in base and patched alike) and the
generate-for override `16'h0100 + i` (another site, base and patched alike).
u01: the law does not fire (pass 520's clone is not taken for a child module
instantiated twice; the implementer's f01 abstention); u02 moves the port
`b` and the assigned variable `v` to golden's nameless ref_typespec (nine
dump lines).

## Grids (verified binary, base -> verified STRICT_EQUAL, default / elaborated)

| grid | cells | moved d / e | equal d | equal e |
|---|---|---|---|---|
| implementer's 166 | 166 | 74 / 57 | verdicts identical to the implementer's binary on every cell | same |
| UB (unit bound, 7 places x 7 forms) | 49 | 15 / 15 | 25 -> 37 | 25 -> 37 |
| NX (genNda, reference x position x declaration x block, twice) | 52 | 27 / 0 | 20 -> 43 | 46 -> 46 |
| GC, GB, GS (initializer forms, selects) | 34 | 25 / 0 | 9 -> 32 | 34 -> 34 |
| SC, SK, SQ (system calls) | 46 | 26 / 0 | 11 -> 33 | 38 -> 38 |
| UR2 (typedef bounds) | 9 | 3 / 3 | 3 -> 5 | 3 -> 5 |
| AX x01-x13 (instance array, chain of three, generate-for of three, twice; every law) | 13 | 9 / 5 | 0 -> 9 | 4 -> 9 |
| LC (the master's 16) | 16 | 15 / 10 | 0 -> 5 | 3 -> 6 |

Every run exits 0. No STRICT_EQUAL cell of the base is lost (385 cells, both
modes); no cell's golden-patched dump is longer than golden-base. Objects
(all 385 cells, both modes): no reached key above golden's and the base's
count; the flagged cells (is_*, ax_e*, the unit-bound cells in the
elaborated view) flag unreached objects only, and reached objects beyond
golden fall or stay.

Unreached objects (golden / base / verified), reported only:

| cell | default | elaborated |
|---|---|---|
| AX x01 nda instance array | 0 / 7 / 7 | 0 / 132 / 132 |
| AX x02 nda chain of three | 0 / 0 / 0 | 0 / 34 / 34 |
| AX x03 nda generate-for of three | 0 / 10 / 10 | 0 / 185 / 185 |
| AX x04 nda twice | 0 / 0 / 0 | 0 / 33 / 33 |
| AX x05-x08 typedef twice, array, chain, for | 0 / 10,17,5,25 / same | 0 / 35,66,35,116 / same |
| AX x09 unit bound instance array | 0 / 10 / 7 | 0 / 111 / 135 |
| AX x10 unit bound chain of three | 0 / 1 / 0 | 0 / 46 / 53 |
| AX x11 unit bound generate-for of three | 0 / 13 / 10 | 0 / 137 / 140 |
| AX x12, x13 implicit parameter array, chain | 0 / 7, 0 / same | 0 / 29, 15 / same |

Axes every cell of a template shares, and the cell that flips each: one
instance (twice, instance array, chain of three, generate-for of three: AX,
NX t_*); a named block (NX b_unn); the net a `wire` (NX d_*); the read the
first operand (NX *_later, GC u02/u09); a literal beside it (GB t2/t3, GC
u08); a logic port (SK k08/k09 `bit` port); the select an operand (UB
whole/paren/call); a non-typedef bound (UR2).

## Switch-off identity (verified binary)

On all 385 cells, both modes: `R11U671_OFF=1` and the seven switches set
together write the base binary's bytes; `R11V671_OFF=1` writes the
implementer's binary's bytes.

## Predicted movers of the gate (written before it ran)

- probe: conversions r11u113repro grid/b/b26_unit_ius, v11u520repro U/u01_port,
  U/u19_used, v11u581repro X/x02_port_both (the implementer's four); the new
  cases of r11u671repro (76) and v11u671repro (164) only-fresh; no
  regression. A pre-check of the 387 probe cases holding a net-declaration
  initializer read no byte moved between the implementer's binary and the
  verified one.
- surelog: no status change; content moves in WildcardConcatExtend (both
  modes), and path noise.
- uhdm2rtlil: unit_scope_param_slice and
  param_packed_2d_elem_select_int_typespec convert, default and testflags.
- svtests: no mover (no untyped multi-dimensional parameter in the corpus;
  the 59 rows with a compilation-unit parameter are EQUAL and read the same
  bytes on the base and the verified binary).

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, after `python3 scripts/law_index.py`: exit 0.

    probe       regressions=0 conversions=4 changes=0 only-fresh=240 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Movers, as predicted: probe r11u113repro grid/b/b26_unit_ius, v11u520repro
U/u01_port, U/u19_used, v11u581repro X/x02_port_both (STRICT_NOTEQUAL
fullname -> EQUAL); uhdm2rtlil param_packed_2d_elem_select_int_typespec and
unit_scope_param_slice, default and testflags (CMP_NOTEQUAL -> CMP_EQUAL);
240 new probe cases (76 + 164). The one TIMEOUT of sv-tests and the one of
the surelog stage (testflags) are TIMEOUT in the committed baselines too.

## Content scan

`scripts/content_scan.sh` of the gate against the control sweep of
7225cf231: 451 pairs moved in content (240 are the new probe cases, only in
the sweep). The control was swept in another checkout, so every row that
embeds a source path differs from it; each of the 210 suite pairs it listed
was run again with the BASE binary in this worktree, with the row's own
command line, and compared with the gate's database (`uhdm-strictcmp
--canon-fullname 2`):

| pairs | base against verified | reading |
|---|---|---|
| 201 (surelog UVM rows, ApbSlave, 40 uhdm2rtlil ibex / prim rows minus the targets, 155 sv-tests rows) | STRICT_EQUAL | path noise |
| Tnoc default and testflags | byte-identical | path noise |
| sv-tests generated/tnoc | STRICT_EQUAL by the raw walk (`--no-canon`; the canonical walk overflows) | path noise |
| unit_scope_param_slice, param_packed_2d_elem_select_int_typespec, default and testflags | moved | the gate's conversions |
| WildcardConcatExtend, default and testflags | moved | open; `implicitParamTsFirstDim671`, toward golden (reached keys: golden-only 15 to 0, ours-only 0 to 0 in both modes; the three new keys of testflags are unreached) |

Probe: the four conversions, and r11u123canon arms/t07 (RAW_STRICT_EQUAL
against the control; base and verified byte-identical here). No uhdm2rtlil
row moved in bytes while its verdict stayed not equal, so no downstream
verdict can move beyond the two conversions.

## Send-back: the second copy of the generate scope (§ genCaSelLiteralHoldsCopy671v)

The landing check found that in the `--elabuhdm` view § unitParamBoundKeepsRef671
left golden's second copy of an elaborated generate scope out of the file
(cells LC a03, a04, a05: `uhdm-dump` prints golden's copy after
`\_weaklyReferenced:` as top-level gen_scope_array, gen_scope, cont_assign,
operation, indexed_part_select). The comparators do not follow vpiParent,
so no status showed it.

What holds the copy in golden. UHDM's elaborator clones the generate scope
and shares a literal constant between the original and the clone; the
literal's vpiParent is the pre-elaboration select, so the reached clone holds
the original. In golden that literal is the WIDTH of an indexed part select
(a03 `constant 7:28`, parent `indexed_part_select w (work@top.g.w)`; also
8:33) or a literal bound of a simple part select (hw06 `w[HI:2]`, hw22
`w[4:1]`). Ours wrote that literal without a parent (the literal policy keeps
select bounds parentless), so the copy hung only on the base's folded base
constant, which the law replaces by a reference; with the law nothing holds
the copy. The fix writes golden's holder: in the elaborated view, a literal
bound (width or simple part-select bound) of a select that is an operand of
an elaborated generate-scope continuous assignment's right side, whose left
side is a bare name declared in the module body, takes the select as its
parent. Measured on golden (grid HW, tests/probe/v11u671repro/cases/HW and
residues tools/probe/v11u671repro/cases/HW; clause lines in CLAUSES):

| cell | golden's copy | the copy's holder in golden |
|---|---|---|
| hw01 `{a, w[UT +: 4]}`, hw03 `w[UT + 4 -: 4]`, hw03b `w[HI -: 4]`, hw17 `4'd4` | kept | the literal width |
| hw02 `w[UT +: RB]` | none | (no literal) |
| hw06 `w[HI:2]`, hw22 `w[4:1]` | kept | the literal bound |
| hw04 `w[HI:LO]` | none | (no literal) |
| hw07 two selects, hw08 nested block, hw14 case item, hw15 else branch, hw25 for of one iteration, hw09 child twice (two copies) | kept | the literal width |
| hw10 module parameter (bound folds), hw11 `w[2 +: 4]` | kept | the literal width (and the base's folded constant) |
| hw13 whole right side `assign z = w[UT +: 4]` | none | none (abstains) |
| hw16 `y[UT +: 4] = {w[UT +: 3], a}`, hw24 `y[4:0] = {a, w[UT +: 4]}`, hw05 `y[UT +: 4] = w[3:0]` | none | (left side a select: abstains) |
| hw20 `{q, z} = ...` | none | (left side a concatenation: abstains) |
| hw19 `q[0] = ^{...}` | kept | the left bit select's index literal (the base's literal policy already) |
| hw21, hw18 block-local left side | kept | the block variable (another cause; abstains) |
| hw26 module variable left side | kept | the literal width |
| hw12 generate-for, `q[i] = ...` | none | none |

The module-parameter twins of the implementer's ug grid (m01, m09: the
bound folds) held the copy in the base, in verified.bin and now, exactly as
golden; m06 (`w[MP:2]`) did not hold it in the base nor in verified.bin
(the base's), and holds it now as golden.

Tail objects (`\_weaklyReferenced:`, typespecs aside) equal to golden's,
`--elabuhdm` (base / verified.bin / verified2.bin): a03 no / no / YES; every
HW cell in the predicate YES; every ug cell of the pass YES except m04
(the generate-for, base and verified alike: golden keeps three copies, ours
none); unit_scope_param_slice no / - / YES, param_packed_2d_elem_select_int_typespec
YES / - / YES; default view no tail anywhere (golden none). a04 and a05 hold
golden's generate-scope copy now (a04 two copies, a05 one) and miss only the
module-body copies (a04 `assign z = {a, w[ZB +: 4]}` twice, a05
`assign y[1:0] = 2'b0`, `assign y[15:6] = 10'h0`) that the base never held
either; § unitParamBoundKeepsRef671 never fires outside a generate scope, so
those are the base's (named residue, CLAUSES A line).

Objects, `--elabuhdm`, golden's keys missing in ours (base / verified.bin /
verified2.bin, the base without collection): a03 10 / 2 / 2 by key, unreached
new 25 -> 2; a04 8 / 4 / 2; a05 9 / 5 / 4; hw01 3 / 1 / 0; hw07 6 / 2 / 0;
hw09 6 / 2 / 0. No cell moved status (every cell that read STRICT_EQUAL on
verified.bin still reads it); the two uhdm2rtlil rows are STRICT_EQUAL in both
modes. The collected measure (golden/base/verified/fixed with collection on)
is taken on the rebased head, where the collection lands (section Rebase).

Switch-off identity of verified2.bin over the pass's 413 cases, both modes:
`R11V671_SELLITHOLD_OFF=1` gives verified.bin's bytes (826 / 826);
`R11U671_OFF=1` gives the base's bytes (826 / 826); the default view of
verified2.bin is verified.bin's bytes (413 / 413).

## Rebase onto 133a5d9b1 (passes 676 and 677 in)

The verified2 patch applied with one conflict, src/ParamEmit.cpp, the two
sites of `implicitParamTsFirstDim671`, where pass 677 had landed
§ untypedMultiDimRanges677 (R11U677_MULTIDIMRANGES_OFF): the same span (the
first `[..]` without a signing keyword) and one range per packed dimension.
Kept: 677's code, which is committed. Dropped: both hunks of
`implicitParamTsFirstDim671` (nothing of it is left: measured, no case needs
it). Its cases now name § untypedMultiDimRanges677 in their LAW files
(tests/probe/r11u671repro/cases/is i02, i11, i19, i20, i21, i23, i24;
tests/probe/v11u671repro/cases/AX x12, x13; residues
tools/probe/v11u671repro/cases/LC p01-p04) and its CLAUSES lines (four of
the implementer's, one of mine) are 677's law's. Measured on the rebased
binary: every case under tests/probe/r11u671repro and tests/probe/v11u671repro
STRICT_EQUAL in both modes; LC p01-p04 byte-identical to the head's
pristine binary (pn=SAME: 677 already wrote them); the uhdm2rtlil rows
param_packed_2d_elem_select_int_typespec and unit_scope_param_slice
STRICT_EQUAL in both modes.

§ unitBoundBlockLhsAbstains671v (R11V671_BLOCKLHS_OFF). With the collection
of the head on, one more shape lost golden's objects that the base held:
a bare VARIABLE the generate block declares on the left side (HW hw21
`logic [4:0] t; assign t = {a, w[UT +: 4]}`: golden keeps its copy of the
block through that variable, tail gen_scope, logic_var; golden's objects
missing base 3, verified 11). That holder is not ours to write here, so the
law abstains in the elaborated view on that shape and the base's folded
bound holds the copy again (3). A block NET on the left (hw28) keeps no copy
in golden and the law stands (the base's 2 missing go to 0 on verified,
and stay there).

Per-cell table on the head, collection on (golden/base/verified/fixed
totals; golden's keys missing base/verified/fixed; keys above golden's and
the base's count verified/fixed; tail equal to golden's base/verified/fixed),
`--elabuhdm`:

| cell | totals | missing | above | tail |
|---|---|---|---|---|
| LC a03 | 192/199/169/192 | 10/25/0 | 0/0 | n/n/Y |
| LC a04 | 353/343/325/341 | 20/32/14 | 0/0 | n/n/n (module-body copies, the base's) |
| LC a05 | 171/169/155/167 | 13/21/8 | 0/0 | n/n/n (module-body copies, the base's) |
| HW hw01 | 150/151/142/150 | 3/9/0 | 0/0 | Y/n/Y |
| HW hw09 child twice | 256/258/240/256 | 6/18/0 | 0/0 | Y/n/Y |
| HW hw21 block variable | 165/166/155/166 | 3/11/3 | 0/0 | n/n/n |
| HW hw28 block net | 156/157/156/156 | 2/0/0 | 0/0 | Y/Y/Y |
| ug u01, u09, u13 | 99/110/99/99 | 3/1/1 | 0/0 | n/Y/Y |
| ug u06 `w[MP:2]` | 111/101/101/111 | 12/12/1 | 0/0 | n/n/Y |
| ug m06 | 132/120/120/131 | 13/13/1 | 0/0 | n/n/Y |
| ug m04 generate-for | 187/166/166/166 | 27/27/27 | 0/0 | n/n/n (the base's) |
| unit_scope_param_slice | 352/381/350/350 | 5/3/3 | 0/0 | n/Y/Y |
| param_packed_2d_elem_select_int_typespec | 542/542/542/542 | 4/4/4 | 0/0 | Y/Y/Y |

(A first form of the abstention took a block net too and sent hw28 back to
the base's 2; it was narrowed to a variable.) Over all 284 cells of the
pass (both case trees, the residues, the two uhdm2rtlil rows), both modes:
no key above golden's and the base's count, and golden's keys missing in the
fixed binary never above the base's. Default view: every tail equal to
golden's (none) in all four.

Every case under tests/probe/r11u671repro and tests/probe/v11u671repro
reads STRICT_EQUAL in both modes on the rebased binary; the 21 cells that do
not are the residues under tools/probe (HW hw12, hw13, hw16, hw18-hw21,
hw23, hw24, hw28-hw30; LC a01, a02, n02 default, n03, n05, p01-p04, u01,
u02), as on verified.bin.

Switch-off identity of the rebased binary over the pass's 416 cases, both
modes: `R11U671_OFF=1` gives the head's pristine bytes; `R11V671_BLOCKLHS_OFF=1`
gives the bytes of the same tree built without that fix; in the default view
both new switches off give the binary's own bytes (both fixes are
elaborated-view only).

### Prediction of the rebased gate (written before it ran)

`tests/sweep.sh --corpus "probe uhdm2rtlil"` on the rebased binary (head
133a5d9b1): exit 0. probe: regressions 0; only-fresh 259 (the cases of
tests/probe/r11u671repro and tests/probe/v11u671repro, every one equal in
both modes); conversions: the four earlier ones may stand or have moved with
the head (b26, u01_port, u19_used, x02_port_both). uhdm2rtlil: regressions
0; conversions 4: unit_scope_param_slice and
param_packed_2d_elem_select_int_typespec, default and testflags.

### The rebased gate

`tests/sweep.sh --corpus "probe uhdm2rtlil"` on the rebased binary, exit 0,
as predicted. probe: regressions=0 conversions=4 changes=0 only-fresh=259
(b26_unit_ius, U u01_port, U u19_used, X x02_port_both: fullname ->
EQUAL). uhdm2rtlil: regressions=0 conversions=4 changes=0
(param_packed_2d_elem_select_int_typespec and unit_scope_param_slice,
default and testflags: CMP_NOTEQUAL -> CMP_EQUAL). Every golden from the
cache.

## Residues by cause

- the select as the whole right-hand side / call argument of a generate
  scope's continuous assignment, the generate-for and nested-scope bindings
  (UB ifg_whole, ifg_paren, ifg_call, forg_*, LC a01, a02);
- a block variable read in a net initializer (NX r_gv_*, implementer b11);
- a whole system call initializer that golden does not fold (SC s05, s17,
  SQ q13) or folds whole (SQ q07); our fold of `$bits(x)` in an expression
  (SC s01, s15, implementer b17);
- the bare and the call initializer's net depth (GB t5, GC u12, SC s12, s13,
  LC n02);
- the typedef alias copy's parent (UR2 r00, r01, r05; probe UR/ur22);
- the unlocated logic_typespec of a packed parameter's value constant, the
  class parameter, the generate-for override (LC p01-p04);
- golden's second copy of a module body (LC a04, a05) and of a generate-for
  scope (ug m04), held in golden by literals the base leaves parentless;
  the whole-right-side select (HW hw13) and the block-local left side
  (hw18, hw21).

## Slips

- One removal was chained behind other commands with a relative path
  (`rm -f cases/ur/ur22.sv` of a file the verifier had just copied into its
  own scratch); it ran, nothing else was touched.
- The first build of the fixes failed to compile (a `ParentRef` in a
  range-for initializer); rebuilt.
- In the send-back round, one removal of a build status file of the
  verifier's own scratch (`rm -f` of a literal absolute path) was chained in
  front of a build command instead of a call of its own.

## Landing check (master, land-change 1a)

First landing check (the verified patch on the head after pass 675):
sent back. Three held-out cells (`landing/a03`, `a04`, `a05`) read
STRICT_EQUAL under `--elabuhdm` while our file had lost the second
copy of the generate scope that golden's file holds after
`\_weaklyReferenced:` (golden's objects missing, base against
patched: 10 to 25, 20 to 32, 13 to 21). Neither comparator follows
vpiParent, so the gate could not see it. The sections "Send-back"
and "Rebase" above are the answer.

Second landing check (the rebased patch on the head after pass 677,
landing binary against the control binary of that head): 16
held-out cells (`landing/`) and the first pair of every clause
table, 34 cells, both modes. Every run exits 0 and no cell is
further from golden. Default mode: 14 convert to STRICT_EQUAL, 6
stay equal, 14 stay open (one of them from not comparable to
strict-only). Elaborated mode: 8 convert, 13 stay equal, 13 stay
open. No cell holds a key above golden's and the base's count, none
fewer of golden's objects than the base (a03 10 to 0, a04 20 to 14,
a05 13 to 8), none a new object without a parent that golden does
not have the same way; reached objects beyond golden over all cells
356 to 179.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil: 4 conversions
(param_packed_2d_elem_select_int_typespec and unit_scope_param_slice
in both modes). Surelog, sv-tests and downstream: no row changed.
Probe: 4 conversions (r11u113repro grid/b/b26_unit_ius, v11u520repro
U/u01_port and U/u19_used, v11u581repro X/x02_port_both) and 259 new
cases, all equal. Content scan against the control sweep: the
converted rows and nothing else.
