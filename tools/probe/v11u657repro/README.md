# Pass 657, verifier (v11u657repro)

Base fa95bedea (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4), the
implementer's patch (r11u657repro) applied with `git apply -3`. Verifier
grid built from the constructs' axes before reading the implementer's
cases: cases under tests/probe/v11u657repro/cases (strictly equal in both
modes, LAW files) and tools/probe/v11u657repro/cases (residues). Clauses
added by the verifier: CLAUSES (the implementer's table stays whole).

## Verdicts

| law | verdict |
|---|---|
| § pkgAliasBitsKeeps657 | ACCEPT-WITH-FIX: § pkgAliasBitsCallFreeAbstain657v |
| § scopedSysArgRefScopeSpan657 | ACCEPT |
| § pkgStructAliasWriteUnparent657 | ACCEPT (two named gaps, x02 x03) |

### What broke: a call-free compound operand beside the kept call

`logic [-1+$bits(cfg_pkg::word_t):0] v` (VL l16): golden keeps the
operation over the `$bits` call and folds the operand `-1` into ONE
constant (`INT:-1`, vpiConstType 7, located at the operator token). The
law's unfolded emission wrote a unary-minus operation over `UINT:1`: two
objects golden lacks (default: beyond golden 1 -> 2; --elabuhdm 7 -> 9,
idnew printing `operation 7:10 ^operation`, `constant 7:11 ^-`). The same
holds for every compound operand that holds no call: `-4'd1`, `-'d1`,
`+(-1)`, `~0` (golden `UINT:18446744073709551615`), `!0` (VU u01-u03,
u05, u07), `(1+1)`, `2*1`, `1+1+...`, `1 ? 1 : 2`, `+(-(1))` (VK k01-k03,
k05, k06). An operator whose operand holds the call is written as golden
writes it: `-(-$bits(..))-1` (u04), `+$bits(..)-1` (u08), `$bits(..) > 4
? 6 : 3` (l17), `int'($bits(..))-1` (l18), `$bits+$bits-1` (l19); and so
is a parenthesized lone literal `(1)` (k04).

Fix: § pkgAliasBitsCallFreeAbstain657v (`R11V657_CALLFREE_OFF`), in the
law's syntax walk (`pkgAliasBitsCall657`, src/TypeEmit.cpp): an expression
node beside the call that is not a literal, not a parenthesis, not a data
type and holds no invocation makes the law abstain (the base's fold
stands, its bytes return). Reproducing golden's folded constant (value
encoding per literal form and the operator-token span) would be a law of
its own; it is the named abstention. Pairs (CLAUSES): p01 `+-1` / p00
`- 1`; p02 `(1+0)` / p03 `(1)`; p04 `+$bits(..)` / p01. No state, no
header.

## Reproduction (base fa95bedea, the implementer's binary rebased.bin)

- uhdm2rtlil bits_pkg_typedef_alias, both modes: pristine CMP_NOTEQUAL,
  patched CMP_EQUAL / strict equal (verify_golden.py, --filter); the same
  on the verified binary.
- The implementer's 96 cases, both modes: every verdict as reported (48
  strictly equal in both modes on the patched binary); idnew prints no key
  in any cell; no cell's objects beyond golden rise above the base's.
- Generate cells GS g1s/g1u: totals golden 160, base 154, patched 163 in the
  default mode; beyond golden 9 -> 6. The six objects beyond golden after
  the law are the base's: three `logic_typespec 0:0` and three more
  `logic_typespec 7:5` without parent (golden has the three 7:5 typespecs
  under `logic_var v`); the law adds no key (the `operation`, `$bits`
  call, `ref_obj` and `constant 7:31` keys rise from 1 to golden's 4).
- The twelve unpredicted probe movers, both modes, all objects per key
  (no key printed) and scoped ref_obj spans (distance to golden 2 -> 0 in
  each): v11u568repro VB x01 x08 x11 x15 x24 x25 x28 x29 (file 2 -> 1: the
  remaining record is pass 568's own residue, a location-less
  int_typespec) and x19 x30 (endcol -> EQUAL) are moved by
  § scopedSysArgRefScopeSpan657 at the `$bits(pk::s_t)` port range, which
  pass 568's law (the pattern parameter's clone) does not read: its
  clauses stand. r11u525repro W w05_alias, w10_alias_port (fullname ->
  EQUAL) are moved by § pkgStructAliasWriteUnparent657: pass 525 recorded
  them as "STRICT fullname" residues of `p::ta v` written by a continuous
  assignment; the law closes that residue and contradicts no clause of 525.

## Attack grid (verified binary; both modes; P = pristine, N = verified)

Counts: cells; golden differs from the base (not strictly equal in a
mode); converted to strictly equal in both modes; equal on both binaries;
broken (pristine equal, verified not).

