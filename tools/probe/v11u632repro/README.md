# Pass 632, verifier (v11u632repro): ACCEPT-WITH-FIX

Verifier of r11u632repro (base 516fd4853; the implementer's patch, written on
794be696d, applied with `git apply -3` without a conflict). Four verifier laws,
each switched; with all four switches set the verified binary writes the
implementer's bytes, with `R11U632_OFF=1` the base's.

| Law | Verdict |
|---|---|
| udpSwallowGone632 | ACCEPT-WITH-FIX: its abstention clause was not golden's boundary (fix § udpNestHeadAbstain632v); one span form missing (fix § udpIdxPselWholeSpan632v) |
| genFnFormalBoundKeepsRef632 | ACCEPT |
| genConnPselBoundKeepsRef632 | ACCEPT-WITH-FIX: a break on a generate block's own parameter (fix § genPselGenLocalAbstain632v); objects golden's file does not hold in the elaborated mode (fix § genPselUnreachedCopyDrop632v) |

## 1. Reproduced

The nine suite rows, on the rebased binary and on the verified one (both
`CMP_EQUAL ... equal`): Surelog PositionalConcatPort default and testflags,
YosysBigSimEllip default; uhdm2rtlil positional_concat_port_actual,
iface_genscope_func_method_call, inst_written_array_net_dead_dyn_read, default
and testflags each. The implementer's grids on this base, both modes (cells,
converted, equal on both binaries, base-equal cells lost): S 16, 9 / 9, 0
lost; H 16, 10 default / 4 elaborated, 0 lost; I 19, 10 / 10, 0 lost.

Switch-off identity: on the rebased binary, `R11U632_OFF=1` and the three
switches together write the base's bytes on the 329 cases of
r11u632repro, r11u171repro, v11u171repro and v11u176repro, both modes (1316
runs, 0 different). On the verified binary, over those cases and this pass's
grid (382 cases, both modes): `R11U632_OFF=1` writes the base's bytes,
`R11V632_OFF=1` and the four verifier switches together write the rebased
binary's bytes (764 cells, 3 comparisons each, 0 different).

## 2. Grid (held out: built from the axes before reading the implementer's cases)

Cases: `tests/probe/v11u632repro/cases/<grid>` (strictly equal on the
verified binary, default mode) and residues under `cases/<grid>` here.
Counts on the verified binary (cells; converted; equal on both; open and
moved; open and untouched; base-equal lost), default / elaborated:

| Grid | Axis | Default | Elaborated |
|---|---|---|---|
| W (30) | the swallow's axes: 1 and 4 later actuals, concatenation first / middle / last, two concatenations, two instances in one statement, parameterized child without override, replication, part-select, indexed part-select, empty later actual, output port, function call, interface port, sized and unsized and `'x` literal actuals, `1'bx` and string elements, generate-for, generate-if, three levels, instance array, interface instance, UDP, gate, signed port, parameter index, hierarchical element, named control | 30; 15; 5; 3; 7; 0 | 30; 16; 6; 2; 6; 0 |
| W2 (3) | named control of the function call; nested and bit-select concatenation NOT first | 3; 0; 2; 0; 1; 0 | same |
| X (9), Y (4) | nesting: depth 2 two / three elements, depth 3, one element first / not first, first element a concatenation alone, nested not first, last | 13; 4; 2; 0; 7; 0 | same |
| Z (4) | indexed part-select element: `+:`, `-:`, one level down, named control | 4; 3; 1; 0; 0; 0 | same |
| F (21), F2 (6) | generate-block subroutine formals: generate-for / if / nested, task, static function, output / ref formal, default value, genvar bound, localparam of the block, package-qualified, imported, typedef, unpacked, two ranges, `NB*NM-1`, return type and formal, formal and local, interface generate block, overridden child, function in the module called from a block, formal without direction, `g.f()` through an interface's generate-if/else | 27; 13; 3; 8; 3; 0 | 27; 12; 6; 7; 2; 0 |
| G (23), K (5) | part-select bounds of a generate-block instance: bare high / low / both bounds, operation of two parameters, genvar bounds, genvar and parameter, block localparam, module localparam, package-qualified, imported, literal bounds, positional, output port, in a concatenation, two-dimensional, hex and sized literal leaves, child without override, nested child generate block, `$clog2`, instance array, typed and untyped parameter, two instances; a block parameter shadowing the module's, genvar with a block localparam | 28; 13; 4; 1; 10; 0 | 28; 11; 7; 1; 9; 0 |

