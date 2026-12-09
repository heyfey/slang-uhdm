# Pass 616, verifier (v11u616repro)

Verdict: **ACCEPT-WITH-FIX** for `§ clsScopedTdPropResolved616`, with two
verifier laws of this pass: `§ clsTdListingSpan616v`
(R11V616_LISTSPAN_OFF) and `§ clsTdBasedBound616v` (R11V616_BASEDBOUND_OFF).
Direction everywhere: golden = Surelog v1.95 (LHS, `-`, `<`); ours (RHS,
`+`, `>`). Verified on base 333d9ce38 (the implementer's patch was written on
566f12eed and merged onto it with `git apply -3`).

## 1. The UVM rows on this base (pristine binary of the base against the verified binary)

Both binaries run in this worktree (the `__FILE__` path of the UVM rows then
matches golden's; the control sweep of the main checkout reads that path
first). Dump lines: pristine database against ours.

| row | verdict before / after | moved dump lines | the moved variables against golden | first difference after |
|---|---|---|---|---|
| BuildUVMPkg default, testflags | CMP_NOTEQUAL / CMP_NOTEQUAL | 54 | 9 of 9 variable blocks identical to golden | `uvm_resource_pool::sort_by_precedence::all` (17985:37): golden array_var with a class_var element bound to an unsupported_typespec, ours logic_var: a method LOCAL `uvm_resource_types::rsrc_sv_q_t all;`, a site the law does not take (residue s01) |
| MiniAmiq default, testflags | same | 54 | 9 of 9 | `LHS <null>` against ours `int_var uvm_reg_mem_hdl_paths_seq::__m_uvm_field_automation::index__` (uvm-1.2 2045:17): one int_var more than golden (5 against 4), the same count in the pristine database |
| Scoreboard default | same | 54 | 9 of 9 | the same `index__` int_var |
| SeqDriver default, testflags | same | 54 | 9 of 9 | the same `index__` int_var |
| SimpleUVM default, testflags | same | 54 | 9 of 9 | the same `index__` int_var |
| sv-tests 16.2--assert-uvm, 16.7--sequence-uvm, 16.12--property-uvm, easyUVM/top | DIFFERENT / DIFFERENT | 54 (path of builtin.sv normalized) | 9 of 9 | uhdm-cmp's next report is the design root (`LHS <null>`), not localized; the content moved is only the nine blocks |
| sv-tests uvm-examples/apb_protocol_monitor | DIFFERENT / DIFFERENT | 54 | 9 of 9 | `hier_path rq.value[iter]` (ours `rq.value[ == ]`), 248:13 |

Heads before: `enum_var` against `logic_var` at `uvm_recorder::m_recur_states`
(BuildUVMPkg, sv-tests) or `uvm_sequence_request::request` (Scoreboard,
SimpleUVM), `class_var` against `logic_var` at `uvm_resource_pool::rtab`
(MiniAmiq, SeqDriver): all gone. Census rank 24 (`class_var`) is a typedef
naming a class (`typedef uvm_queue#(uvm_resource_base) rsrc_q_t`): a NAMED
target, form 1 of the law, already covered (rtab and ttab equal golden). No
row converts: each has another head behind.

## 2. Reproduction on this base