| grid | axis | cells | base != golden | converted | equal both | broken |
|---|---|---|---|---|---|---|
| VL | law 1 places and forms: function/task argument, function and block local, class member, parameter type, parameter port, type parameter default, two packed dims, enum base, chain of 3, alias of an imported type, package type parameter, direct vector, parentheses, operator forms (`-`,`+`,`*`,`/`,`<<`,`?:`, cast, two calls), unsized decimal, both bounds, inout net, net declaration assignment, same name in another package, union target, `$unit` alias, class alias, program, generate condition, parameter override, expression statement, forward typedef, unpacked target, instance array, package variable, another package's struct member | 38 | 38 | 25 | 0 | 0 |
| VG | generate-for 1/2/3 iterations x sized/unsized/plain literal, nested for, if in for, case generate, child in a loop (1, 3) sized/unsized, child port in a loop | 18 | 18 | 3 | 0 | 0 |
| VU, VK, VP | operand forms beside the call (unary, binary, conditional of literals; operators over the call); pairs; a module-local alias (p05) | 20 | 18 | 6 | 2 | 0 |
| VS | law 2: `$size`, `$clog2`, `$bits`, `$left`, `$high`, `$typename`, `$isunknown`, a user function; type, parameter, localparam, enum constant, enum type, package variable, class static, `$unit::`; parentheses, spaces around `::`, macro argument; bound, localparam initializer, continuous assignment, procedural, generate condition, assertion, second argument, another package's member, function return, interface, net, parameter type, element select; generate-for 1/2/3; child in a loop | 34 | 27 | 10 | 7 | 0 |
| VW, VX | law 3: always_ff, initial, port connection, force, part-select, concatenation on the left, pattern on the right, net, inout, unpacked element / whole, packed array, two signals (written second), two instances, program, enum alias, vector alias, chain of two, base written / alias not, delay, wildcard import, alias of an imported base, always_latch, interface member, function local, base and alias written, output port, generate for/if, child in a loop, upward hierarchical write, untaken / taken branch, type parameter, module typedef over the alias, program / module child, alias as function argument | 42 | 28 | 14 | 14 | 0 |

Objects (idlist195, idnew.py; every cell, both modes): no cell's objects
beyond golden rise above the base's on the verified binary; idnew prints a
key in one cell only, VX x07 (`struct_typespec wp::node_t 2:11 ^-`): the
base's own listing object with its package parent removed (totals 97/97/97);
golden's parentless listing object sits at the function argument's location
7:41, a line difference the base has.