What every cell holds in common, and the cell that flips it: one source
file (not varied: the suite rows are multi-file); one instance per
statement (W w06 two); the concatenation actual on an input port (W w12
output); a parameter list absent in the UDP form (r11u171repro Q q05 the
override); names `leaf`, `ux`, `pa` (S of the implementer: other names);
an ANSI port list (F2 f25 no direction; r11u632repro I i13 a body io
declaration); the function called (r11u632repro I i06 not called).

## 3. What broke and the fixes

**udpSwallowGone632, the abstention clause.** The law abstained (base bytes)
when a concatenation two levels down holds one element. Golden's boundary is
another one (X, Y): a NESTED concatenation whose FIRST element is itself a
concatenation is written as that first element (its own span, its own
elements) and its later elements are DROPPED, one level only
(x01 `{{{m0, c1}, m1}, c2, c3}`: `m1` is not in golden's database; x02 three
levels; y02 and r11u632repro s10 the one-element form); a nested
concatenation whose first element is a name keeps every element (x04, y01).
So the old clause abstained where the law is right (y01 converts now) and
fired where golden collapses, writing objects neither golden nor the base has
(W w21 `{{{m[0], c1}, m[1]}, c2, c3}`: `operation 5:14 ^operation` and
`bit_select m 5:25`, idnew). Fix § udpNestHeadAbstain632v
(`R11V632_NESTHEAD_OFF`): the abstention is golden's clause. The collapse
itself is not modelled (it would erase emitted elements under raw pointers
other laws hold; the cells keep the base's swallow and are named residues,
CLAUSES).

**udpSwallowGone632, a span form.** The kept UDP-form spans covered a
bit-select element; golden spans an INDEXED part-select element whole as
well (z01 `{bq[2+:2], cq, bq[1:0]}` 5:12-20, z04 `-:`, z03 one level down)
where the named form keeps the index span (z02). Fix
§ udpIdxPselWholeSpan632v (`R11V632_IPSSPAN_OFF`); W w10, Z z01, z03, z04
convert.