- `build/slang-uhdm` of the merged tree = the frozen rebased binary (md5
  checked). With `R11U616_OFF=1` and with `R11U616_CLSTDPROP_OFF=1` the
  verified binary writes the pristine binary's bytes on all 85 cases of the
  implementer and all 208 cells of this grid (both modes for R11U616_OFF:
  584 databases). With `R11V616_LISTSPAN_OFF=1 R11V616_BASEDBOUND_OFF=1` it
  writes the rebased (implementer's) binary's bytes on the same 584.
- The implementer's 47 cases under tests/probe read STRICT_EQUAL (--nobuiltin).
  Its 85 cases: --nobuiltin 38 convert, 9 equal before and after, 37 not
  equal before and after, 1 STRICT_NOTEQUAL both; builtins 46 convert.
  `idnew.py golden base ours` prints nothing on any of them, either mode.

## 3. Breaks found and fixed

1. **Span of the fresh keyword copy** (`§ clsTdListingSpan616v`). The law
   re-spanned its copy at the typedef's written type. Golden spans it as
   the owner's listing object, which drops a signing that repeats the
   keyword's default: `int signed`, `byte signed`, `shortint signed`,
   `longint signed`, `integer signed`, `time unsigned` span the keyword
   alone; `int unsigned`, `byte unsigned`, `integer unsigned`,
   `logic signed [3:0]` span the whole type. The implementer's binary read
   STRICT_NOTEQUAL (endcol) on those six scalar cells and on four array
   element cells (d01 d02 d03 d05). Fix: the copy takes the location of
   the listing object (`typedefTs` of the alias) when there is a located
   one, else the written type as before. All ten cells STRICT_EQUAL.
2. **A based literal bound** (`§ clsTdBasedBound616v`). The predicate took
   only plain decimal literals as packed bounds; `4'h7`, `32'd7`, `3'b111`,
   `'d7` abstained although golden resolves them and keeps the literal as
   written (HEX / DEC / BIN, its size) in the fresh copy, exactly as our
   listing does. Fix: IntegerVectorExpression is a literal too. Seven cells
   (a21 a22 c10 c11 c14 c15 c19) convert in both modes. A negated bound
   (`[-1:-8]`, golden folds to INT) and a parenthesized one (`[(7):0]`,
   golden folds to UINT) stay abstained (residues c12, c13).

Neither was a pristine-right cell (every cell was wrong on the base); both
are wrong values the law wrote (1) or cells it missed (2).

## 4. Held-out grid (written before reading the implementer's cases)

Generators: bin/gen.py (A: 33 target forms; B: 35 placements x 4 targets
int / enum with base / packed struct / class handle), bin/gen2.py (A c01-c18:
signing, literal forms of bounds), bin/gen3.py (A d01-d07: keyword targets
as array elements; c19; F: names, shadowing, mixed forms). Runner bin/run3.sh
(golden, pristine, patched; `BI=1` builtins, the mode of the UVM rows).
208 cells, each in both modes.

Axes varied: the target's written form (every integer keyword, signing
default and non-default, string, real, scalar / vector / two packed dims,
ascending range, decimal / based / unsized / negated / parenthesized bounds,
enums with and without base, with values, struct, union, class handle,
parameterized class handle, forward-declared class, typedef of a typedef,
typedef of another class's typedef); the property (one or two declarators,
two declarations, two user classes, static, rand, const, local / protected,
initializer, queue / dynamic / associative / fixed, static queue); the
classes (user extends owner, two levels of extends, owner nested in the user,
owner nested in a sibling-holding class, three segments, owner in a package
with user in the same package / another package by wildcard import / by name
import / `P::C::T` / `$unit` importing, owner in `$unit` with user in a
package, both in a module, both in an interface, user class in a module,
parameterized user, virtual user, parameterized owner `C#()::T`, two owners
with the same typedef name, user's own typedef shadowing T, owner name equal
to the user's typedef name, the user class instantiated and written).

Invariants left (what every cell shares): one source file; the typedef is
declared before the use (a forward typedef with the owner after the user is
rejected by slang: b22, b35, out of scope); the owner's typedef is public;
no `--elabuhdm` mode (the UVM rows and the probe stage do not use it).

Results (verified binary; nb = --nobuiltin, bi = builtins):

| | nb | bi |
|---|---|---|
| base not equal, verified STRICT_EQUAL | 120 | 149 |
| base not equal, still not equal: law abstains (enum forms under --nobuiltin, enum initializer, negated / parenthesized / parameter bound, real dynamic-array element; the database is the base's) | 47 | 9 |
| base not equal, still not equal: law right at the variable, another head (string / real / typedef-of-typedef listing, owner's own `T o` property, user's own `T y`, `'0` initializer, method local, nested class's enum base reference name) | 13 | 16 |
| base equal, equal after (controls: imports, three segments, `C#()`, `$unit` importing a package, bare inherited `T`) | 20 | 26 |
| slang rejects (forward typedef, owner after the user) | 8 | 8 |
| base equal, not equal after | 0 | 0 |
| a key `idnew.py` prints (an object ours has more of than golden and the base) | 0 | 0 |

Coverage: of the cells where golden resolves the property and the law's
predicate takes it, the verified law reproduces golden in all (nb: every
cell whose remaining difference is not another head; bi: the same). The
named gaps are the A lines of CLAUSES.

## 5. Clauses (CLAUSES, verdict per line)

The implementer's lines are kept: every B pair was rerun on this base (both
cases of each pair read as the clause says). Added: the two verifier laws'
lines, and an abstention of the main law (a real element of a dynamic array,
d07: the law does not fire there; golden spans the fresh copy at the
typedef). Proven in: forms 1 and 2 in both modes; form 3 (enum with a base)
and the named-enum form only with builtins (the enum forms abstain under
--nobuiltin, a named clause).

## 6. The old laws the pass retires in part

classScopedTypedefPropIsBareLogicVar73 (a class property) and the unnamed
array-element degradation of classAssocElemVar: where golden still writes the
old form (imported owner, `C#()::T`, a typedef as the scope, three segments,
the bare inherited spelling, shortreal / chandle / event) the old laws still
fire and golden agrees (grid controls b14 b17 b18 b19 b31 b34, both modes,
equal before and after). The other sites of the old forms (method and block
locals, formals, return types, alias typedefs, struct members, casts,
`$bits`: the implementer's residues s01 to s14) are untouched by this pass;
golden v1.95 writes another form there than the base (BuildUVMPkg's next head
is one, `sort_by_precedence::all`): no worse than the base, named.

## 7. Gate prediction (written before the gate)

probe: CONVERSION r11u414repro/cases/IT/it03; only-fresh 92 (47 + 45 new
cases, all EQUAL); no other mover. surelog, uhdm2rtlil, svtests: no
conversion, no regression; content moves in the rows that compile uvm_pkg
(nine variables each) and in no other row.

## 8. Gate (verified binary, every stage but downstream)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

    probe:      CONVERSION r11u414repro/cases/IT/it03 NOT_EQUAL -> EQUAL
                regressions=0 conversions=1 changes=0 only-fresh=92 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0
                (BOTH_REJECT=330 DIFFERENT=173 EQUAL=1786 SLANG_ONLY=1
                 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1)

The movers are the prediction of §7.

## 9. Content scan against the control sweep of 333d9ce38

296 pairs moved in content: 92 ONLY_SWEEP (the new cases of both passes),
202 NOT_EQUAL, 2 STRICT_NOTEQUAL, 4 RAW_STRICT_EQUAL.

| rows | what moved | reading |
|---|---|---|
| probe it03 | the conversion | gate mover |
| surelog BuildUVMPkg, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM (9 row-modes) | nine variable blocks of uvm_pkg | §1: 9 of 9 blocks identical to golden in every row, pristine run in this worktree |
| svtests, 156 rows that compile uvm_pkg | the same nine blocks | 11 rows read block by block against golden (the five of §1 and six spread over the list: testbenches/uvm_agent_active, chapter-18 18.13.4 _0 and 18.11 _1, chapter-16 16.7 sequence-throughout, generated uvm_classes_3/uvm_agent_class_3, uvm_classes_1/uvm_test_class_1): 54 dump lines, 9 of 9 blocks equal to golden in each |
| uhdm2rtlil ibex_* and prim_lfsr_perm, both modes (36) | the `__FILE__` path of the checkout | pristine binary rerun in this worktree: STRICT_EQUAL (--canon-fullname 2) to the gate's database in all 36: the pass does not touch them; no downstream verdict can move |
| surelog ApbSlave (2, STRICT_NOTEQUAL) | the same path noise | pristine rerun STRICT_EQUAL |
| surelog Tnoc (2), probe r11u123canon t07, sv-tests tnoc (RAW_STRICT_EQUAL) | none | same content by the raw walk |

No open row moved away from golden.

## Landing check (master, land-change 1a)

The verified patch rebased over passes 624, 629 and 631 (the state
header's sections kept side by side), on the landing binary. The
verifier's grid varied the typedef's written form, the property and
the place of the classes; it left out the elaborated mode, a bound
that is not a literal, and a class in which the same typedef also
types something else. 22 held-out cells under `landing/` on those
axes, in default and in elaborated mode: a bound that reads a
package parameter, a class parameter with an override, a class
localparam, an operation, `$clog2`; the typedef also used by the
owner's own property, by a method's formal, return and local, by a
module variable, by a queue beside the scalar, by two user classes
and the owner, by a cast in the initializer, by a package
function's formal; a typedef of a type parameter; a struct member;
an enum constant read in a method; an unpacked dimension from the
owner's localparam; an enum with a parameter bound in its base; a
struct of the owner's own typedefs; an interface class as the
owner; a `rand` property with a constraint. Read by verdict, by
`idnew.py golden base patched` and by the list of all objects.

- The two modes read alike. 3 cells convert to STRICT_EQUAL (a
  struct of the owner's typedefs, the interface class, the `rand`
  property with a constraint), 1 goes from CMP_FAIL to
  STRICT_NOTEQUAL (the package function's formal), 8 move toward
  golden and stay open, 8 stay at the base's bytes (the bounds
  that are not literals, the struct member, the enum constant
  read, the unpacked dimension, the enum base with a parameter
  bound: the law stands aside), 2 are STRICT_EQUAL before and
  after. No cell is right before and wrong after, and in no cell
  does the count of golden's objects we lack rise.
- What stays open in the 8 that moved: the property is golden's
  now; the OTHER use of the same typedef (the owner's own
  property, the method's formal, return or local, the module
  variable, the queue's element beside the scalar, the cast) still
  lacks the copy of the typespec golden writes for it. Residues of
  the law's site (a class property), no worse than the base.
- idnew prints keys in two cells. k21 (both modes): two constants
  under a range: the base's typespec of the function's formal,
  which golden does not hold, already carried that range and its
  two bounds; the count read equal on the base only because the
  property's own typespec, with its two bounds, was missing. The
  group the base holds beyond golden is the same five objects
  before and after. k19 (elaborated mode): a `struct_var` and its
  ref_typespec: the copy of the property our elaborated output
  writes beyond golden, a `logic_var` on the base, now of golden's
  kind. Neither is an object this pass adds.

Clause pairs rerun on the landing binary, sources diffed (one line
each): p1_generic_own_scoped / p2_generic_own_specialized
(`rec::rs_t` against `rec#()::rs_t`), p3_scope_is_class /
p4_scope_is_typedef (`pol::` against `pol_t::`), c09_int_signed /
a15_int_uns (golden's span ends at the keyword for `int signed`,
at the signing for `int unsigned`), c19_dec_bound /
c13_paren_bound (`3'd7` kept as written and converted; `(7)` left
at the base's bytes).

### The landing gate

The full gate (five stages) on the landing binary: exit 0,
regressions=0 on every stage.

- probe: CONVERSION r11u414repro/cases/IT/it03 (NOT_EQUAL to
  EQUAL); 92 new cases, all EQUAL.
- surelog: no verdict moves. Nine databases move bytes and stay
  open: BuildUVMPkg, MiniAmiq, SeqDriver and SimpleUVM in both
  modes, Scoreboard in default mode.
- uhdm2rtlil, downstream: no mover; every database byte-identical
  to the control sweep.
- svtests: no verdict moves.
- Content scan against the control sweep: 258 pairs: the 92 new
  cases, it03, the nine UVM databases of the Surelog suite and 156
  sv-tests rows that compile `uvm_pkg`.

The moved open rows against golden, by the list of all objects
(golden, control, landing sweep):

- All nine Surelog-suite databases keep their verdict. In each,
  six variables of `uvm_pkg` leave `logic_var` for golden's kind
  (BuildUVMPkg: the elements of the two `m_recur_states` arrays and
  `request`, `mode`, `locality` become `enum_var`, the element of
  `access` a `struct_var`; MiniAmiq and SeqDriver: the elements of
  `rtab` and `ttab` become `class_var`) and each gains the
  ref_typespec golden holds. BuildUVMPkg: objects beyond golden
  9200 to 9194, golden's objects we lack 5491 to 5479; MiniAmiq:
  21395 to 21391 and 26889 to 26879.
- idnew prints one key in MiniAmiq and SeqDriver, the ref_typespec
  under an unnamed class_var, twice: the two added are those of
  golden's `rtab` and `ttab` element variables (golden holds a
  class_var with its ref_typespec at both places, the control
  none). The count of that key already stood 250 above golden on
  the control, at other objects; the pass adds none of those.
- sv-tests: 13 of the 156 moved rows (every twelfth) read the same
  way: in each the same six objects go and the same twelve come
  (one signature in all 13), objects beyond golden fall by 4 to 6
  and golden's objects we lack by 10 to 12.
