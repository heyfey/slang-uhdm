# Pass 759, verifier (v11u759repro)

Base: 558c4dd6f (the pushed head, holding pass 756 and pass 758 as
verified). The implementer's patch was moved onto it by the master; its
build is `rebased.bin`, the head's `base.bin`, the verified build
`verified.bin`. Every cell ran in four modes: without the builtin package
(parse `nd`, elaborated `ne`) and with it (`bd`, `be`), against Surelog
v1.96's golden; objects judged by identity (kind, name, line, parent kind
and name: golden / base / ours), by the keys above golden's and the base's
count (`idnew`), and for the parent law by the strict comparator's
`--parent 1` and `--parent 3` counts. Exit status 0 of our binary on every
cell, no Surelog failure on any cell.

## Verdict per law

| Law | Verdict |
|---|---|
| § clsParamTdCopy759 | ACCEPT-WITH-FIX (§ clsParamTdNamedListing759v: no unnamed typespec where the nobuiltin parse lists no class enum) |
| § clsScalarTdDeclCopy759 | ACCEPT |
| § scopedTdUnsupArrayElemInst759 | ACCEPT |
| § pkgVarTsParent759 | ACCEPT-WITH-FIX (§ pkgVarTsLastDecl759v: only the last declarator of a declaration; § pkgVarTsNoGoldenTs759v: no shortreal or chandle) |

The pass converts no suite row; it lands as a link of the UVM chain.

## The fixes

1. § pkgVarTsLastDecl759v (`R11V759_LASTDECL_OFF`, src/ParamEmit.cpp).
   Golden compiles ONE typespec for a declaration of several declarators
   and parents it at the LAST declarator's variable: `bit a, b;` (sa01) has
   one `bit_typespec` parented at `b`; `bit a, b[2]` (sb06) at b's element
   variable; `bit b[2], a` (sb11) at `a`. Ours writes one typespec per
   declarator, and the law parented each at its own variable: an object
   `bit_typespec ^bit_var 'a'` golden has nowhere (idnew 1 to 3) on every
   multi-declarator cell (sa01 sa03 sa04 sa05 sa06 sa08 sa22 sa23 sa28
   sa29 sa32 sb05 sb06 sb09 sb12, every kind: bit, logic, int, string,
   real, time, class handle, hoisted constructor locals, importing module
   copy). Fixed: the law parents only the last declarator's typespec; an
   earlier declarator keeps the base's parentless one. All flags gone, the
   `--parent` counts fall on every such cell (sa01 8 to 5), none rises.
   This is the boundary the implementer's first gate met on pass 432's
   enum cells (EB eb07: `enum {A,B} X, Y;`): golden's one enum typespec is
   parented at `Y`, the law parented X's at X, the full name moved.