**genConnPselBoundKeepsRef632, a generate block's own parameter.** The law
kept every bound reference of an instance in a generate block. Golden folds a
bound that names a parameter declared IN the generate block (its netlist holds
that param_assign): K k04 `localparam int HB = 2` in the block shadowing the
module's `HB`, golden `constant UINT:2` parented at the block's param_assign,
against g01 (the module's `HB`: golden keeps `ref_obj ...bus.HB`). Pass 629's
verifier case gen_shadow (the same shadowing in a child, operation bound)
read STRICT_NOTEQUAL on the base and CMP_FAIL under the law: a break. Fix
§ genPselGenLocalAbstain632v (`R11V632_GENLOCAL_OFF`): the law abstains when
a bound leaf names a generate-block parameter that is not a genvar (slang
reads a loop's genvar as a block parameter: without that guard g06 and the
implementer's h01 left EQUAL in the first build). gen_shadow is back at the
base's bytes; golden's fold of a block parameter is not modelled (the base
does not fold it either: g07, k01, k03 residues).

**genConnPselBoundKeepsRef632, the elaborated mode.** The implementer named
it: unreached objects rise in the bare-bound cells. Per key, golden / base /
law: g01 `ref_obj HB ^part_select` 3 / 2 / 5, g04 `ref_obj HB ^operation`
2 / 2 / 5, g06 `ref_obj WD ^operation` 3 / 3 / 9, g21 5 / 3 / 9 (h03, h13,
h14, h16 of the implementer the same). Golden's file holds the key, but not
that count: ours writes twice golden's port copies in every elaborated cell,
law or not (W w01 6 against 3, G g10 12 against 6: a base property), the
copies the walk does not reach shared ONE folded constant on the base, and
each holds its own cloned reference under the law. Surelog saves with its
garbage collection on, so golden's file holds nothing its walk misses. Fix
§ genPselUnreachedCopyDrop632v (`R11V632_UNREACHREF_OFF`, the precedent is
pass 622's unreachedCopyDropsMint622v): the references the law kept are
recorded, and before the save a recorded reference (by name and span) that
the listener's walk does not reach, held by a select or operation the walk
does not reach, leaves its holder and the file. After it: g01 3 / 2 / 3, g04
2 / 2 / 2, g21 5 / 3 / 5, g05's genvar references 3 / 9 / 3; no elaborated
cell holds more objects than the base (g01 172 = 172, g04 199 < 205).

## 4. Objects (idnew golden base ours, every cell, both modes, verified binary)

Default mode: nothing in any cell. Elaborated mode: two kinds, read per key.
(a) The UDP-form cells (S s08, s11; W w10, w29; X x04, x06, x08; Y y01; Z
z01, z03, z04): `operation 5:13 ^operation`, `indexed_part_select bq 5:12`:
golden 1, base 0 of that key (2 at the old span), ours 2. The second object
is the base's unreached duplicate port copy, re-spanned; totals fall (s08
golden 145, base 173, ours 169). (b) F f16, F2 f23 (`[NB*NM-1:0]`,
`[NB+NM-1:0]` formal ranges): `ref_obj NB 3:47`, `NM 3:50` golden 0, base 0,
ours 1 each, in a typespec the walk does not reach; golden's elaborator
reduces `NB*NM` to one unparented constant there, the base wrote two folded
constants, ours the references: the formal now takes the module-level
formal's shape (F2 f22, the same formal outside a generate block: the base
binary writes these same references, idnew empty because the base has them
too), three surplus objects at that place before and after. A residue of the
elaborated reduce, not of this pass.

## 5. Residues (first difference)

- udpSwallowGone632: X x01, x02, x03, x07, x09, Y y02, y04, W w21 (the
  collapse, base bytes); W w27 (`{m[IX], m[IX+1]}`: golden folds the index
  `IX+1` in the UDP form); W w28 (hierarchical element `su.sg`: golden's
  hier_path spans, r11u632repro s12's ground); W w13 (a function-call actual's
  argument binding, the named control w31 differs too); W w17, w18 (literal
  and string elements: base bytes, no swallow on either); W w22 instance array;
  W w23, w24, w25 (interface instance, UDP, gate: base bytes, other causes).
- genFnFormalBoundKeepsRef632: F f02, f20 (a task called as `func_call` in
  golden), f04 (the block localparam's int_typespec span), f09 (typedef in
  the block), f10, F2 f26 (interface generate scope call shape), f11
  (package-qualified, untouched), f12 (an imported parameter golden binds to an
  enum_const), f14 (unpacked formal, untouched), f18 (an orphan int_typespec),
  F2 f27 (body constants).
- genConnPselBoundKeepsRef632: G g03 (module level, both bounds bare: the
  fold's own rule), g07, K k01-k05 (block parameters, base bytes), g08
  (package-qualified, untouched), g13 (part-select in a concatenation,
  untouched), g15 (literal bound leaves written as `ref_obj 'h0` by the base
  and the law alike, another cause), g19 (instance array, untouched).

## 6. Meeting other passes

Pass 629 (in its second verification round, not in this base): its
boundLeafGenScope629v arm abstains for a connection in a generate scope
because golden keeps the reference there; this pass's law 3 stops the fold
there, so on a tree holding both that arm only acts where law 3 abstains (a
block parameter, § genPselGenLocalAbstain632v), and 629's residue gen_outer
reads STRICT_EQUAL under this pass (default mode). Passes 171, 176, 182, 200,
208, 307, 622: their committed cases are in the probe stage of the gate.

## 7. Predicted movers (written before the gate)

Suite: the nine conversions above, nothing else. Probe: the implementer's 23
conversions and one change (r11u173verify fo f03), the implementer's 38 new
cases and this pass's 65 new cases EQUAL, no regression. sv-tests: no
conversion and no regression predicted. Content scan: Surelog Tnoc (both
modes, law 2 on the formal `bits`), the suite rows the nine conversions
name, and `__FILE__` path noise.

## 8. Gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`)

Exit 0, as predicted:

    probe       regressions=0 conversions=23 changes=1 only-fresh=103 only-committed=0
    surelog     regressions=0 conversions=3 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Probe conversions: r11u171repro Q q01, q02, q03, q04, q08, q10;
r11u182verify H h02, h05, h07, X x03; r11u200dec Q q08; r11u208verify PQ
q01; r11u307repro NG g16; v11u171repro Q c01, c03, c05, c06, c09, c10, c11;
v11u176repro UL l01, l06, l07. Change: r11u173verify fo f03 NOT_EQUAL to
STRICT_NOTEQUAL col. The 103 new cases (38 of the implementer, 65 of this
pass) read EQUAL. No committed case of passes 171, 176, 182, 200, 208, 307,
622 left EQUAL.

## 9. Content scan (against the control sweep of 516fd4853)

340 pairs moved: 103 new cases; 25 probe pairs (the 23 conversions, the f03
change, one pair equal in content); the 9 suite conversions; Surelog Tnoc
default and testflags and sv-tests generated/tnoc (law 2, read below); 201
rows of the `__FILE__` path families (Surelog SimpleUVM, MiniAmiq, SeqDriver,
Scoreboard, ApbSlave; uhdm2rtlil ibex and prim_lfsr_perm, 36; sv-tests UVM
and chapter-18, 156): the base binary, rerun in this worktree on each row's
own command line, writes a database STRICT_EQUAL (`--canon-fullname 2`) to
the gate's in all 201. No uhdm2rtlil row moved in content besides the six
conversions.

Tnoc (and sv-tests tnoc, the same counts), the formal `bits` of
tbcm_onehot's generate-block functions, by object key, golden / base /
ours: `ref_obj WIDTH ^operation` at 9:58, 49:58, 59:58: 132 / 0 / 132,
201 / 0 / 201, 66 / 0 / 66; the folded `constant ^operation` there 0 / 132
/ 0, 0 / 201 / 0, 0 / 66 / 0; `int_typespec 2:13` 0 / 531 / 132;
`ref_typespec ^constant` 146564 / 98014 / 97615 (the folded constants'
typespecs leave with them). Of all keys: 7 move toward golden, that one
away; objects golden lacks fall from 431386 to 430588, objects of golden
missing stay 761667.

## Landing check (master, land-change 1a)

The verified patch rebased over passes 629, 631 and 616. One
conflict, at the part-select HighConn site of src/ModuleEmit.cpp
that pass 629 also touches: both kept, pass 629's generate-scope
flag first, then this pass's keep (which then decides before the
fold that flag guards). On the landing binary, 32 cells under
`landing/`, default and elaborated mode, read by verdict, by
`idnew.py golden base patched` and by the list of all objects. The
verifier's grid varied the number and place of the actuals, the
nesting, the kind of function and the place of the parameter; the
30 held-out cells vary what it varied least:

- the swallow (s01 to s13): a sized literal, a literal with x and
  z digits, a string and a cast inside the leading concatenation;
  the concatenation on an output port; a parameterized child with
  a named and a positional override; a concatenation of
  parameters; a replication first; two concatenation actuals; an
  instance array; a UDP instance beside the module instance; a
  positional and a named instance of one child;
- the formal's range (f01 to f08): two parameters in one bound, an
  ascending range, a signed formal, a localparam bound, a
  package-qualified bound, a body local beside the formal, a
  literal range, a generate-for;
- the part-select bounds (g01 to g09): both bounds parameters, a
  localparam of a parameter, a package-qualified and an imported
  bound, literal bounds, a child with an override, an operation
  with a literal, two uniquified children, a nested generate block
  beside a module-level instance;
- and pass 629's two generate-scope cells (x629_gen_outer,
  x629_gen_shadow).