Generate-scope cells (VG, both modes; totals golden / base / verified,
beyond golden base -> verified), default mode: for1 135/133/136 3->2,
for2 152/148/154 6->4, for3 169/163/172 9->6, nested 185/177/189 12->8,
if-in-for 167/163/169 6->4, case 142/140/143 3->2, inst_loop1s
181/178/181 1->0, inst_loop3s 267/258/267 3->0, inst_loop3u 276/258/267
3->0, port_loop3u 270/234/270 12->0; --elabuhdm: for3 195/198/207
18->15, nested 223/227/239 24->20, inst_loop3s 327/411/420 96->93,
port_loop3u 315/354/390 87->75. Every rise of a total is golden's objects
(the kept call's operation, call, ref_obj and constant per copy).

Scoped ref_obj spans (every cell, both modes): 129 cells move toward
golden, none away; 10 cells move a span on an object golden lacks (golden
folds or substitutes there): VS s06 s18 s24 s28 s31-s33, the implementer's
GS s1, SP sp06 sp11.

Parent records (`uhdm-strictcmp --parent 3`, golden against base and
against verified, every cell): law 3 cells fall to 0 wherever the law
fires (w01 4 -> 0, ...), none rises. Cells where the count reads 0 -> n
are cells whose base is CMP_FAIL, where the comparator stops before the
parent stage: the records are the base's parentless generate-copy and
package-variable typespecs (present by key in the base), a struct
listing's package name (l12) and a cont_assign parent name (l22), each
present in the base by key (kind, name, line, parent kind and name).

### What golden shows on the master's questions

- `$bits(P::alias)` outside a range bound: golden keeps the call in a
  parameter override (l32) and an expression statement (l33); in a
  generate condition (l31) golden elaborates the OTHER branch (the call
  is not sized). Ours folds there, as on the base: not this law's place.
- Law 2, "the span ends at the last `::`": not golden's rule. `p::C::t`
  and `C#(8)::t` span through the last `::` (sp15, sp14, l29), but
  `$unit::ut_t` spans the whole name (s13). The law's identifier-scope
  clause stands; the nested, parameterized and `$unit` scopes are named
  abstentions (ours folds the call in each). Spaces around `::` are inside
  the span (s11, golden 10:16-10:21), and a macro argument spans the same
  (s12, equal).
- Law 3, the default mode: golden unparents in both modes (v01, w01 equal
  in both). Golden keeps the parent for always_ff, initial, force,
  part-select, concatenation on the left, port connection, always_latch,
  function local, upward hierarchical write, program, untaken branch,
  interface member; it unparents for a pattern on the right, a net, an
  inout, two instances, a chain's last alias only (w19), a delay, an
  output port, a module signal written in generate-if/for, a child in a
  loop, a taken branch. Gaps (golden unparents, the law does not fire): a
  type parameter whose value is the alias (x02) and a module typedef over
  the alias (x03).

## Residues ranked (first difference after the verified binary)

1. VU, VK, VP p01 p02, VL l16: golden's folded constant of a call-free
   compound operand (the fix's abstention; base bytes).
2. VG gl_for*, gl_nested*, gl_if_in_for_u, gl_case_s: the base's
   parentless generate typespecs (fullname).
3. VX x02, x03: law 3 gap (golden unparents through a type parameter or a
   module typedef).
4. VL l29: class alias in a package, golden keeps the call in both views.
5. VL l10, l13, l27, l34, l35, l37, l38; VS s01, s04-s06, s08, s11, s13,
   s18, s19, s21, s22, s24, s28, s29, s31-s33; VW w09-w13, w18, w22, w25,
   w31-w33; VX x07; VG gl_inst_loop1u/3u (golden's elaborated cont_assign,
   default mode): other causes, as on the base.

## Switch-off identity

- All 247 cells of both grids, both modes: `R11U657_OFF=1` gives the
  pristine binary's bytes (494/494); `R11V657_OFF=1` and
  `R11V657_CALLFREE_OFF=1` give the implementer's binary's bytes
  (494/494 each).
- The whole probe set of the worktree before the verifier's cases were
  added (47,787 cases, the probe stage's command line `dut.sv
  --single-unit --nobuiltin`): `R11U657_OFF=1` equals the pristine binary
  and `R11V657_OFF=1` equals the implementer's binary on every case (0
  differences of 95,574 comparisons).

## Prediction (before the gate)

- probe: conversions 4 (r11u525repro W/w05_alias, W/w10_alias_port;
  v11u568repro VB/x19, VB/x30), changes 8 (v11u568repro VB x01 x08 x11 x15
  x24 x25 x28 x29, STRICT_NOTEQUAL file 2 -> 1), only-fresh 129 (48 of
  r11u657repro, 81 of v11u657repro), regressions 0. The fix moves none of
  the 32 existing probe cases holding a scoped `$bits` argument (bytes
  identical to the implementer's binary).
- surelog: no mover.
- uhdm2rtlil: conversions 2 (bits_pkg_typedef_alias default, testflags).
- svtests: no mover. Two rows hold a scoped system-call argument
  (chapter-8 8.23, a call `test_cls::next_id()` inside a procedural
  `$display`; 8.25.1, rejected by both tools); the bundled UVM library
  holds none.

## Untaken targets (the implementer's table)

- struct_member_typeparam_array: agreed, the type-parameter default
  ground of passes 647/653 (grid TP); the operation alone would not
  convert it.
- OverriddenTableSelect, param_genscope_localparam_elem_override,
  genvar_param_slice_by_struct_array_member: agreed, a kept concatenation
  of a multi-dimensional packed parameter (pass 648's long tail).

## Gate

Verified binary (md5 6085b86debea5278234868386bbee06c),
`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

    probe      regressions=0 conversions=4 changes=8 only-fresh=129 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

Movers, each as predicted: probe CONVERSION r11u525repro W/w05_alias,
W/w10_alias_port, v11u568repro VB/x19, VB/x30; CHANGE v11u568repro VB x01
x08 x11 x15 x24 x25 x28 x29 (file 2 -> 1); uhdm2rtlil CONVERSION
bits_pkg_typedef_alias default, testflags. No other mover.

Content scan against the base's control sweep (fa95bedea): 52,464 pairs
differ in bytes; 52,116 STRICT_EQUAL; 344 moved in content:

- 129 ONLY_SWEEP: the pass's new cases (48 r11u657repro, 81 v11u657repro).
- 12 probe pairs: the gate's movers above (W w05 w10, VB x01 x08 x11 x15
  x19 x24 x25 x28 x29 x30), read against golden in the reproduction.
- 1 probe pair r11u123canon t07 (RAW_STRICT_EQUAL): the verified binary
  writes the pristine binary's bytes on it in this worktree.
- 2 uhdm2rtlil pairs: bits_pkg_typedef_alias, the conversions.
- 47 suite pairs (MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, ApbSlave,
  Tnoc; the ibex family and prim_lfsr_perm of uhdm2rtlil, both modes):
  the pristine binary rerun on each row's own command line in this
  worktree gives a database STRICT_EQUAL (--canon-fullname 2) to the
  gate's in 45 and byte-identical in Tnoc's two; all 36 uhdm2rtlil pairs
  are byte-identical. Checkout-path noise: no uhdm2rtlil row other than
  the target moves in bytes, so no downstream verdict can move elsewhere.
- 157 sv-tests pairs (UVM, chapter-16 `-uvm`, chapter-18 constraint rows,
  generated UVM classes and examples, easyUVM, tnoc, testbenches): a spread
  sample of 16 rerun with the pristine binary on their own command lines
  reads STRICT_EQUAL to the gate's (tnoc by the raw walk).

## Second round (sent back at the landing check)

The landing check found NEW UNREACHABLE OBJECTS in the elaborated view
where the module imports the alias's package and writes the qualified
call in a bound (lc657 sendback s01, s02, s03, m25: `constant ^-`, the
`$bits` call and its `ref_obj`, 3 per cell). Round 1 never counted
unreached objects; round 2 counts, in every cell and both modes, all
objects per key (golden / base / patched) and the objects a listener
walk from the designs does not reach, per key, for base and patched.

### Cause

With the package imported into the scope, UHDM's adjuster
(UhdmAdjuster::leaveSys_func_call, elaborated view only) can resolve
`pk::alias_t` through ExprEval and reduces the kept call: it swaps a fresh
unparented constant into the operation and leaves the call and its
argument below it, attached nowhere; leaveOperation then reduces the
operation over it too, and since its parent is a range (an arm
updateParentWithReducedExpression does not have) the second constant is
taken by no holder. Surelog runs the same adjuster on the same tree and
saves with garbage collection on (golden: one constant ^- in the
signal's operation, the call kept in the other typespec, nothing
unreached); this exporter saves without it. Without the import (or with
an import of another name) ExprEval cannot resolve the name, nothing is
reduced, nothing is left. The grid then showed three more shapes of
the same leftover and two places where the kept call is not golden's:

- an unsized literal operand (`-'d1`): the fold mints the literal again
  (golden `'d1` constant ^-, size 64) and the written one stays below the
  operation unreached (IO o3unsized, IG o3unsized: 1 to 10 per cell);
- a signal in a generate-for or generate-if under a module import:
  ExprEval sizing the signal's typespec through the kept operation (the
  reduction of the block's `assign y = '0`) mints location-less
  unparented constants holding the bound's value (`INT:6 0:0 ^-`, 2 to 4
  per cell);
- an import INSIDE the generate block that declares the signal: golden
  folds the call in the elaborated signal's typespec, ours (whose
  generate scope does not carry the import's copies) keeps a second call
  and argument, reached, above golden (IO/IA/IG i6gen: 1 to 5 calls);
- a NET declared with an initializer in a generate block (with or
  without an import): the base writes the typespec twice where golden
  holds one, and the kept call doubles the extra copy's content (GN n1,
  n6, IA i6gen p02, both views).

### Fixes (switched; `R11V657_OFF` turns all three verifier fixes off)

- § pkgAliasBitsAdjLeftoverGc657v (`R11V657_ADJGC_OFF`; uhdm_main.cpp
  after the adjuster, state in LawState.h, record in TypeEmit.cpp): the
  law records the objects of every bound it writes unfolded and the
  bound's value. After the adjuster (elaborated view only), a recorded
  object the design no longer reaches leaves the serializer with its
  unreached content, and so does an unreached expression object that the
  elaborator or the adjuster minted (absent before the elaborator) within
  a kept bound's span, and a location-less unparented unreached constant
  they minted holding a kept bound's value. Nothing reached and nothing
  present before the elaborator is touched besides the law's own
  objects; the collection abstains whole if a kept object would still
  name a dropped one as parent, operand, argument or actual. Pairs (CLAUSES):
  VI sb_s01 / sb_s04 (import / none), sb_s03 / io_i5unit (header,
  unit), io_i3other / io_i1wild (other name: nothing folded),
  io_i1wild_o3unsized / o2sized, residues ig_i1wild_g1for3 and g2if /
  io_i1wild_o1plain.
- § pkgAliasBitsGenScopeAbstain657v (`R11V657_GENSCOPE_OFF`; TypeEmit.cpp
  at the law's guard): the law abstains (the base's fold stands) when a
  generate block between the declaration and its module imports the
  call's package, or when the declaration is a net with an initializer
  inside a generate block. Pairs: ia_i6gen_p03_var / ia_i1wild_p03_var;
  gn_n1 / gn_n2 (no initializer); gn_n3 (module scope) and gn_n5 (a
  variable) written.
- Law 3 under the import axis: § pkgStructAliasWriteUnparent657 does not
  act where the package is imported anywhere in the design (wildcard,
  explicit, header, unit, generate block, another module): base bytes,
  no new and no unreached object (A line; I3 cells). Law 2 under the
  axis: no new key, no new unreached object (I2 cells).

### The landing check's table on the final binary (verified2.bin)

Elaborated view (default view: no unreached object above the base in
any cell, as before):

| cell | all objects g/p/n | unreached g/p/n | new unreached | verdict |
|---|---|---|---|---|
| s01_import_only_qualified_bound | 129/136/138 | 0/9/9 | 0 | STRICT_EQUAL |
| s02_explicit_import_qualified_bound | 129/136/138 | 0/9/9 | 0 | STRICT_NOTEQUAL (fullname, as the base's type listing) |
| s03_header_import_qualified_bound | 129/136/138 | 0/9/9 | 0 | STRICT_EQUAL |
| m25_wildcard_import_and_qualified | 156/163/165 | 0/9/9 | 0 | STRICT_EQUAL |
| s04_no_import_qualified_bound | 128/132/135 | 0/7/7 | 0 | STRICT_EQUAL |
| s05_import_of_other_package | 140/146/149 | 0/9/9 | 0 | STRICT_EQUAL |
| s06_import_and_unqualified_only | 127/136/136 | 0/9/9 | 0 | STRICT_EQUAL (base's bytes) |

### Import cross (scratch generator gen/mk6.py; 256 cells + 6 GN + 7 SB)

Import values: none, wildcard, explicit of the alias, explicit of
another name, module header, compilation unit, inside the generate
block, a chain (pk2 imports pk, the module imports pk2), an unused
import (another module). Crossed with law 1's places (port, net,
variable, typedef, struct member, function argument and return,
parameter type, two packed dimensions, two `$bits` dimensions, an
unpacked dimension), operand forms (`-1`, `-32'd1`, `-'d1`) at a
variable, generate scopes (a generate-for of three, a generate-if, a
child in a loop and twice outside) per form, law 2 (`$bits(pk::base_t)`,
`$bits(pk::vec_t)`, a continuous assignment's `$bits(pk::alias_t)`) and
law 3 (a variable of the alias written by a continuous assignment, the
unqualified alias, with a kept bound beside it).

Default view:
| import | cells | strict-equal base -> patched | verdict up / right-to-wrong | all objects golden / base / patched | unreached base / patched | new unreached | keys above golden and base | reached beyond golden base / patched |
|---|---|---|---|---|---|---|---|---|
| i0none | 28 | 0 -> 18 | 24 / 0 | 3996 / 3862 / 4021 | 21 / 21 | 0 | 0 | 105 / 50 |
| i1wild | 29 | 0 -> 16 | 23 / 0 | 4707 / 4655 / 4814 | 21 / 21 | 0 | 0 | 243 / 190 |
| i2alias | 29 | 0 -> 0 | 18 / 0 | 4171 / 4119 / 4278 | 21 / 21 | 0 | 0 | 214 / 161 |
| i3other | 28 | 0 -> 18 | 24 / 0 | 4052 / 3998 / 4157 | 21 / 21 | 0 | 0 | 241 / 186 |
| i4header | 29 | 0 -> 16 | 23 / 0 | 4707 / 4655 / 4814 | 21 / 21 | 0 | 0 | 243 / 190 |
| i5unit | 29 | 0 -> 13 | 14 / 0 | 6117 / 5350 / 5509 | 21 / 21 | 0 | 0 | 150 / 97 |
| i6gen | 28 | 0 -> 0 | 0 / 0 | 5106 / 4332 / 4428 | 51 / 51 | 0 | 0 | 261 / 229 |
| i7chain | 28 | 0 -> 0 | 0 / 0 | 5524 / 5750 / 5909 | 413 / 413 | 0 | 0 | 743 / 690 |
| i8unused | 28 | 0 -> 16 | 23 / 0 | 5816 / 5738 / 5897 | 21 / 21 | 0 | 0 | 215 / 162 |
| all | 256 | 0 -> 97 | 149 / 0 | 44196 / 42459 / 43827 | 611 / 611 | 0 | 0 | 2415 / 1955 |

Elaborated view:
| import | cells | strict-equal base -> patched | verdict up / right-to-wrong | all objects golden / base / patched | unreached base / patched | new unreached | keys above golden and base | reached beyond golden base / patched |
|---|---|---|---|---|---|---|---|---|
| i0none | 28 | 0 -> 18 | 24 / 0 | 4388 / 4643 / 4802 | 456 / 456 | 0 | 0 | 498 / 443 |
| i1wild | 29 | 3 -> 22 | 20 / 0 | 5060 / 5483 / 5580 | 547 / 538 | 0 | 0 | 663 / 602 |
| i2alias | 29 | 0 -> 0 | 18 / 0 | 4506 / 4920 / 5017 | 538 / 529 | 0 | 0 | 625 / 564 |
| i3other | 28 | 0 -> 18 | 24 / 0 | 4444 / 4779 / 4938 | 518 / 518 | 0 | 0 | 634 / 579 |
| i4header | 29 | 3 -> 22 | 20 / 0 | 5060 / 5483 / 5580 | 547 / 538 | 0 | 0 | 663 / 602 |
| i5unit | 29 | 3 -> 13 | 11 / 0 | 6482 / 6205 / 6302 | 501 / 492 | 0 | 0 | 561 / 500 |
| i6gen | 28 | 0 -> 0 | 0 / 0 | 5751 / 5494 / 5590 | 633 / 633 | 0 | 0 | 824 / 792 |
| i7chain | 28 | 0 -> 0 | 0 / 0 | 5871 / 6566 / 6663 | 931 / 922 | 0 | 0 | 1157 / 1096 |
| i8unused | 28 | 0 -> 16 | 23 / 0 | 6292 / 6827 / 6986 | 736 / 736 | 0 | 0 | 832 / 779 |
| all | 256 | 9 -> 109 | 140 / 0 | 47854 / 50400 / 51458 | 5407 / 5362 | 0 | 0 | 6457 / 5957 |

New unreached objects: 0 in every cell, both modes. Keys above both
golden's and the base's count: 0. Reached objects beyond golden: down
in total and in no cell up. Right to wrong: 0 (verdict order CMP_FAIL <
STRICT_NOTEQUAL < STRICT_EQUAL). Equal-in-both-modes cells are
tests/probe/v11u657repro/cases/VI (49), residues
tools/probe/v11u657repro/cases/VI (11).

Elaborated cells with fewer unreached objects than the base: 15 (the
collection takes objects at a kept bound's span the base also left
behind; golden holds none).

### Round-1 grid rerun on the final binary

The round-1 grid (the implementer's cases, both probe trees of this
pass and the verifier's scratch cells; 248 distinct cells) in both
modes: right to wrong 0 (120 up, 128 same in each view); all objects
golden / base / patched 29915 / 29365 / 29873 default, 32070 / 34071 /
34579 elaborated; unreached base / patched 127 / 127 and 2960 / 2960
(new unreached 0); reached beyond golden 715 -> 520 and 3253 -> 3058,
up in no cell. One key above both golden and the base: VX x07 (round
1's A line, unchanged).

### Switch identity

Whole probe set (47,787 cases, probe arguments): `R11U657_OFF=1` writes
the pristine binary's bytes and `R11V657_OFF=1` the implementer's
binary's bytes in every case (0 differences). Both views on the pass's
cells (the implementer's, both probe trees of this pass, the verifier's
scratch cells of both rounds; 728 directories, 1,456 runs per check): 0
differences for each of the two checks. The verifier's fixes are
elaborated-view collection (§ pkgAliasBitsAdjLeftoverGc657v) and
guard-side abstentions (§ pkgAliasBitsGenScopeAbstain657v,
§ pkgAliasBitsCallFreeAbstain657v), each under its own switch and under
`R11V657_OFF`.

### Gate (verified2.bin, `--corpus "probe surelog uhdm2rtlil svtests"`)

Exit 0.

    probe      regressions=0 conversions=4 changes=8 only-fresh=178 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

The same movers as round 1 (W w05 w10, VB x19 x30 conversions; VB x01
x08 x11 x15 x24 x25 x28 x29 file 2 -> 1; bits_pkg_typedef_alias default
and testflags); only-fresh 178 = round 1's 129 + the 49 VI cases.

### Content scan against the control sweep fa95bedea

52,513 pairs differ in bytes; 52,116 STRICT_EQUAL; content moved 393:
round 1's 344 pairs line for line (same verdicts, accounted for in the
round-1 section) plus 49 ONLY_SWEEP (the VI cases). Against the round-1
gate's databases, 172 rows differ in bytes, all sv-tests UVM/testbench
rows; a spread sample of 6 reads STRICT_EQUAL (--canon-fullname 2): run
noise, no row of probe, surelog or uhdm2rtlil differs between the two
rounds' binaries.

### Residues of round 2

- An import inside a generate block, and a net with an initializer in a
  generate block: the law abstains; the base's other differences remain
  (golden's elaborated fold through the block's import needs the
  generate scope to carry the import's copies, which neither base nor
  law writes).
- Explicit import of the alias (`import pk::alias_t;`) and the chain of
  two packages: STRICT_NOTEQUAL fullname / CMP_FAIL on the base's
  listing of the imported type, unmoved by the pass; no new object.
- Law 3 under any import of the package: does not act (base's bytes).
- VX x07 (round 1's A line): one `struct_typespec ^-` key above golden
  and the base, reached-beyond equal to the base's (unchanged from round
  1).

## Third round (the second round's cleanup crashed)

The landing pre-run found verified2.bin dead of SIGSEGV (exit 139) in the
elaborated view on a NET with an initializer that is an operation, its
range the kept bound, with or without an import
(`wire [$bits(pk::alias_t)-1:0] m = ~d;`; lc657 crashv d2 c3 d5 d6 c8 c9,
cases2 h08). This round's initializer grid reproduces 35 such crashes on
verified2.bin (N1/N2 nets and `wire logic` initialized by `'d3`, `~d`,
`7'(d)`, and the CV cells).

### Cause

Backtrace (gdb, d2): `#1 UHDM::Serializer::SaveAdapter::operator()<UHDM::range>`
from `Serializer::BuildMessage` from `Serializer::Save`: the save read a
range whose left bound had been erased. The elaborator leaves the
emitter's net-declaration assignment behind unreached (`cont_assign` ->
`logic_net m` -> `ref_typespec` -> `logic_typespec` -> `range`), and that
copy's range holds the kept operation `$bits(pk::alias_t)-1` as its left
bound. The operation was an unreached object of a kept bound, so the
cleanup erased it; the range (unreached, not the law's) stayed and held a
dangling `Left_expr`. The second round's check read only the parents,
operands, arguments and actuals of what stayed, never a range's bounds
(nor any other field). UhdmListener walks every field of an object and
its parent (UhdmListener::listenBaseClass_ visits VpiParent).

### Fixes (each switched; `R11V657_OFF` turns all verifier fixes off)

- § pkgAliasBitsGcRefProof657v (`R11V657_GCREF_OFF`; src/TypeEmit.cpp
  aliasBitsLeftoverGc657v): the cleanup now runs last before the save
  (beside the other passes' sweeps; nothing after it holds an object of
  the serializer but the save) and erases an object only when nothing
  that stays refers to it: its candidates take, besides the roots' content
  by parent, what the roots reach unreached through any listener field
  (here the whole unreached copy chain up to the left-behind
  `cont_assign`); then what any unreached object that stays reaches
  through any field stays, and so does the parent of anything that stays,
  repeated to a fixpoint. Reached objects reach only reached ones. With
  the switch set, the second round's check (and its crash) comes back:
  tools/probe/v11u657repro/cases/VN cv_d2, cv_c3, cv_c8, h08 under
  `R11V657_NETINIT_OFF=1` exit 0, and 139 with `R11V657_GCREF_OFF=1` too.
- § pkgAliasBitsNetInitAbstain657v (`R11V657_NETINIT_OFF`; TypeEmit.cpp at
  the law's guard): the initializer grid showed a second, independent
  wrong: for some initializers the base writes the net's typespec again
  for the net-declaration assignment's left side (golden's left side is
  the net itself): `= $bits(P::T)` in both views, `= '1` and an assignment
  pattern elaborated, 3 typespecs against golden's 2, and the kept call
  doubled that copy's content (4 keys above golden and the base: N1 net,
  `wire logic` n04 n12 n15; N2 child net n12). Which initializer makes
  the base write that copy is the base emitter's rule, not read here; so
  the law abstains for every net declared with an initializer, at any
  scope (the generate-block clause of § pkgAliasBitsGenScopeAbstain657v
  widened). Variables with any initializer are written. This gives back
  round 2's conversions of `wire [..] y = d;` (VI ia_*_p02_net, gn_n3)
  and round 1's VL l25: those cases moved from tests/probe to
  tools/probe (residues, the base's bytes).

### The landing pre-run's table on the final binary (verified3.bin)

Elaborated view; exit status of verified3.bin, and with the cleanup off:

| cell | exit | exit, cleanup off | all objects g/p/n | unreached g/p/n | new unreached | verdict base -> patched |
|---|---|---|---|---|---|---|
| c10_gen_net_and_gen_var | 0 | 0 | 150/161/163 | 0/9/9 | 0 | CMP_FAIL -> CMP_FAIL |
| c1_gen_var_init | 0 | 0 | 121/128/130 | 0/9/9 | 0 | CMP_FAIL -> STRICT_EQUAL |
| c2_gen_net_init | 0 | 0 | 110/122/122 | 0/8/8 | 0 | CMP_FAIL -> CMP_FAIL |
| c3_mod_net_init | 0 | 0 | 107/122/122 | 0/17/17 | 0 | CMP_FAIL -> CMP_FAIL |
| c4_mod_var_init | 0 | 0 | 105/111/113 | 0/8/8 | 0 | CMP_FAIL -> CMP_FAIL |
| c5_gen_var_init_sized | 0 | 0 | 120/127/129 | 0/9/9 | 0 | CMP_FAIL -> STRICT_EQUAL |
| c6_gen_var_noinit | 0 | 0 | 118/125/127 | 0/9/9 | 0 | CMP_FAIL -> STRICT_EQUAL |
| c7_gen_var_init_noimport | 0 | 0 | 120/124/127 | 0/7/7 | 0 | CMP_FAIL -> STRICT_EQUAL |
| c8_gen_net_and_mod_net | 0 | 0 | 144/163/163 | 0/17/17 | 0 | CMP_FAIL -> CMP_FAIL |
| c9_gen_var_init_and_mod_net | 0 | 0 | 155/169/171 | 0/18/18 | 0 | CMP_FAIL -> CMP_FAIL |
| d1_mod_net_init_plain | 0 | 0 | 106/114/114 | 0/10/10 | 0 | CMP_FAIL -> CMP_FAIL |
| d2_mod_net_init_noimport | 0 | 0 | 106/118/118 | 0/15/15 | 0 | CMP_FAIL -> CMP_FAIL |
| d3_mod_net_init_literal | 0 | 0 | 116/119/119 | 0/8/8 | 0 | CMP_FAIL -> CMP_FAIL |
| d4_mod_net_noinit_assign | 0 | 0 | 112/122/124 | 0/12/12 | 0 | CMP_FAIL -> STRICT_EQUAL |
| d5_mod_net_init_explicit_import | 0 | 0 | 107/122/122 | 0/17/17 | 0 | CMP_FAIL -> CMP_FAIL |
| d6_mod_net_init_header_import | 0 | 0 | 107/122/122 | 0/17/17 | 0 | CMP_FAIL -> CMP_FAIL |
| h08_import_net_initializer_in_generate | 0 | 0 | 199/221/223 | 0/22/22 | 0 | CMP_FAIL -> CMP_FAIL |

The laws do not act on any of these nets now (abstention), so nothing
is collected there; under `R11V657_NETINIT_OFF=1` the cleanup runs on
them and exits 0 (above).

### Exit statuses

Every cell of every grid of the three rounds, the pass's probe cases of
both trees, and the 61 lc657 cells (1,277 directories), both views:
2,554 runs of verified3.bin, every one exit 0 (no signal, no error).
The same runs of verified2.bin on this round's 639 cells: 35 exit 139,
all elaborated. (44 cells of the first draft of the initializer grid
exited 3 on every binary, the pristine one included: slang rejected a
port default reading a parameter declared after it; regenerated with
the package parameter, all 141 port-default and localparam cells exit 0.)

### Initializer cross (scratch generator gen/mk7.py; 622 cells)

Declaration (net, `wire logic`, variable, `var`, localparam, struct
member, port with a default) with the kept bound, initialized by
nothing, a name, `5`, `7'd3`, `'1`, `'d3`, `~X`, `X + 7'd1`, a
concatenation, a replication, a conditional, a function call,
`$bits(pk::alias_t)`, a select, a cast, an assignment pattern; at module
scope under no import, a wildcard, an explicit import of the alias and a
header import (N1, 444 cells); and in a generate-if, a generate-for of
three and a child instantiated twice, under none and a wildcard, for a
net, a variable, a struct member and a port default with nine
initializers (N2, 178 cells).

| view | grid | place | cells | strict-equal base -> patched | up / right to wrong | all objects g / base / patched | unreached base / patched | new unreached | keys above golden and base | reached beyond golden base / patched |
|---|---|---|---|---|---|---|---|---|---|---|
| default | N1 | net | 64 | 0 -> 3 | 4 / 0 | 11404 / 11208 / 11220 | 0 / 0 | 0 | 0 | 352 / 348 |
| default | N1 | wlog | 64 | 0 -> 3 | 4 / 0 | 11404 / 11208 / 11220 | 0 / 0 | 0 | 0 | 352 / 348 |
| default | N1 | var | 64 | 0 -> 24 | 36 / 0 | 10944 / 10792 / 10984 | 0 / 0 | 0 | 0 | 208 / 144 |
| default | N1 | varkw | 64 | 0 -> 24 | 36 / 0 | 10944 / 10792 / 10984 | 0 / 0 | 0 | 0 | 208 / 144 |
| default | N1 | lp | 64 | 0 -> 0 | 0 / 0 | 11420 / 11656 / 11656 | 44 / 44 | 0 | 0 | 460 / 460 |
| default | N1 | smem | 64 | 0 -> 9 | 9 / 0 | 11400 / 10960 / 10960 | 0 / 0 | 0 | 0 | 308 / 308 |
| default | N1 | pdef | 60 | 0 -> 0 | 0 / 0 | 11898 / 11444 / 11804 | 184 / 184 | 0 | 0 | 667 / 547 |
| default | N2 | gif | 54 | 0 -> 18 | 18 / 0 | 9912 / 9698 / 9758 | 18 / 18 | 0 | 0 | 211 / 191 |
| default | N2 | gfor | 54 | 0 -> 18 | 18 / 0 | 14300 / 13550 / 13730 | 54 / 54 | 0 | 0 | 485 / 425 |
| default | N2 | child | 70 | 0 -> 18 | 20 / 0 | 20657 / 19941 / 20253 | 130 / 130 | 0 | 0 | 735 / 631 |
| elaborated | N1 | net | 64 | 0 -> 3 | 4 / 0 | 11870 / 12324 / 12333 | 612 / 612 | 0 | 0 | 884 / 880 |
| elaborated | N1 | wlog | 64 | 0 -> 3 | 4 / 0 | 11870 / 12324 / 12333 | 612 / 612 | 0 | 0 | 884 / 880 |
| elaborated | N1 | var | 64 | 0 -> 27 | 36 / 0 | 11472 / 11752 / 11896 | 480 / 480 | 0 | 0 | 592 / 528 |
| elaborated | N1 | varkw | 64 | 0 -> 27 | 36 / 0 | 11472 / 11752 / 11896 | 480 / 480 | 0 | 0 | 592 / 528 |
| elaborated | N1 | lp | 64 | 0 -> 0 | 0 / 0 | 11898 / 12700 / 12556 | 668 / 524 | 0 | 0 | 1038 / 924 |
| elaborated | N1 | smem | 64 | 6 -> 9 | 3 / 0 | 11990 / 12172 / 12172 | 640 / 640 | 0 | 0 | 816 / 816 |
| elaborated | N1 | pdef | 60 | 0 -> 0 | 0 / 0 | 12186 / 12584 / 12854 | 814 / 814 | 0 | 0 | 1288 / 1168 |
| elaborated | N2 | gif | 54 | 0 -> 18 | 18 / 0 | 10753 / 10870 / 10920 | 423 / 423 | 0 | 0 | 559 / 539 |
| elaborated | N2 | gfor | 54 | 0 -> 18 | 18 / 0 | 16109 / 15824 / 15974 | 675 / 675 | 0 | 0 | 1028 / 968 |
| elaborated | N2 | child | 70 | 2 -> 20 | 18 / 0 | 22388 / 23059 / 23319 | 1473 / 1473 | 0 | 0 | 1934 / 1830 |

All grids together (1,277 cells): default strict-equal 43 -> 432,
elaborated 65 -> 459; right to wrong 0; new unreached 0; one key above
golden and the base in both views (VX x07, round 1's A line); reached
beyond golden 8310 -> 7005 and 22307 -> 20839, up in no cell.

### Databases the cleanup fired in

388 cells (both rounds' grids and lc657, elaborated) where the cleanup
erased objects: `uhdm-dump`, `uhdm-cmp` (golden against ours) and
`uhdm-strictcmp` (golden against ours; ours against itself with
`--canon-fullname 2`) all ran to an exit status without a signal (dump 0
in all 388; uhdm-cmp 0 or 255, the not-equal status it gives the
pristine binary's databases too; strict 0, 1 or 2; self 0).

### Switch identity, gate, content scan

Whole probe set (47,983 cases, probe arguments): `R11U657_OFF=1` writes
the pristine binary's bytes and `R11V657_OFF=1` the implementer's in
every case (0 differences). Both views on the pass's cells (all grids of
the three rounds, both probe trees of the pass, lc657; 1,376
directories, 2,752 runs per check): 0 differences.

Gate on verified3.bin, `--corpus "probe surelog uhdm2rtlil svtests"`,
exit 0 (`law_index.py` then `--check` last before it):

    probe      regressions=0 conversions=4 changes=8 only-fresh=244 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

The same movers as rounds 1 and 2; only-fresh 244 = 129 + 41 VI + 74 VN.
Rows whose slang-uhdm run died: none in the control sweep, the round-2
gate or this gate. The non-verdict statuses are the same 8 rows in all
three: one probe SLANG_FAIL (a slang diagnostic), three NO_DATABASE (the
test suppresses UHDM), one NO_UHDM, a Surelog timeout, one sv-tests
SLANG_ONLY and one sv-tests TIMEOUT. The sv-tests status counts are
identical to the control's.

Content scan of the gate against the control sweep of fa95bedea
(scripts/content_scan.sh; exit 1 = content moved): 52,579 pairs with
different bytes, 52,116 STRICT_EQUAL, 4 RAW_STRICT_EQUAL, 201 NOT_EQUAL,
14 STRICT_NOTEQUAL, 244 ONLY_SWEEP (this pass's new cases); content
moved 459 = 244 new cases + 215 rows. The 215 rows are the same rows,
by name, as round 1's and round 2's scans (201 probe stage-one rows of
the gate's own probe verdicts, 14 strict-comparator field rows: endcol,
col, fullname); no row moved that the earlier rounds did not move.

### Residues of round 3

- Every net declared with an initializer: the law abstains, the base's
  bytes stand (round 2's and round 1's conversions of such nets given
  back: 8 probe cases moved to tools/probe).
- Localparams and port defaults with the kept bound: no conversion
  (other base differences), no new object.

## Landing check (master, land-change 1a)

Three checks, one per verification round; the first two sent the
pass back (the second and third round above).

1. On the first verified binary: 28 held-out cells (`m01` to `m28`).
   `m25` (a wildcard import beside the qualified call) left three new
   unreached objects in the elaborated view; six variants (`s01` to
   `s06`) showed the cause is any import of the alias's package.
2. On the second: those and ten cells crossing the import with
   generate scopes, literal forms and instances (`h01` to `h10`). No
   new unreached object; `h08` died of a segmentation fault in the
   elaborated view; sixteen variants (`c1` to `c10`, `d1` to `d6`)
   showed the cause is a module-level net with an operation as its
   initializer, with or without an import.
3. On the third, rebased on the head after passes 650, 655, 656, 658
   and 659 (conflicts in src/law/LawState.h and uhdm_main.cpp, both
   sides kept; the cleanup runs last before the save): all of those
   and fourteen new cells on declarations with a kept bound and an
   initializer (`n01` to `n14`: a typedef'd net, a net array, `tri`
   and `wand`, an interface's net, a child instantiated twice and in a
   loop, a loop of three with unsized operands, a port, a localparam,
   a function's and an always block's local, a struct member, two nets
   in one declaration, the call itself as the initializer, a variable
   beside a net). 74 cells under `landing/`, the landing binary
   against the binary of the head, both modes:

| | default | elaborated |
|---|---|---|
| cells with a golden | 74 | 74 |
| exit status 0 | 74 | 74 |
| STRICT_EQUAL on the base | 1 | 2 |
| STRICT_EQUAL on the landing binary | 34 | 34 |
| from CMP_FAIL to STRICT_NOTEQUAL | 3 | 3 |
| nearer golden by dump lines, verdict unchanged | 32 | 31 |
| the base's bytes (nets with an initializer, calls outside a bound) | 5 | 5 |
| further by dump lines, nearer by objects (c10) | 0 | 1 |

Objects, all of them, split into reached and unreached (176 cell runs
with the clause pairs): no new unreached object, no key above golden's
and the base's count, the reached objects beyond golden rise in no
cell. `c10` (a generate block's net with an initializer beside a
variable, elaborated): the three objects the law writes are golden's
(the kept operation under the variable's range and its two operands);
the dump prints nine more lines because the net beside it keeps the
base's folded bound.

The first clause pair of every law of both tables rerun in both modes
(14 cells): every pair reads as its line says (nine cells to
STRICT_EQUAL, two equal at the base's bytes, the abstention sides
ia_i6gen, n12sys and p01 at CMP_FAIL as the base).

### The landing gate

Full gate on the landing binary (the head after pass 659 with this
patch), exit 0, `regressions=0` on all five stages:

    probe      regressions=0 conversions=4 changes=8 only-fresh=244 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream regressions=0
    sv-tests   regressions=0 conversions=0 changes=0

Movers, all predicted: uhdm2rtlil bits_pkg_typedef_alias in both modes
to CMP_EQUAL (downstream from EQUIVALENT to IDENTICAL); probe
r11u525repro W/w05_alias and W/w10_alias_port, v11u568repro VB/x19 and
VB/x30 to EQUAL; eight v11u568repro VB cases one `file` difference
nearer. Content scan against the control sweep of the head: the 244
new cases, the two converted rows and those twelve probe cases; no
other row moved, no open suite row moved.
