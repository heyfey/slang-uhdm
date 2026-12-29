# Pass 854 verification (v11u854repro): verifier of r11u854repro

Verdict: ACCEPT-WITH-FIX. Four laws of the implementer, each accepted;
three fixes of the verifier, each under a switch of its own. Base: the
pushed head 40f5ce0280 (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil
v0.71.5); the implementer's patch was moved onto it by the master with
`git apply -3` (no conflict). The implementer worked on an older base with
the old harness; this pass is the first measurement of the four laws on a
base that gives slang the accept options.

Binaries: the base's build (`pristine`), the moved patch (`rebased`, the
implementer's four laws on this base), the verified build (`verified`).

## Reproduced

- The 49 cases of tests/probe/r11u854repro: STRICT_EQUAL in both views on
  the verified binary (10 of them equal on the base too); the 25 cells of
  tools/probe/r11u854repro: the base's bytes except F f04 (nearer golden,
  4/4 keys to 1/4).
- Objects (idlist23 keys) the verified binary writes more often than both
  golden and the base: 0 over all 181 cells of the pass, both views.
- Pass 856's twelve AT cells on the rebased binary: eleven STRICT_EQUAL in
  both views; at09 (parse view) keeps the base's difference in both passes.

## The rule written twice: pass 856's genDeclStmtAttrs856

Pass 856 wrote the definition half of the same rule a second time, in the
declaration loop of `emitDefGenStmts`, as a copy of the net's attribute
objects shared by the declaration's assignments and parented at the FIRST
of them. On golden:

| cell | 856 binary | 854 form |
|---|---|---|
| 856 at03 (two declarators) | parent at the first assignment, golden at the last (`--parent 1`) | as golden |
| 856 at07, at08, at12 (named and loop generate blocks) | CMP_FAIL both views (no gen_scope attribute) | STRICT_EQUAL |
| 854 D d02-d12, d14 | CMP_FAIL both views | STRICT_EQUAL |
| 856 at09 (parse view) | CMP_FAIL | the same bytes as 856 |

No cell is right in 856 and wrong in 854. The one form is this pass's; the
section for the verifier of 856 (what to remove) is in this pass's report.
The module-scope attribute objects are written by `fillNetAttrs` (passes
640 and 836): the verified patch makes the generate scope one more caller
of it (a share map of the scope instead of the global one, no parent for
a variable), so one function writes every declaration attribute object.

## § assertFormalKeywordTypeNoTs854: ACCEPT, extended by the verifier

Switch R11U854_FORMALKWTS_OFF. Site: the first statement of
`makeTypespec` (src/TypeEmit.cpp), before the block of pass 564 (the
written range of a sized vector); pass 857 also reads at `makeTypespec` (its own clauses further down
the function): the 854 block stands at the very start and returns before
any of them, so the two order freely.

Its predicate is the declared type syntax kind (PropertyType,
SequenceType, Untyped). slang gives such a syntax only to an assertion
port (sequence, property, let and checker formals): the class member,
covergroup `sample` formal and checker formals of the grid keep their
bytes (ha13, ha14, ha17, ha19 equal on the base and after). Places: module,
interface not instantiated, program (ha11, nearer golden, other
differences), package (ha09: the base writes no property_decl in a package,
another mechanism). The implementer's h13 pair is replaced by the minimal
pair h13 / ha22 (both in an interface not instantiated).

The verifier's extension (next section) takes the formal that has no
type of its own after a typed one.

## § assertFormalInheritedTypeNoTs854v: the verifier's fix

Switch R11V854_FORMALINHERIT_OFF (and either master switch). Site: the
same block of `makeTypespec`. `sequence s(logic x, y)`: slang hands `y`
the previous formal's type syntax; golden's `y` has no typespec (ha02
against ha23; the property form ha24 against ha25). A checker formal
(ha26) and a let formal (ha29) keep the inherited typespec, equal on the
base, so the clause names the parent: a sequence or a property. This was
a cell the base already had wrong (one ours-only typespec): not a break of
the implementer's law, the same rule of golden one step beyond its pair.
Residue: ha27 (`bit [1:0] x, y`), the base's other differences as with
both typed (ha28), nearer golden by four keys.

Clauses of both: CLAUSES of r11u854repro and of this directory.
The implementer's h08-h10 abstention (no property_decl in an instantiated
interface or a generate block) is another mechanism: over the 14377 rows of
the control sweep whose databases are kept (under 20 MB), no row lacks a
property_decl or sequence_decl under an interface_inst or a gen_scope.