Result: 15 cells convert to STRICT_EQUAL in default mode (12 in
elaborated mode, where three are equal before and after), one
more goes from STRICT_NOTEQUAL to STRICT_EQUAL (the imported
bound), one from CMP_FAIL to STRICT_NOTEQUAL (the instance array:
a full name remains), three move toward golden and stay open (the
body local beside the formal, the concatenation of parameters, the
nested generate block beside the module-level instance), six stay
at the base's bytes (the literal, x-digit, string and cast
elements of the concatenation, the package-qualified formal bound
and the package-qualified part-select bound), the rest are equal
before and after. No cell is right before and wrong after. Pass
629's gen_outer converts in default mode; gen_shadow is at the
base's bytes in both modes (the generate-local abstention).

idnew prints nothing in default mode. In elaborated mode it prints
two keys in one cell, f01 (`[WIDTH+N-3:0]`): the two references of
the range's operation in the extra copy of the formal our
elaborated output already writes; the base held two folded
constants with their typespecs there, and the objects beyond
golden fall from 15 to 11. No count of objects beyond golden or
of golden's objects missing rises in any cell. The object lists
of the landing binary equal those of the verifier's binary on all
30 held-out cells.

Clause pairs rerun on the landing binary, sources diffed: x01_d2_two
/ x04_d2_notfirst (the first element of the nested concatenation
is itself a concatenation: at the base's bytes; not first:
converts), z01_ips_udp / z02_ips_named, k04_genif_shadow_bare /
g01_genif_bare_hi (a block localparam shadowing the module's
parameter: one line), s01_pos_concat_first / s02_named_concat,
i07_module_genif_formal_top / i12_module_noscope_formal,
h05_genif_op_bound / h02_top_op_bound: each differs in the
clause's property and reads as the clause says. The sweep law by
count in elaborated mode, g01_genif_bare_hi: the bound's reference
under the part-select 3 in golden, 2 on the base, 3 on the landing
binary.

