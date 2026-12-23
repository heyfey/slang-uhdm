# Pass 648, verifier (v11u648repro)

(Two rounds. The first round's verdict and numbers follow; the landing check
sent the pass back, and the second round's finding, fix and recount are in
"Second round" at the end. Where they differ the second round stands.)

Base 55bd3d0be (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4), the
implementer's patch applied (passes 643 and 645 landed after its base; the
merged places read and kept). Direction everywhere: golden (Surelog) first,
ours second. Every cell is judged by the list of ALL objects of the three
databases (golden, base, patched), reached and unreached, in both modes.

## Verdict

| law | verdict |
|---|---|
| § scopedNamedDimBounds648 | ACCEPT-WITH-FIX (context abstention, leftover drop) |
| § scopedEnumPortPaVar648 | ACCEPT-WITH-FIX (bare port, non-ANSI location, leftover drop) |
| § tdElemMemberBoundViews648 | ACCEPT-WITH-FIX (bound forms, elaborator orphan drop) |
| § patBinBoundViews648 | ACCEPT-WITH-FIX (bound forms: `q::K3`; subroutine scope) |
| § enumConstReducesInt648 | ACCEPT |
| § pavBinBoundFold648 | ACCEPT |
| § pkgTdPackedDimsWrapped648 | ACCEPT-WITH-FIX (wrap only where our wrapper is golden's) |

## Reproduction

The rebased binary is the build of the base with the implementer's patch.
Implementer grid (tools/probe/r11u648repro and tests/probe/r11u648repro, 73
cells): 22 cells CMP_FAIL to STRICT_EQUAL in each mode, none lost, as
reported. Target rows (filtered sweep, surelog and uhdm2rtlil):
struct_member_elem_writes_update_range default and testflags CMP_NOTEQUAL to
EQUAL, nothing else, as reported. Pass-290 grid (82 cells): the 13 cells the
implementer named convert, T t09_no_range moves to STRICT_NOTEQUAL (name:
golden's Elem binds `p::t`, ours a `t` copy).

## Note 1 of the master: new objects (settled by counting)

Counted per cell, all objects and the unreached ones, golden / base /
patched, both modes. The implementer's reading ("only the base's leftovers")
was wrong in two families:

- Ports (EB port_en, EC port_e_*, PV in_e_s, ou_e_s): the signal typespec
  minted before the port takes the variable route (a packed_array_typespec,
  its range, two constants and a ref_typespec) is bound by nothing. PV
  ou_e_s default: golden 106, base 109, patched 113 objects; unreached 0 to 5.
- Variables (EB var_td, var_tds, EC var_t_*, ER var_td): the base leaves two
  wrapper logic_typespecs unreached with folded constant bounds; the law
  rewrote those bounds as operation + ref_obj + constant, four objects that
  neither golden nor the base holds (EB var_td default: 124 / 134 / 145;
  unreached 17 to 21).

Both are fixed by § lawLeftoverDrop648v (below). After the fixes, over every
cell of every grid (implementer 73, pass 290 82, attack 275, multi-dim and
context 24, merge 8; both modes), no key (kind, name, line:column, parent kind
and name) of the patched file has more reached objects than both golden and
the base, and none more unreached objects than the base (scratch
`bin/allobj.py`); no cell has more dump lines to golden than the base.

## What broke and the fixes (all `fixOn(648, ...)`; `R11V648_OFF` drops them)

1. § lawLeftoverDrop648v (R11V648_GC_OFF; ModuleEmit.cpp
   `lawLeftoverSweep648v`, called in uhdm_main.cpp before the save, state in
   LawState.h). Drops, when the walk does not reach them and they have no
   parent: the port typespecs § scopedEnumPortPaVar648 leaves; a typespec
   one of whose range bounds is an expression at a bound position the laws
   recorded (§ scopedNamedDimBounds648 records the bounds of the scoped
   spelling, § patBinBoundViews648 and § tdElemMemberBoundViews648 the start
   of the operation they write); a constant at such a position (the
   elaborator's reduction of a member operation, M mod / mods, elaborated
   view). Each takes the unreached objects below it, and the operands of a
   dropped operation (a unary minus operand has no parent: W v_neg).
   Abstains whole when a kept object would name a dropped one (parent,
   operand, Actual_typespec, Actual_group). Moves 191 cells x mode of the
   grids, every one only in unreached objects.
2. § scopedDimsAbstainCtx648v (R11V648_SCOPEDCTX_OFF; EmitHelpers.h, read
   by namedTypeDimBounds and the wrapper). In an interface (W pl_iface, I
   ifc_s: golden a packed_array_var, ours a logic_var), in a function or task
   (E func, I fn_s: golden an enum_var, ours a packed_array_var) and in a net
   declaration (W pl_wire, 290 T t04_wire: golden a logic_net, ours a
   packed_array_var) our emitter writes the variable in another kind than
   golden; reading the scoped dims there handed that wrong object the
   definition view's operation (more objects than golden and the base:
   NEWKEY in I ifc_s, ifcN_s, fn_s, W pl_wire). The laws abstain there; the
   base stands.
3. § boundFormOk648v (R11V648_BOUNDFORM_OFF; EmitHelpers.h, read by the
   wrapper and by the definition views of § patBinBoundViews648 and
   § tdElemMemberBoundViews648). A definition-view operation is written only
   for a binary bound whose operands are literals, names, binary
   expressions, a unary minus or `$clog2(...)`, and whose package-qualified
   operands are not enum constants. `q::K3+1` (E v_qk3, i_qk3, o_qk3):
   emitSyntaxExpr folded `q::K3` to a constant where golden keeps the ref_obj
   (the law acted on the imported spelling too). A parenthesized bound
   (W v_par, v_shl), a bare name (v_id), a conditional (v_cond), `$bits`
   (v_bits): the wrapper's bound was a constant where golden's is an
   operation or a reference.
4. § wrapFormAbstains648v (R11V648_WRAPFORM_OFF; ModuleEmit.cpp, the pass-290
   block). The wrapper is written only over a LOGIC typedef with ONE packed
   dimension whose bounds pass § boundFormOk648v, outside the contexts of 2.
   Two or more dims (W dim2, dim2b, D s2, s3, s2two, mix*, 290 T t01, t08,
   t16, t19, t25, t26, VT vt01, vt02, vt05, vt08, vt17, vt21): our wrapper
   was a bare logic_typespec at the declaration's line, column 1, with no
   ranges and no Elem; golden's has no location, both ranges and Elem. A bit
   typedef (W td_bit, D b1, b2, T t11): ours a bit_typespec, golden a
   packed_array_typespec. Elsewhere the net binds the shared typedef as the
   base does, and the typedef keeps its own span (the implementer's clause).
5. § enumPortBareAbstains648v (R11V648_ENUMPORTBARE_OFF; ModuleEmit.cpp). An
   ANSI port whose own header names the type and no direction
   (`(p::e [N-1:0] a, ...)`, P bare): golden an enum_var with the dims
   dropped (the rule the struct arm writes as a struct_net); the law wrote a
   packed_array_var. A port that inherits the previous declaration
   (`output p::e [N-1:0] a, c`: `c`'s header is empty) keeps the route
   (P twoports, equal).
6. § enumPortNonAnsiAtHeader648v (R11V648_ENUMPORTLOC_OFF; ModuleEmit.cpp). A
   non-ANSI port's packed_array_var sits at the port-list name (golden 9:13),
   not at the declaration (ours 11:23), as § nonAnsiTpVarAtHeader299 places
   the type-parameter variable. P nonansi: CMP_FAIL to STRICT_EQUAL.

## Attack grid (STRICT_EQUAL counts; base > verified)

| family | cells | default | elaborated |
|---|---|---|---|
| W wrapper: bound forms, places, typedef kinds | 68 | 22 new EQ, 13 kept | 22 new EQ, 13 kept |
| E enum leaf: bound forms, enum constants, contexts | 97 | 62 new EQ | 62 new EQ |
| K enum constant reduction (plain logic) | 39 | 6 new EQ, 21 kept | 6 new EQ, 23 kept |
| M struct member over a typedef | 46 | 32 new EQ | 32 new EQ |
| P scoped enum ports | 21 | 10 new EQ, 6 kept | 10 new EQ, 6 kept |
| D multi-dim, bit, mixed (x23) and I contexts | 24 | 3 new EQ | 3 new EQ |
| G merge with 643 / instantiated twice | 8 | 5 new EQ | 5 new EQ |

No cell equal on the base leaves equal; no cell has more dump lines to
golden than the base. Five attack cells did not run (generator errors: P
d_in, d_out spelled `in`/`out`, P d_ref an unconnected top ref port, E o_lp a
use before declaration); none of them is a case.

## Master's notes

- Note 3 (bound forms): W v_add, sub, mul, div, asc, both, clog, three,
  lit, litl, lp: equal. v_mod, v_pow, v_neg: the wrapper is golden's, the
  folded bound's constant is UINT where golden's is INT (the imported
  spelling's same residue: W i_mod, i_pow, i_neg on the base). v_par, v_shl
  (parenthesized), v_id, v_cond, v_bits: abstain (fix 3), base stands.
- Note 5 (scoped enum port axes): output, inout, two ports in one
  declaration, two dims, a literal bound, an import in the header, no
  import, another package's enum, a typedef of the enum, the `var` keyword:
  equal (P d_inout, twoports, two_dims, lit, imp_hdr, noimp, other, td,
  var). A bare port (fix 5), a non-ANSI port (fix 6, equal). A `wire`
  port, a package-parameter bound (`[p::PN:0]`), an interface member and a
  task argument keep the base (P wire, pkpar, ifc, task).
- Note 7 (merge with 643's bound law): G mem_s, var_s, var_ov, port_s,
  mem_twice (a module with a child that declares the same parameter name;
  a module instantiated twice, one override): equal in both modes. G mem_i
  (the imported spelling): CMP_FAIL with 2 dump lines left (the struct's
  typespec's vpiInstance, another cause; base 23).
- Note 9: the implementer's named residues are not added to.

## Residues (tools/probe/v11u648repro/cases)

W v_par, v_id, v_cond, v_bits (bound forms), v_neg (INT/UINT), dim2
(two dims), td_bit (bit typedef), pl_wire, pl_iface, pl_func (contexts); E
v_qk3 (package enum constant), func (subroutine); P bare; M mod (the base's
difference), s_par, s_id (forms); D s2, b1, mix12 (form); I ifc_s, fn_s
(contexts); G mem_i. Each at the base's objects or nearer, none with an
object the base and golden lack.

## Switch-off

Over every cell of the grids, both modes (916 runs): `R11U648_OFF=1` writes
the pristine bytes everywhere; the seven law switches set together, the
same. `R11V648_OFF=1` writes the implementer's bytes on all 430 cells it
ran on. One switch at a time (cells x mode moved, of 916): GC 183,
SCOPEDCTX 13, BOUNDFORM 6, ENUMPORTBARE 2, ENUMPORTLOC 2, WRAPFORM 76.
The verified binary (trace calls added for § scopedNamedDimBounds648 and
§ enumConstReducesInt648) writes the same bytes as the binary before them on
every cell.

## Predicted movers (written before the gate)

- probe: regressions 0; the 13 pass-290 / VT cases the implementer named go
  to EQUAL and T t09_no_range to STRICT_NOTEQUAL; the 28 cases of
  r11u648repro and the 34 of v11u648repro fresh and EQUAL.
- surelog: no status mover; regressions 0.
- uhdm2rtlil: struct_member_elem_writes_update_range default and testflags
  CMP_NOTEQUAL to EQUAL; regressions 0.
- svtests: no status mover; regressions 0.

(The count of this pass's cases was 32, not 34: 60 fresh in all.)

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the verified
binary: exit 0.

- probe: regressions=0 conversions=13 changes=1 only-fresh=60. The 13
  conversions are the pass-290 / VT cases predicted (T t02, t17, t20, t21,
  t23; VT vt09, vt12, vt13, vt14, vt16, vt19, vt23, vt24), the change
  T t09_no_range NOT_EQUAL to STRICT_NOTEQUAL (name), as predicted; the 60
  fresh cases (28 of r11u648repro, 32 of v11u648repro) EQUAL.
- surelog: regressions=0 conversions=0 changes=0 (as predicted).
- uhdm2rtlil: regressions=0 conversions=2: struct_member_elem_writes_update_range
  default and testflags CMP_NOTEQUAL to CMP_EQUAL (as predicted).
- svtests: regressions=0 conversions=0 changes=0 (as predicted).

## Note 2 of the master: pass 290's clauses (trace census)

Every case of tests/probe (fenced list), default view, traces of passes 290
and 648, with pass 648 on and with `R11U648_OFF=1`:

| trace | 648 off (lines / cases) | 648 on |
|---|---|---|
| pkgTdPackedDimsDefNetShares290 apply | 43 / 30 | 0 |
| pkgTdPackedDimsDefNetShares290 ABSTAIN kind | 88 / 84 | 88 / 84 |
| pkgTdPackedDimsDefNetShares290 ABSTAIN overAlias | 5 / 5 | 5 / 5 |
| pkgTdPackedWriterKindOrder290v | 1 / 1 | 0 |
| § pkgTdPackedDimsWrapped648 | - | 33 / 27 |
| § wrapFormAbstains648v | - | 10 / 9 |

With 648 on, 290's apply (its typedef stretch and the writer order of
§ pkgTdPackedWriterKindOrder290v) is dead on Surelog v1.96: every one of its
43 sites is now a wrapper (33) or the shared typedef without the stretch
(10: T t01, t08, t16, t25, t26; VT vt01, vt02, vt08, vt17, all two-dim or
two-writer shapes, NOT_EQUAL before and after). Its abstentions are
unchanged. 290's clauses are not removed here (the switch `R11U648_OFF`
brings them back); the master may retire them.

## Note 4: where the trace-less laws act

Same census (trace calls added for the census, no byte change):
§ scopedNamedDimBounds648 reads the scoped spelling's dims in 216 probe
cases (1272 calls; r11u267, r11u264, r11u648, v11u290, r11u143verify,
v11u635, r11v133, r11u133, r11u290 and others), every one of them unmoved in
status by the gate. § enumConstReducesInt648 acts in 4 probe cases (EC
port_e_ep, var_e_ep, var_e_ep_ib, var_e_ep_lb, all r11u648repro) and in the
K attack family (6 cells to EQUAL: a plain `logic [K3+1:0]` port, variable,
unpacked array). § lawLeftoverDrop648v drops objects in 12 probe cases
(the implementer's EB, EC, ER, PV cells).

## Note 6: the open rows that moved

By all objects (golden / base / verified; unreached in parentheses):

- packed_array_enum_alias_width default 314 (0) / 323 (9) / 325 (9),
  testflags 230 / 239 / 241; packed_array_enum_alias_elem_read default
  327 / 336 / 338, testflags 243 / 252 / 254. No key above both golden and
  the base; the unreached count is the base's. Reached keys: 3 diff lines to
  golden (base 50): a parentless constant the base also reaches, the
  import_typespec's parent (base's).
- LogicTypespec default and testflags: reached objects as the base's (the
  two-dim wrapper abstains, fix 4; golden's two-range wrapper is the named
  residue); the package typedef's end is golden's 2:20 where the base
  stretched it to 7:44 (pass 290's stretch): 208 > 200 dump lines to golden.
- The nine pass-290 probe rows the implementer named: 13 rows of 290 / VT
  convert in the gate; T t09 moves to STRICT_NOTEQUAL (name); the nine
  two-dim / two-writer rows of note 2 (T t01, t08, t16, t25, t26; VT vt01,
  vt02, vt08, vt17) keep the base's objects and lose the typedef's stretched
  end golden does not write: nearer in both modes (dump lines to golden,
  base > verified: 53 > 49, 82 > 49, 82 > 49, 53 > 49, 102 > 98, 82 > 49,
  82 > 49, 82 > 49, 102 > 69), no new object.

## Content scan (against the control sweep of 55bd3d0be)

`scripts/content_scan.sh` over the gate: 51550 pairs differ in bytes, 292
content moves: 60 ONLY_SWEEP (the fresh cases), 24 probe rows, 212 suite
rows (fenced listing).

- probe: the 13 conversions, T t09 (name), the nine abstained pass-290 / VT
  rows (typedef end, nearer: note 6), and r11u123canon t07 RAW_STRICT_EQUAL
  (bytes only).
- The 212 suite rows (uhdm2rtlil 42, surelog 13, svtests 157): each rerun
  with the pristine and the verified binary in this tree, same command
  (`bin/pvcheck.sh`, scratch): 204 byte-identical, so not moved by this pass
  (the control was swept in another tree; the pristine binary here reads
  NOT_EQUAL against the control in them too, ibex_csr: an `$error` message
  constant; the svtests rows are UVM ones and the ibex rows). 8 moved by the
  pass: struct_member_elem_writes_update_range default and testflags (the
  conversion), packed_array_enum_alias_width and _elem_read default and
  testflags (note 6, nearer, no new object), LogicTypespec default and
  testflags (note 6, nearer). No sv-tests row is moved by the pass.

## Second round (sent back at the landing check)

### The finding

A variable over a scoped package logic typedef with LITERAL bounds
(`p::t [3:0] v;`, the implementer's own gate case
tests/probe/r11u648repro/cases/ER/var_td_lit): golden / base / first verified
90 / 100 / 105 objects, beyond golden (by key, all objects) 11 to 15. The
exporter builds two typespecs for the scoped spelling and drops them (the
base's leftovers, unreached, no parent, each with a range, two constants and
a ref_typespec); the wrapper of § pkgTdPackedDimsWrapped648 writes golden's
one; both leftovers stay beside it: four objects per variable beyond the
base's count. Reproduced on the first verified binary: 74 cells of the grids
rose (all the literal-bound wrapper cells, the pass-290 / VT cells among
them), and the master's 16 sendback cells.

### Why my count missed it

The check (scratch `bin/allobj.py`) split every key into its reached and
its unreached objects and compared the reached ones against golden and the
unreached ones against the base, separately. At the key `range 5:8
^logic_typespec ''` the base holds two unreached objects and golden one
reached; the first verified binary holds golden's reached one plus the
base's two unreached: reached 1 <= golden 1, unreached 2 <= base 2, so
neither test fired, while the key's total rose from 2 to 3 against golden's
1. One of the base's unreached copies had stood in for golden's object, and
the split let the stand-in and golden's own object coexist. (The README's
"no cell has more unreached objects than the base" was true and was the
wrong measure.) The count now used (scratch `bin/beyond.py`) does not split:
per key, all objects; beyond golden = the sum over keys of what exceeds
golden's count; a cell fails when it rises over the base's, or when a key is
above both golden's and the base's.

### The fix (all `fixOn(648, ...)`)

1. § lawLeftoverAnyBound648v (R11V648_GCANYBOUND_OFF): the collector's
   predicate is the rule, not a bound form: a typespec no walk reaches,
   without a parent, built over a bound the laws read or wrote (any form)
   leaves the file. The wrapper also records its bounds at the place this
   exporter writes them (a bound inside a macro: the expansion's line, VT
   vt14_macro). The leftovers are the base's own building (the base writes
   them too, the imported spelling as well); not minting them would change
   the base's path for every scoped and imported typedef, so the drop stays
   where the laws act.
2. § lawLeftoverNoLocConst648v (R11V648_GCNOLOC_OFF): elaborated view,
   where the laws wrote: the elaborator's intermediate constants (no parent,
   no location, named by nothing) leave (a struct member `p::t [K3+1:0] m`:
   two beyond the base's count; F t_encop_mem, t_clog_mem).
3. § lawLeftoverPerRoot648v (R11V648_GCPERROOT_OFF): the collector's safety
   check reads EVERY field (a walk from each kept unreached object) and keeps
   only the roots a kept object names, not every root. A first build with the
   no-location clause and the four-field check erased constants a kept
   object still named and broke the elaborated files of 150 cells (caught by
   the grid, never shipped); with the full walk none breaks. Each object has
   one owner root (one pass, linear: ibex_top elaborated 2.9 s, the same
   bytes as the slow first form).

### Recount (verified2 binary, every cell of every grid, both modes)

Grids: the implementer's 73, pass 290's 82, my attack 271 (4 did not
compile), multi-dim and context 24, merge 8, the new form x place grid 152
(F: 11 bound forms — literal, sized literal, parameter, parameter
operation, localparam, operation, enum constant, enum-constant operation,
`$bits`, `$clog2`, a function call — x 7 places — module variable, two
variables, port, struct member, generate block, function local, a module
instantiated twice — x 2 leaves, scoped logic typedef and scoped enum; 2
cells do not compile: a port bound naming a body localparam), and the 16
sendback cells. Objects beyond golden (sum over cells), base -> verified2:

| grid | cells | default | elaborated | cells with a rise |
|---|---|---|---|---|
| implementer | 73 | 680 -> 508 | 1138 -> 966 | 0 |
| pass 290 | 82 | 692 -> 458 | 1310 -> 1076 | 0 |
| attack | 271 | 2617 -> 1684 | 4501 -> 3568 | 0 |
| multi-dim, contexts | 24 | 244 -> 214 | 308 -> 278 | 0 |
| merge | 8 | 51 -> 14 | 137 -> 100 | 0 |
| form x place | 152 | 1939 -> 1231 | 3651 -> 2943 | 0 |
| sendback | 16 | 156 -> 84 | 252 -> 180 | 0 |

1252 cell x mode, 0 with a rise. The keys above both golden and the base: 4
(F t_bits_gen, t_bits_port, both modes), one each: `constant ^operation` at
the `$bits(b)` operand. Read: the definition view's operation of the scoped
spelling holds the folded `$bits` value where golden holds the `$bits` call;
it is the same constant the base put directly in the range (the object
moved under golden's operation, no object added; beyond golden 15 -> 10 and
15 -> 15). Named as a residue (tools/probe/v11u648repro/cases/F). The
master's table on verified2: ER var_td_lit 90/100/95 (beyond 11 -> 5),
96/112/107 (17 -> 11); L l1, l2, X w1 11 -> 5 / 17 -> 11; L l3 17 -> 10 /
23 -> 16; L l6 11 -> 5; the controls L l4, l5, l7, X e1 5 -> 0; L l8, X c2,
X e2, X w2 unchanged; X b1, c1 12 -> 5; X b2 13 -> 6.

No status lost against the first verified binary or the base on any grid; the
form x place grid adds 32 cells newly STRICT_EQUAL in both modes.

### Switch-off (second round)

On every cell of the second-round grids, both modes (1252 runs, uncompilable cells left out):
`R11U648_OFF=1` writes the pristine bytes everywhere, the seven law switches
set together the same; `R11V648_OFF=1` writes the implementer's bytes on all
their cells. One new switch at a time (cells x mode moved, the cells that do not compile left out): GCANYBOUND 372,
GCNOLOC 2 (F t_clog_mem, t_encop_mem, elaborated), GCPERROOT 278 (all
elaborated: without it the whole sweep abstains there).

### Predicted movers of the second gate (written before it)

As the first gate: probe 13 conversions (pass 290 / VT), T t09 to
STRICT_NOTEQUAL, the fresh cases (28 of r11u648repro, 40 of v11u648repro)
EQUAL; surelog nothing; uhdm2rtlil struct_member_elem_writes_update_range
default and testflags to EQUAL; svtests nothing; regressions 0 everywhere.

### Second gate (verified2 binary) — exit 0

- probe: regressions=0 conversions=13 changes=1 only-fresh=68: the 13 pass-290
  / VT conversions and T t09 (name) as predicted; the 68 fresh cases EQUAL.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2: struct_member_elem_writes_update_range
  default and testflags CMP_NOTEQUAL to CMP_EQUAL.
- svtests: regressions=0 conversions=0 changes=0.

As predicted.

### Second content scan (against the control of 55bd3d0be)

300 content moves: 68 ONLY_SWEEP (fresh cases), 24 probe rows (as the first
scan), the same 212 suite rows as the first scan. Each of the 212 rerun with
the pristine and the verified2 binary in this tree: 200 byte-identical (the
control's other tree, as in the first round), 12 moved by the pass, read by
all objects (golden / base / verified2, beyond golden base -> verified2,
unreached base -> verified2), no rise and no key above both golden and the
base in any:

| row | objects | beyond golden | unreached |
|---|---|---|---|
| struct_member_elem_writes_update_range default / testflags | 670/693/695, 586/609/611 | 30 -> 29 | 27 -> 27 |
| packed_array_enum_alias_width d / t | 314/323/319, 230/239/235 | 24 -> 6 | 9 -> 3 |
| packed_array_enum_alias_elem_read d / t | 327/336/332, 243/252/248 | 24 -> 6 | 9 -> 3 |
| LogicTypespec d / t | 120/119/119, 36/35/35 | 7 -> 7 | 7 -> 7 (typedef end golden's) |
| ibex_top d / t | 157812/149808/149552 | 6206 -> 5950 | 608 -> 352 |
| ibex_top_tracing d / t | 194315/184358/184082 | 7640 -> 7364 | 721 -> 445 |

ibex_top and ibex_top_tracing are new movers of this round: the collector
now also takes the base's leftover typespecs over literal bounds the laws
read there (256 and 276 unreached objects, nothing reached moves; status
unchanged). No sv-tests row is moved by the pass.

## Landing check (master, land-change 1a)

First round, on the head after pass 647 (the first verified patch): 26
held-out cells (`landing/` v01 to v15 variables over a scoped logic
typedef, m01 to m05 struct members, n01 to n03 enum arrays, q01 to q03
enum ports) and the first clause pair of every law. The cells showed no
rise; the clean twin of the wrap law's pair, `landing/X_w1_one_dimension`
(`p::t [7:0] v`), did: four objects neither golden nor the base holds,
in both modes, the cell reading STRICT_EQUAL. Measured on the verifier's
own binary and base in every literal-bound cell (`landing/L_l1` to
`L_l8`, the implementer's ER/var_td_lit). The patch went back; the
second round above is the answer.

Second round, on the head after pass 649, landing binary against the
control binary of that head, both modes, every cell read by the list of
all objects (`idlist`, `idnew.py`), 180 cell readings:
- the 26 cells of the first round, the 16 sendback cells, the first
  pairs of the thirteen first-round laws, and 16 new cells (`landing/`
  k01 to k16) on what the form-by-place grid of the second round holds
  fixed: the typedef (a typedef of a typedef, an imported one, a `$unit`
  one, the struct's own package), a second unpacked dimension, an
  initializer, a net, a macro bound, a local of an always block and of a
  task, a function's return type, a typed parameter, an interface, two
  declarations and two modules with the same bound.
- No cell has more objects beyond golden than the base; `idnew.py`
  prints nothing in any; none equal before and not equal after. 59
  readings STRICT_EQUAL in default mode, 60 elaborated.
- The literal-bound cells: beyond golden 11 to 5 (L_l1, l2, l6, X_w1),
  17 to 10 (l3), all STRICT_EQUAL; k10, k11, k12 (two declarations, two
  modules, a macro bound) convert.
- One family reads more of golden's objects missing by key count: a
  parenthesized bound, `p::t [(N-1):0] v` (X_b2, the verifier's W
  v_par): beyond golden 13 to 6, golden's missing 5 to 8. The collector
  erases the base's two unreached typespecs (ten objects); three of
  their keys are keys golden holds and ours lacks reached. Nothing
  reached is lost: the walk differs from golden in 43 dump lines, 51 on
  the base. Open before and after, a residue (the wrap law abstains for
  this bound form).
- Open and nearer, as in the first round: v05 (type), v07, v08 (file),
  v12 (name), v10, v11, v14, q03, n03; k02, k04, k09, k14 nearer or at
  the base's keys; k01, k06, k07, k15, k16 the base's bytes.

Pairs: the three collector laws of the second round name pairs that
differ in more than their property (F t_lit_var / EB var_tdi and the
like). Clean twins, read with each switch off by the count of all
objects: `landing/L_l1_literal_bounds_3_0` / `k03_imported_typedef_literal_bound`
(the scoped spelling: the any-bound collector drops ten objects per
variable; the imported one: no law writes, the base's bytes);
`landing/Y_n1_member_bound_by_clog2` / `Y_n2_member_bound_literal` (the
no-location constant: one object, elaborated view only; none for the
literal); `landing/Y_r1_instantiated_twice` / `Y_r2_instantiated_once`
(twenty and ten objects collected: per instance).
The per-root switch is not independent: with `R11V648_GCPERROOT_OFF`
alone the collector runs its older four-field safety check over the
wider roots and the elaborated file of the verifier's F cells cannot be
restored (the state the law repairs); together with
`R11V648_GCNOLOC_OFF` the file is whole.

### The landing gate

Full gate on the landing binary at the head after pass 649: exit 0,
`regressions=0` on all five stages. uhdm2rtlil
struct_member_elem_writes_update_range, default and testflags, to
CMP_EQUAL; downstream packed_array_enum_alias_elem_read and
packed_array_enum_alias_width from EQUIVALENT to IDENTICAL; probe 13
conversions (r11u290 T t02, t17, t20, t21, t23; v11u290 VT vt09, vt12,
vt13, vt14, vt16, vt19, vt23, vt24), 1 change (r11u290 T t09 to
STRICT_NOTEQUAL name) and 68 new cases, all EQUAL; Surelog suite and
sv-tests: no verdict moved. These are the verifier's predicted movers
and no other.

Content scan against the control sweep: the converted rows, the new
cases, the pass-290 probe rows and three open tests in both modes, read
against golden (objects beyond golden, golden's objects missing, before
to after; `idnew.py` prints nothing in any):

| row | beyond golden | golden's missing |
|---|---|---|
| packed_array_enum_alias_width, both | 24 to 6 | 15 to 1 |
| packed_array_enum_alias_elem_read, both | 24 to 6 | 15 to 1 |
| LogicTypespec, both | 7 to 7 | 8 to 8 |

LogicTypespec moves in one field, the typedef's end line (7:44 to
golden's 2:20): dump lines differing from golden 53 to 49.

Byte comparison: Surelog suite 14 of 1252, uhdm2rtlil 34 of 3182,
downstream 17 of 1595. Beyond the rows above, every one reads
STRICT_EQUAL against the control's database and differs by unreached
objects the collector drops, nothing added: 5 to 48 objects in
seventeen tests (PackedEnumPort, PortComplex, PortPackage, StructArrayNet,
BitsSelectedPrimaryGenvar, EnumArray, EnumArrayListedElements,
StructPackedOutput, VarPassedTo2Submodules, dyn_field_select,
packed_array_of_structs_net_elem_write, packed_struct_2d_row_actual,
packed_struct_array_member_read, packed_struct_array_net_elem,
pkg_struct_packed_array_partsel_port_conn,
unpacked_array_typedef_packed_elem,
ff_reset_loop_named_pattern_cfg_index), 256 in ibex_top, 276 in
ibex_top_tracing, 128 and 5602 in Earlgrey_0_1 (default, testflags).
Ten of these tests now hold no object beyond golden's in default
mode. In two, erased unreached objects had keys golden holds and ours
lacks reached (ff_reset_loop_named_pattern_cfg_index, golden's missing
584 to 589 by key count; Earlgrey_0_1 default, 23237 to 23238): not
reachable in ours before either.