2. § pkgVarTsNoGoldenTs759v (`R11V759_NOGOLDENTS_OFF`). Golden writes no
   typespec at all for a shortreal or chandle package variable (sc01,
   sc03, the implementer's s28); the base's surplus typespec got a parent
   golden has nowhere (idnew 2 on s28). Taken out of the law's kinds.
3. § clsParamTdNamedListing759v (`R11V759_UNNAMEDLST_OFF`,
   src/UhdmExporter.cpp). In the nobuiltin parse the base lists no class
   enum typedef; `makeTypespec` then mints a fresh unnamed, parentless
   enum_typespec with its constants and the law bound the parameter to it
   (idnew 4 on the implementer's g15, g35, p05 and on gv27). Golden binds
   the named listing. The law abstains on an unnamed object (the base's
   content; ids shift by the collected object); the builtin modes, where
   the listing is named, keep the law (g15 g35 p05 gv27 STRICT_EQUAL there).

Switch-off identity of the verified binary (370 cells: the 165 above, the
118 held-out cells of this verifier, pass 758's 30 K cells, 57 more):
`R11U759_OFF=1` gives base.bin's bytes in all four modes (1480 of 1480);
`R11V759_OFF=1` gives rebased.bin's bytes on every cell rebased.bin ran
(1384 of 1384); each fix switch alone (parse view, the 276 cells still at
their run path) gives rebased.bin's bytes on the cells it touches
(LASTDECL 4, NOGOLDENTS 3, UNNAMEDLST 10) and the verified bytes on the
rest. Fix 3 gives the base's content with shifted ids on g19 g30 g33 gv03
gv13 gv14 (an object `makeTypespec` mints and the collection drops; the
implementer's binary wrote the base's bytes there).

Rejected and taken out before the gate: an extension of the parent law to
anonymous enums. Golden does parent an anonymous enum's typespec at the
last declarator (sb01 one declarator: at X; s29 and sb02: at Y), so the
implementer's enum abstention hides the half-right law, but an importing
module's copy (eb07, eb10, ve05, ve08: file-level `import A::*`) binds the
package's typespec where ours writes one of its own, and parenting ours
there moved eb07, eb10 and ve05 from EQUAL to STRICT_NOTEQUAL fullname on
the build that had it (ve08 converted). The abstention stays; the rule for
the next pass: parent the last declarator's enum typespec in the package
listing only.

## Item 1: the merge

- The 88 cases of tests/probe/r11u759repro read STRICT_EQUAL on rebased.bin
  in all four modes (352 of 352).
- `R11U759_OFF=1`: rebased.bin = base.bin's bytes on all 165 cells (the
  implementer's 160 and EB eb07 eb10, VE ve05 ve08, VR vr03) in all four
  modes, 660 of 660.
- Each switch alone (660 cells each): a cell where only that law fires
  gives base.bin's bytes, a cell where it does not fire gives rebased.bin's
  bytes, a cell with two laws neither (CLSPARAMTD 164 base / 480 rebased /
  16 mixed; CLSTDDECL 72 / 580 / 8; SCOPEDARRINST 48 / 612 / 0;
  HOISTTSPARENT 116 / 536 / 8).
- The meeting with pass 758's verifier laws (§ ctorLocalAbstain758v):
  pass 758's K cells (30, tests and tools) give base.bin's bytes in all
  four modes. New cells M m01 to m08 (out-of-body constructor locals: a
  keyword queue with foreach, a class-typedef array with foreach beside an
  int, string, logic vector, class handle or bit local, a class-keyed
  array, constructor arguments; m03 the in-body constructor): every cell
  the base's bytes or nearer golden, never a key above both (m02: 21 to 19
  objects beyond golden, 7 to 5 of golden's missing; m03 the base's bytes).

## Item 2: c01, the ninth `logic_typespec byte_t`

No law of the pass writes a copy above golden's count. Per declaration
(golden / base / verified, the parentless copies at the listing's span
5:13): golden binds a copy for FILL (law 1), for the in-body constructor
local `d`, for `mix`'s return and for `mix`'s local `t` (3 parentless + 1 at
FILL), a copy at the formal's span for `mix`'s `a` (26:25) and for the
prototype's `v` (32:26), and one at the property `data` (`^logic_var
data`). Base: listing, 1 parentless 5:13, 26:25, 32:26 and TWO copies at
39:23 for the out-of-body task's formal `v`. Verified: golden's FILL copy
and golden's 3 parentless 5:13 copies (keys equal to golden's), plus the
base's two 39:23 copies. Golden writes nothing at 39:23 (cell A a06:
golden binds the out-of-body task formal to the listing; base and verified
identical there) and the base lacks the property copy (A a01, h07). So the
range/constant/ref_typespec keys under `logic_typespec byte_t` are 9 = 8 -
1 (property) + 2 (base's task formal): the base's surplus at the
out-of-body task formal, a residue of the base, uncovered by the pass's
correct copies. Cells: tools/probe/v11u759repro/cases/A (a01 property, a05
a06 a07 out-of-body formals: the base's bytes; a04 a09 in-body: nearer,
golden's keys).

## Item 3 and 8: § pkgVarTsParent759 by its `--parent` reading

Strict comparator, `--parent 1` / `--parent 3` against golden, base -> verified
(parse view; the elaborated view reads the same or better):

| Kind | Cell | base | verified |
|---|---|---|---|
| bit, logic, int, ... (one declarator) | sa02 sa11-sa15 sc02 | 5 / 5 | 2 / 2 |
| integer, shortint, longint, time, signed | r11u759 s31, s22 | 10 / 10 | 0 / 0 |
| several declarators | sa01 sa03-sa05 sa22 sa23 sa29 | 8 / 8 | 5 / 5 |
| three declarators | sb05 | 11 / 11 | 8 / 8 |
| class handle, one / two / three | sa07 sa06 sb12 | 4, 6, 8 | 2, 4, 6 |
| specialization handle | sa26 | 4 | 2 |
| queue of handles | sa17 | 4 | 4 (kept) |
| hoisted constructor local | s01 s05 s10 s12 sa09 | 2-4 | 0 |
| importing module | s20 sa20 sa31 sa19 (two importers) | 7, 5, 11, 12 | 2, 2, 2, 4 |
| package typedef (abstained) | s08 s23 | 2 | 2 |
| unpacked array (kept) | s09 | 2 | 2 |
| anonymous enum (abstained) | sb01 sb02 sb03 s29 | 5, 8, 11, 6 | 5, 8, 11, 4 |
| unit variable | s25 sa30 | 0 | 0 |

No record gains a parent golden lacks (`--parent 3` never rises on any of
the 370 cells in either view); no cell `uhdm-cmp` reads equal on the base
gains a `--parent 1` difference (item 9: 0 of 370 cells, both views).
c02 (stage 1 fails there, so by object identity): 55 to 18 objects beyond
golden, 58 to 21 of golden's missing, typespec keys differing 98 to 24,
nothing above golden's and the base's count, in both views.

The enum abstention and what broke (eb07, eb10, ve05): full names. Golden's
single enum typespec of `enum {A,B} X, Y` is parented at Y; the first
build of the implementer parented X's own copy at X, whose full name then
followed X. The right boundary is the declarator (fix 1), not the kind, but
the enum extension also needs the importing module's copy left alone (see
above): kept abstained, measured.

## Item 4: uvm_monitor_env (pass 760's objects)

`class_typespec 'uvm_resource' 53:3`: golden 8 parented at
`class_var __tmp_rsrc__` and 84 parentless; base 0 and 92; verified 8 and
84. What remains for pass 760 there: 24 of ours parented at a
`ref_typespec` (golden none) and the `param_assign` / `type_parameter`
children (golden 42 each, ours 2).

## Item 5: § clsParamTdCopy759, held-out grid G gv01-gv28

STRICT_EQUAL in all four modes and moved from CMP_FAIL: a bit vector, int,
signed, one-bit bit and logic, byte typedef (gv01 gv02 gv04-gv06 gv22), a
logic vector with a sized, unsized and fill literal (gv19-gv21), a
function call value (gv08), two parameters of one typedef (gv09), a
parameter of the class's parameter port list typed by a package typedef,
default and overridden (gv10 gv11), not instantiated (gv15), the typedef
after another parameter (gv17), read in a method (gv18), a package
typedef as localparam and parameter (gv23 gv24). Boundaries kept: a
base-class typedef in a derived class (gv25) and a struct (gv26) are the
base's. Nearer, not equal: a parameterized class with two specializations
(gv12: CMP_FAIL to STRICT_NOTEQUAL fullname), a cast value (gv07, 11 to 5
of golden's missing), a typedef with an unpacked dimension (gv16), three
instances in a generate loop (gv28, 9 to 4). Not reached (the base's):
string typedef (gv03), the class in `$unit` (gv13) or a module (gv14) --
the implementer's g19 g30 g33. The enum typedef (gv27) is fix 3.

## Item 6: § clsScalarTdDeclCopy759, held-out grid H hv01-hv25

STRICT_EQUAL in all four modes and moved: a static function's local, two
locals in one declaration (two copies, as golden), a local in a nested
begin, a for-loop variable, a formal with a default, a void function's
formal, a signed vector, a one-bit return, task output and input formals,
a virtual function's return, an initialized local, the class in a module
and in `$unit`, a task local in a fork, a prototype with an out-of-body
body, a `ref` formal, a logic vector local, the class not instantiated, a
constructor formal with a default, two functions (hv01-hv08, hv10-hv13,
hv15-hv19, hv21, hv23-hv25). Nearer: a parameterized class (hv20 to
fullname), a nested class (hv14), a property beside a method of the
typedef (hv22). The base's: a one-bit logic formal (hv09). The in-body
task formal (h26) and the c01 out-of-body task formal stay the base's.

## Item 7: § scopedTdUnsupArrayElemInst759, held-out grid Y and Z

With a class-specialization typedef `rt::rsrc_q_t` (the UVM shape) and a
body of more than one declaration (Z): STRICT_EQUAL in all four modes,
from CMP_FAIL: index int, class, wildcard, string, a 2-D and a 1-D fixed
array, a dynamic array, two declarators, a static method, an out-of-body
task's queue, the class not instantiated, a package function's queue, two
instances (z01-z04 z06 z07 z09-z12 z21-z23). The instance pointer fixed
and the next difference elsewhere: three instances in a generate loop
(z18), an importing module (z24). The base's: an in-body method (z14) and
a class in `$unit` (z20), equal both; a module function (z13). Residues:
a bounded queue `[$:3]` fails first at its `$` bound (z05); a typedef of a
class of ANOTHER package (`p::rt::rsrc_q_t` in p2's method, z15): golden
stamps p2 there and the law does not reach it (narrower than golden). A
body of the one declaration alone (Y y01-y12) stops first at the
function's variable listing (the implementer's x_oob_one_aa).

## Item 10: the gate

Prediction (written before the gate): probe: this pass's 88 cases and my
94 fresh, regressions=0, the one change v11u474repro VR vr03 (fullname 3
to 2, still not equal); surelog, uhdm2rtlil, svtests: regressions=0,
conversions=0. Scan: the 156 UVM rows and BuildUVMPkg both modes toward
golden, no equal row moves.

Gate on verified.bin (md5 a88cb5d5...), `--corpus "probe surelog
uhdm2rtlil svtests"`:

- probe: `regressions=0 conversions=0 changes=1 only-fresh=182
  only-committed=0`; the change is v11u474repro VR vr03, STRICT_NOTEQUAL
  fullname 3 to 2 (predicted); the fresh rows are the 88 cases of
  r11u759repro and the 94 of v11u759repro (predicted).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0`.
- Exit status 1, from the law index check alone: the README was edited
  after `law_index.py` ran (a paragraph naming the switches), the first
  line of the log reads `law index STALE`; every stage reads
  `regressions=0`. The index was regenerated after the last README edit and
  `--check` passes (tests/LAWS.md is the master's).
- SimpleUVM (both modes), Scoreboard (default), SeqDriver and MiniAmiq
  (both) stay equal.

The UVM chain on verified.bin (first uhdm-cmp divergence, from the gate's
databases against the cached goldens; base from the control sweep):

| First divergence | base (control) | verified |
|---|---|---|
| `ref_typespec (uvm_component::CONFIG_DEFAULT)` | 120 | 0 |
| `constant` 3426:48 | 0 | 118 |
| `class_typespec (uvm_resource)` 53:3 (pass 760's) | 35 | 35 |
| a design net (16.2 assert-uvm, assume-uvm) | 0 | 2 |
| `package uvm_pkg` | 1 | 1 |
| BuildUVMPkg, default and testflags | `ref_typespec (CONFIG_DEFAULT)` | `constant` 47752:48 |

Content scan of the gate against control/558c4dd6f (strict comparator of
the v1.96 build, identical to the campaign's strictcmp.bin): 59341 pairs
with other bytes, 58998 STRICT_EQUAL (content unchanged), 182 ONLY_SWEEP
(the fresh cases), and 161 moved rows:

- 156 UVM rows of sv-tests and BuildUVMPkg in both modes, NOT_EQUAL
  against the control: exactly the 156 rows of the table above and no
  other; each moved its first divergence down the chain or kept it (35 at
  `class_typespec (uvm_resource)`, 1 at `package uvm_pkg`). By object
  identity against golden (base -> verified): 18.5.13 constraint-guards_1
  2783 -> 2747 objects beyond golden, 7488 -> 7441 of golden's missing;
  testbenches/uvm_sequence 2629 -> 2555, 5002 -> 4917; BuildUVMPkg default
  2348 -> 2254, 2272 -> 2167; no key above golden's and the base's count on
  any of the three.
- probe v11u474repro VR vr03: STRICT_NOTEQUAL (the gate's change, fullname
  3 to 2).
- RAW_STRICT_EQUAL: probe r11u123canon t07_nested_struct_dag16 and
  sv-tests generated/tnoc (the two known rows of every scan).

No equal row moved. No uhdm2rtlil row moved (the downstream verdicts cannot
move).

## Residues

- c01's base surplus at an out-of-body task formal (A a06): two copies of
  the typedef's typespec at the formal's span where golden binds the
  listing; the base lacks golden's property copy (A a01).
- Anonymous enum package variables (sb01 sb02 s29 s30): golden parents the
  last declarator's enum typespec in the package; the importing module's
  copy binds the package's typespec (eb07).
- Hoisted constructor locals of several declarators (sa08 sb09 sa28) fail
  elsewhere first.
- shortreal and chandle package variables: golden writes no typespec (sc01
  sc03), ours writes one (the base's).
- Law 3: z15 (another package's class typedef), z05 (bounded queue).
- Law 1: class in `$unit` or a module, string typedef (gv03 gv13 gv14).

## Surelog bugs

None new.

## Landing check (master, land-change 1a)

The verified patch was written on the head before passes 757 and
754 and is landed on the head after them: a three-way apply without
a conflict; the change of each of the five sources equals the
verifier's tree line for line. On the landing binary, against the
control binary of the head, both modes, every run of our binary
exits 0 and no Surelog log of a cell holds an error:

- The 182 equal cases of this pass (implementer's 88, verifier's
  94): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master (`landing/z01`: a package class
  with three typedefs, localparams and a parameter typed by them,
  properties, in-body and out-of-body methods; `landing/z02`:
  package variables of every keyword type and class handles): both
  stay not equal and move nearer golden in both modes (order-free
  distance 419 to 109 and 141 to 67 dump lines in the parse view,
  455 to 143 and 143 to 69 elaborated). On `z01` four keys of the
  copies of the typedef `byte_t` stand above golden's count (golden
  8, control 6, landing 9): the three copies the pass adds are
  golden's (item 2); the surplus is the control's two copies at an
  out-of-body task's formal, where golden binds the listing, a
  named residue of the base (cell A a06). No cell holds fewer of
  golden's objects than the control.
- A held-out cell of pass 747 (a class reading imported variables
  typed by class typedefs) moves nearer in both modes (562 to 552,
  639 to 629). 36 further held-out cells of passes 745 to 758 and
  seven pair cells of pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No row changes its verdict in any stage; 182 new probe
cases read EQUAL; one open probe case changes within its status
(v11u474repro VR vr03: three full-name differences to two), as
predicted. Content scan against the control sweep: BuildUVMPkg in
both modes and the 156 UVM rows of sv-tests (not equal before and
after, nearer golden by the verifier's reading), vr03 and the new
cases. Beside them the bytes of 904 rows move that read equal to
the control's database by the strict comparator (895 probe cases
and SimpleUVM, SeqDriver, MiniAmiq, ApbSlave in both modes and
Scoreboard in the default mode): § pkgVarTsParent759 moves parents,
which the gate does not compare. Each of the 904 was read against
its golden with the strict comparator's `--parent 3` on the control
and on the landing database: the count of records whose parent
differs from golden's falls on 888 rows, stays on 16 and rises on
none (128980 to 122478 in all).