### The landing gate

The full gate on the landing binary: exit 0, regressions=0 on all
five stages.

- Surelog suite: PositionalConcatPort (default, testflags) and
  YosysBigSimEllip (default) CMP_NOTEQUAL to CMP_EQUAL.
- uhdm2rtlil: positional_concat_port_actual,
  iface_genscope_func_method_call and
  inst_written_array_net_dead_dyn_read, both modes, CMP_NOTEQUAL to
  CMP_EQUAL.
- downstream: positional_concat_port_actual EQUIVALENT to IDENTICAL;
  no verdict moved away.
- probe: 23 conversions (the concatenation-first cases of passes
  171, 176, 182, 200, 208 and 307), one change
  (r11u173verify fo/f03_ordered_concat_first NOT_EQUAL to
  STRICT_NOTEQUAL, a column remains), 103 new cases equal.
- sv-tests: no status change.

Bytes against the control sweep of the head: the promoted rows, and
three rows that keep their verdict:

- Tnoc (Surelog suite, both modes, and the sv-tests generated row):
  399 folded constants with their typespecs and references gone,
  399 references written in their place; the objects beyond golden
  fall from 431392 to 430594, golden's objects missing stay at
  761667, no key beyond golden and the control.
- ibex_lockstep in the downstream stage (its command line there
  compiles; the row is a slang reject in the uhdm2rtlil stage): one
  port actual in a generate block,
  `shadow_rf_wdata_wb_ecc[RegFileDataEccWidth-1:RegFileDataWidth]`:
  the two folded bounds became the two references golden holds
  there (counts of both references and of the constants at that
  place now golden's); verdict IDENTICAL before and after.
- Earlgrey_0_1 (testflags): bytes moved, content strictly equal to
  the control's.

The content scan against the control reads no other pair as moved.