## § genDeclAttrs854: ACCEPT, merged into fillNetAttrs, extended

Switch R11U854_GENDECLATTR_OFF. Sites: the elaborated half in
`emitGenScopes`, the definition half after the declaration loop of
`emitDefGenStmts`, the objects from `fillNetAttrs` (src/ModuleEmit.cpp).
Held-out grid D (da01-da23) and 856's AT cells: initialised declarations,
a generate-if inside a generate-for, a generate case, an else branch,
three iterations with two declarators, a net declaration assignment, a
typedef'd and a struct variable, a child module instance, two declarations
with the same attribute, an int pair with initialisers, a net pair, a bare
generate region with an initialiser: all STRICT_EQUAL both views, except
da15 (a generate block in an interface: nearer golden by one key, the
base's other differences) and da23 / 856 at09 (an initialised `reg` of a
bare generate region, parse view: golden also writes the attribute on the
module logic_net; the `logic` form da18 is equal).

Coverage: of the 49 attribute cells of both passes (D of r11u854repro,
D and AT here), the verified binary is STRICT_EQUAL in both views on 46;
da15, da23 and at09 are named above.

## § genDeclStmtAllGroups854v: the verifier's fix

Switch R11V854_STMTALLGROUPS_OFF (and either master switch). Site:
`genDeclAttrs854`. With two attribute groups (`(* first *) (* keep *)
logic a;`, da04), golden's declaration STATEMENT lists both groups while
the elaborated variable keeps the last group only. The implementer's
function read the last group for both: CMP_FAIL before, STRICT_EQUAL now
(da04 against da19, one group of the same two specs; da20 in a bare
region; da21 two declarators; da22 a net: no statement, last group). A
cell the base had wrong in the same place, not a right-to-wrong cell.
fillNetAttrs already had the all-groups road for a non-ANSI port
declaration (pass 836); the statement takes the same road.

Its cells, all STRICT_EQUAL in both views on the verified binary and
CMP_FAIL on the base:

- da04, two groups in a generate-for block (CMP_FAIL on the
  implementer's build);
- da19, one group holding the same two specs (equal on the implementer's);
- da20, two groups in a bare generate region (CMP_FAIL on the implementer's);
- da21, two groups and two declarators (CMP_FAIL on the implementer's);
- da22, two groups on a net (equal on the implementer's: no statement).

## § lhsGenArrayElemHpSpan854: ACCEPT

Switch R11U854_LHSGENHP_OFF. Site: `lhsIfaceElemHpSpan551`
(src/ExprEmit.cpp), the one predicate of the head kinds. It is one rule of
golden with a third kind of head: the left side whose first name is an
element of an ARRAY of scopes (an instance array and an interface-port
array already, a generate array now). The instance array (pa01, pa12)
was equal on the base. Held-out grid P: two generate elements
`g[0].h[1].mem[addr]` (pa02), an interface array in a generate array
(pa03), always @* (pa09), a struct member at the end (pa11), an instance
inside a generate element (pa13), a non-select nonblocking (pa14): all
from STRICT_NOTEQUAL to STRICT_EQUAL. A generate-if block (no element,
pa10) keeps the whole span, equal before and after. Residues with the
base's bytes: the continuous assignment p04 (golden's bit_select is named
`gen[0].mem[3]` at its index; ours keeps the CA's elaborated name, the
continuous-assignment road's naming, not this site), the part select p06,
a procedural `assign` and a `force` (pa04, pa05: golden spans `gen` alone
there too; the law has no site at those statements), the left side of a
concatenation and an increment (pa07, pa08: golden writes a ref_obj
`work@top.gen`, another shape). t_genfor_hier.v's mode with the test's
flags is no comparison at all: the row reads NO_DATABASE (the test's
`-noelab` suppresses the database) on the base and after.

## § stmtScopeStructTdListed854: ACCEPT, with an abstention

Switch R11U854_BLKSTRUCTTD_OFF. Sites: `stmtScopeTdListForm157`
(src/EmitHelpers.h, the classifier of passes 157 and 403: the struct,
union and enum are more rows of that one table, not a second table) and
`makeStmtScopeTdListing157` (src/TypeEmit.cpp, the two spans). Held-out
grid F: an unpacked union, an alias of a struct, an array alias, an unused
struct, a fork, a for body, an always with a named block, a class method,
a signed struct, an unused enum, a function with return, an enum in a
generate always, two typedefs: STRICT_EQUAL both views. The struct span
and the enum span each have their pair (f02 against f11, f12 against f02).

Neighbour residues the law converts (tools/probe, held out): r11u753
T t04_enum_td, t05_struct_td, t19_queue_beside_enum, v11u753 C ca05_enum,
T ta11_enum, S sc01_cast_enum_td, sc02_cast_struct_td: STRICT_EQUAL both
views; r11u836 I i01_gen_array_attr (genDeclAttrs854) STRICT_EQUAL both
views; v11u846 landing z04 nearer golden (10/0 to 7/0 keys). No other cell
of the 738 neighbour residue cells moved a byte.

## § blkStructBareNameDecline854v: the verifier's fix

Switch R11V854_BLKSTRUCTNAME_OFF (and either master switch). Site: the
struct, union and enum arm of `stmtScopeTdListForm157`. Breaks found:
a block struct whose member is written with a bare type name (fa18
`d_t a;` with the typedef in the module, fa20 in the block, fa23 a module
struct, fa22 an enum `enum d_t {..}`): golden writes an
`unsupported_typespec (d_t)` at the written name; the implementer's law
built the resolved typedef, objects neither golden nor the base has
(fa18 six keys, fa20 two, fa22 two), and fa23 a member typespec pointing
at the module struct. A nested struct member (fa11): golden names the
member's ref_typespec `<in>st_t.in.p`, ours `in.p`. The law now declines
there (the base's bytes): fa18 against fa26 (the same members as vectors,
listed), fa29 (`pk::d_t`, listed, equal) against fa27 (the same name
imported and written bare, declined), fa11 against fa28 (a flat member of
the same name). Writing golden's unsupported_typespec is left to a later
pass (residues fa18, fa20, fa22, fa23, fa27, fa11).

## Attack grid (tools/probe and tests/probe v11u854repro, both views)

| grid | cells | equal on the base | equal verified | right before, wrong after |
|---|---|---|---|---|
| AT (856's cells) | 12 | 2 | 11 (+ at09 elab) | 0 |
| D | 23 | 2 | 21 (+ da23 elab) | 0 |
| F | 29 | 3 | 22 (+ fa14 elab) | 0 |
| H | 29 | 13 | 20 | 0 |
| P | 14 | 4 | 10 | 0 |
| all | 107 | 24 | 84 both views (84 parse, 87 elab) | 0 |

Equal cells moved to tests/probe/v11u854repro (84, each with its LAW).
Invariants of the templates and the cell that flips them: one iteration
(da07, d08 three), one declarator (da07, da16, da17, da21), one group
(da04, da20, da21, da22), no initialiser (da01, da16, da18, at09), a
variable (da08, da17, da22 nets), a for block (da03, da06, da12, at01),
module scope (da15 interface), the array element first in the path (pa02
two elements, pa13 an instance after it), an always_ff (pa09 always @*,
pa04 initial), a module typedef member (fa21, fa29 package), a
statement-level typedef (fa09 class method, fa13 function).

## Switch-off identity (181 cells of the pass, both views)

- every switch of the pass set, or R11U854_OFF=1: the base's bytes on 362
  of 362 databases;
- R11V854_OFF=1: the rebased (implementer's) bytes on 362 of 362.

## Deaths

No run of the verified binary ended by a signal or with exit 5 on any
cell (exit 4, an unsupported construct with a database written, on the L
cells, S0 l2029 and ha27 / ha28, as on the base). uhdm-dump, uhdm-cmp and
the strict comparator exited normally on every cell.

## Gate prediction (written before the gate)

probe: regressions=0; the 49 implementer's cases and the 84 of this
directory read EQUAL as fresh cases; no CONVERSION beyond the base.
surelog: regressions=0; CONVERSION test17c.v, test17d.v, test17e.v (both
modes) and Verilator t_genfor_hier.v (default), plus possibly opened batch
rows that hold a generate attribute, a block struct or a left-side
generate path. uhdm2rtlil: regressions=0; CONVERSION issue_240 h0,
issue_995, issue_2057 (both modes). svtests: regressions=0, no mover.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary, exit status 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=133 (the 49
  cases of r11u854repro and the 84 of this directory);
- evidence census: runs=141407 deaths=4 exit5=4, the four KNOWN cells
  (tu03_packed_fn and cq04_param, both views, slang's std::get), none new;
- surelog: regressions=0 conversions=7 changes=0: test17c.v, test17d.v,
  test17e.v (both modes), Verilator t_genfor_hier.v (default);
- uhdm2rtlil: regressions=0 conversions=6 changes=0: issue_240 h0,
  issue_995, issue_2057 (both modes);
- svtests: regressions=0 conversions=0 changes=0.

The movers are the prediction's; no opened batch row of the Surelog
corpus moved. The prediction named no opened uhdm2rtlil row; two moved
(next section).

## Content scan

Against the control sweep of the base: 74842 pairs with other bytes,
74692 STRICT_EQUAL, 2 RAW_STRICT_EQUAL, 133 ONLY_SWEEP (the new cases),
15 content moves. Thirteen are the converted rows above. The two others are
open rows: rp32_r5p_degu_soc_top and rp32_soc_vfriendly (test flags). Each
gains one object, `attribute keep` at r5p_degu.sv 281:10 on the
definition's declaration assignment of an else-branch generate block
(genDeclAttrs854, one group). Golden writes that object too. Key distance
23476/1728 to 23475/1728 and 23359/1341 to 23358/1341; no object that
neither golden nor the base has.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds pass 855: the merge
was clean, the pass's four directories are the verifier's, and the
step in the five sources is the verifier's diff line for line. Passes
856 and 857 are stacked above it in the same landing. The landing
binary is the build of the three; the base binary is the build of the
head. This pass's own state was built by itself as well.

- 242 held-out cells of earlier landings (240 with a golden in the
  elaborated view): all keep the base's bytes in both views but one,
  the fourth landing cell of pass 846 (`(* keep *) logic [3:0] arr
  [2];` in a generate loop): the attribute this pass writes, 62 -> 51
  differing dump lines in the definition view, 231 -> 210 in the
  elaborated view. One cell has no database on either binary (the
  fourth landing cell of pass 844 needs the options of the gate).
- The master's cells (`landing/z01` to `z04`): z02 (formals typed
  `sequence`, `untyped` and `property` beside typed ones, instantiated
  with named sequences and properties) is STRICT_EQUAL in both views,
  from a structural difference. z01 (attributes with values on a
  variable, a net with an initializer and an `integer` inside a case
  generate) goes from a structural difference to a strict one
  (`depth`), golden-only keys 9 -> 2 (12 -> 2 elaborated). z03 (left
  sides through two levels of generate arrays, a part select of one)
  36 -> 16 differing dump lines (400 -> 360), keys unchanged. z04 (a
  block struct, a union with a member of that struct's type, an enum,
  a typedef in a function) 271 -> 231 lines, golden-only keys 39 -> 32:
  the union is the shape the law declines. No cell holds a key above
  golden's and the base's count.
- The pass's own 181 cells in both views: the 133 gate cases are
  STRICT_EQUAL (87 from a structural difference, 12 from a strict
  one, 34 keep their bytes), in the elaborated view the same counts.
  Of the 48 residue cells none stands further from golden than on the
  base: 9 move toward it (F f04, AT at09, D da15 and da23, F fa14, H
  ha06, ha07, ha11, ha27), 3 of them equal in the elaborated view. By
  object keys 103 cells are nearer, 78 the same, none further.

### The landing gate

One gate for passes 854, 856 and 857, on the landing binary of the
three, all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=333 only-committed=0
    evidence    runs=143057 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=72 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: 7 of the surelog conversions (YosysTests
synth_xilinx_srl test17c.v, test17d.v and test17e.v in both modes,
Verilator t_genfor_hier.v in the default mode), the 6 of uhdm2rtlil
(sv_elab_issues issue_240 h0, slang_issues issue_995 and issue_2057,
both modes) and 133 of the fresh probe cases. A row belongs to the
pass whose verifier's gate read it as this gate does. The downstream
verdict of issue_240 h0 moves from EQUIVALENT to IDENTICAL. Content
scan against the control sweep of the head: beside the fresh cases
181 rows moved content, 79 of them the conversions and the change.
This pass's are its 13 and two open rows, rp32_r5p_degu_soc_top and
rp32_soc_vfriendly with the test's flags, each one object nearer to
golden (the attribute of a declaration in a generate block). 27
sv-tests rows differ by path only, as in every scan. No row reads
SLANG_CRASH.
