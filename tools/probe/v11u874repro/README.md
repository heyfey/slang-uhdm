# Pass 874, verifier (v11u874repro)

Direction everywhere: LHS, `<`, golden = Surelog v2.3; RHS, `>`, ours.
Base: the pushed head 2b59170af3 with the implementer's patch moved onto it
(tools/probe/r11u874repro). Base binary: the build of the head's sources;
rebased binary: the head plus the implementer's patch; verified binary: plus
the fix below.

## Verdict

| law | verdict | site | written twice? |
|---|---|---|---|
| externProtoNoBodyListed874 | ACCEPT | src/TaskFuncEmit.cpp, emitTaskFuncs item loop; classHandleRetTsName156 | no: the stub goes through the one writer an `extern` prototype with a body uses (the `protoOf` arm); the pure prototype writer is kept apart by vpiDPIPure, vpiAccessType and the span (table below) |
| unboundBaseNoExtends874 | ACCEPT | src/UhdmExporter.cpp, the pending-extends loop | no |
| virtIfaceRetVarAtWrittenType874 | ACCEPT-WITH-FIX | src/TaskFuncEmit.cpp, the helper called by both writers of a return variable | YES: it was the general rule written for one type; § retVarAtWrittenType874v makes the helper the rule for every written type |

### What the fix changes: § retVarAtWrittenType874v (R11V874_RETVARWRITTEN_OFF)

The implementer's own comment states the rule: Surelog places a function's
return variable at the written return type (compileVariable on the
Data_type node). The verifier's grid R (`gen/mkR.py`: 30 written types x
8 writers, 205 cells, both views; grid R3: 17 more types and places) shows
golden's variable at the written type, trailing blanks and comments off, for
EVERY written type, with one exception, the IMPLICIT type: with a signing
keyword (`function signed [7:0] f;`) the variable is an int_var over the
keyword alone (golden tests/probe/r11u519repro/cases/TS/s01_func_signed_dim
2:12-2:18, r10uvm70repro/a1_ret), with two packed dimensions (`function
[3:0][1:0] f`) it spans the first one (golden
tests/probe/v11u257repro/cases/P/vp03_func_return_2d 3:12-3:17; the pair
R/w07_impl_2d against R/w08_logic_2d, `logic [3:0][1:0]` over the whole
type). The first verified binary placed vp03 over the whole type: the
probe stage of the first gate read it as its one REGRESSION, and the
implicit type is now left out as a whole (it is passes 70's and 257's
ground and the base is right on every implicit cell measured). The base reached that place by nine laws, each for
one type (passes 9, 200, 202v, 245, 283, 299, 412, 762, 767: the same
setLoc of the written return type, the same trim), and by
`copyLoc(rv, ts)` where the typespec happens to span the written type. The
helper now applies to every written return type at both writers (the method
writer and the pure prototype writer), takes the written type's file, and
skips the implicit type. The older laws are left as they are (they
give the same place); they could be dropped by a later refactor with byte
identity. With R11V874_RETVARWRITTEN_OFF the binary gives the implementer's
bytes (744 of 744 cell runs); with R11U874_VIFRETSPAN_OFF both arms are off.

The table, return type x writer: golden at the written type (Y; `-` no
place) and base / verified right (ok) or not (x), default view (the
elaborated view reads the same). w1 class method, w2 module function, w3
package function, w4 `extern` with body (listing and definition), w5 pure
virtual, w6 interface class, w7 `extern` without body (the stub), w8 DPI
import. `bcmt`, `vicmt` (a block comment after the type), `mac`, `macv`
(a macro gives the type or `virtual`): golden spans the type without the
comment and the macro's expansion; the N of the script is its own naive
range. x/x: the variable's KIND differs from golden's (an inline enum or
struct: logic_var in golden; `pk::C #(8)::t`; a typedef of a virtual
interface: ref_var in golden): only the place is this law's, and it moves to
golden's place.

| type | w1 | w2 | w3 | w4 | w5 | w6 | w7 | w8 |
|---|---|---|---|---|---|---|---|---|
| bcmt `logic [7:0] /*c*/` | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| bit2 `bit [1:0][3:0]` | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | (slang rejects) |
| chandle | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | Y ok/ok |
| class `K` | Y ok/ok | Y ok/ok | | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| `Kp #(8)` | Y ok/ok | Y ok/ok | | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| inline enum | Y x/x | Y x/x | Y x/x | Y ok/ok | Y x/x | Y x/x | Y x/x | |
| event | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| `[3:0]` | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| int | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | Y ok/ok |
| `logic [7:0] // c` + newline | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| `logic signed` | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | Y ok/ok |
| `logic [7:0]` | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | (slang rejects) |
| macro type | Y ok/ok | Y ok/ok | | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| macro `virtual` | Y x/ok | Y x/ok | | Y x/ok | Y x/ok | Y x/ok | Y x/ok | |
| no type | - ok/ok | - ok/ok | - ok/ok | - ok/ok | - x/x | - x/x | - x/ok | - x/x |
| `pk::C #(8)::t` | Y x/x | Y x/x | Y x/x | Y x/x | Y x/x | Y x/x | Y x/x | |
| `pk::t` | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| `signed` | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| string | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | Y ok/ok |
| inline struct | Y x/x | Y x/x | Y x/x | (slang rejects) | Y x/x | Y x/x | Y x/x | |
| `type(gx)` | Y ok/ok | Y ok/ok | | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| unpacked-array typedef | Y ok/ok | Y ok/ok | | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| typedef `ut` | Y ok/ok | Y ok/ok | | Y ok/ok | Y ok/ok | Y ok/ok | Y x/ok | |
| `virtual I` | Y x/ok | Y x/ok | | Y x/ok | Y x/ok | Y x/ok | Y x/ok | |
| `virtual I /*c*/` | Y x/ok | Y x/ok | | Y x/ok | Y x/ok | Y x/ok | Y x/ok | |
| typedef of `virtual I` (c10) | Y x/x | Y x/x | | Y x/x | Y x/x | Y x/x | Y x/x | |
| `virtual interface I` | Y x/ok | Y x/ok | | Y x/ok | Y x/ok | Y x/ok | Y x/ok | |
| `virtual I.mp` | Y x/ok | Y x/ok | | Y x/ok | Y x/ok | Y x/ok | Y x/ok | |
| `virtual I #(8)` | Y x/ok | Y x/ok | | Y x/ok | Y x/ok | Y x/ok | Y x/ok | |
| void | - ok/ok | - ok/ok | - ok/ok | - ok/ok | - ok/ok | - ok/ok | - ok/ok | - ok/ok |

Grid R3 (golden at the written type in every cell): a class type parameter
`T` and `c::T` out of block, a module `parameter type`, `int unsigned`,
`bit signed [3:0]`, `logic unsigned [1:0][2:0]`, a typedef with packed
dimensions, real / time / reg / integer / shortreal / `byte unsigned`, a
class typedef in and out of block, an interface function, an enum typedef,
`pk::C #(8)`, a package struct typedef, functions in a generate-for and a
generate-if, two instances, a generic class in two specializations, a
typedef in an included file, a covergroup cross's `CrossQueueType`
function. The cells the fix moves beyond the implementer's (rebased against
verified): R2 pkct (w1-w4), vift (w1, w2, w4, w7), struct w5/w6: the
variable moves to golden's place, its kind stays golden's other kind; the
probe sample (one source in ten of the 31079 probe sources that declare a
function, two slices, and every case of the passes that place a return
variable: 9, 30, 46, 70, 156, 166, 175, 177, 200, 202, 237, 245, 277, 279,
283, 298, 299, 412, 414, 424, 529, 535, 595, 747, 751, 760, 762, 767, both
views): r11u412repro OR/or05 STRICT_NOTEQUAL line -> EQUAL (a module
typedef return), v11u621repro R/td_retneg -> EQUAL, and the return variable
moves to golden's place in v11u700repro F/f08_two_inst, v11u705repro
h01 (golden's location where the base wrote none), v11u729repro j03,
r11u595repro S/s04_unit_vc, v11u705repro r/r18 (cells that stay open on
other objects). No cell moved away.

## The three writers of a method from a prototype

Golden's class-body listing of the same signature (`virtual function int
f(int a, output bit [1:0] b, input int d = 3)`; a `protected` task with a
`ref` argument), cells P:

| form | span | vpiMethod | vpiAccessType | vpiVisibility | vpiVirtual | vpiDPIPure | return | io_decls | base / verified |
|---|---|---|---|---|---|---|---|---|---|
| pure virtual (p1, p4) | `pure virtual` keywords (fn 2:3-2:15; task through the prototype) | 1 | none | as written | 1 | 1 | int_var at the type | 3, as written | ok / ok |
| `extern` with its body (p2, p5) | `extern` keyword 2:3-2:9 | 1 | 2 | as written | 1 | none | int_var at the type | 3 | ok / ok |
| `extern` without a body (p3, p6) | the same as with its body | 1 | 2 | as written | 1 | none | the same | the same | dropped / ok |

The two `extern` forms are one answer and one writer (the stub runs the
`protoOf` arm of the method writer); the pure form differs in vpiDPIPure,
vpiAccessType and the span, and keeps its own writer. Not written twice.

## The symbols the law makes (stub, return variable)

Every cell in both views, our exit status and the count of slang
diagnostics, base against verified: 372 cells, identical in all (351 exit
0, 17 exit 3, 4 exit 4); no signal, no death. Cells S (30): a call of the
bodiless method from the class, a derived class and a module (slang rejects
the call in all three, exit 3 before and after: the stub is never visible
to a lookup), a generic class in two specializations (one prototype per
specialization, one stub each; equal in both views) and unspecialized, a
nested class, a package class, a class in a module of two instances (the
definition view equal; the elaborated view STRICT_NOTEQUAL fullname as with
an inline method, t08b: the base's), default arguments naming a member and
an earlier argument, ref / const ref / output / inout, an undefined argument
type (slang rejects), `extern static protected task`, `extern function new`
with arguments under a base whose `new` needs them (slang rejects), `extern
constraint` (untouched, the base's bytes), a return of the own
parameterized class, a class typedef, an override with a body, the same
name in two classes, unpacked arguments, `typedef class`, `protected
virtual` and `local static`, a package class in two instances, a member
order mix, `implements` with a bodiless extern (slang rejects). 20 of 21
cells golden lists are equal after (19 in the elaborated view), none before.

## The base that does not bind (cells U)

| written base | golden | base | verified |
|---|---|---|---|
| a module name | no extends | extends | no extends (equal) |
| an interface name | no extends | extends | no extends (equal) |
| a type parameter of the ENCLOSING class | no extends | extends | no extends (equal) |
| `bar #(8)`, no such class | no extends | extends | no extends (equal) |
| a class of another module | no extends | extends | no extends (equal) |
| a class of a package declared after, not imported | no extends | extends | no extends (equal) |
| undeclared, with a `new` | no extends | extends | no extends (equal) |
| undeclared, base of a generic class | no extends | extends | no extends (equal) |
| `typedef int`, an interface class, `pk::bar` absent, a forward typedef never completed, `implements` undefined, `nopk::bar` | (slang rejects: exit 3 both) | | |
| `bar #(.Q(2))` (wrong parameter of an existing class) | extends | extends | extends (equal before and after) |
| `p::bar` declared later (in and out of `p`), `p::bar #(8)` later | binds | binds (slang resolves the scoped name) | the same bytes |
| `bar` / `bar #(8)` declared later in $unit, a package, a module | binds | extends unbound | the same bytes (the abstention; residue as b02) |
| own type parameter with an unbound default | its golden | the base's | the same bytes |
| inherited `foo()`, `this.x`, `super.x`, `o.x` from a module | keeps the call / reference | drops it | the extends goes, the dropped statement stays (residue as b08) |

`written` is the identifier alone for a parameterized base (`bar #(8)` reads
`bar`) and the whole text for a scoped one; a scoped base declared later is
resolved by slang itself, so the name lookup of the abstention is never the
only binding there.

## Residues

- The default value of an argument has no parent (golden: the io_decl) in
  every writer of the base (an inline method, a pure prototype, an extern
  with its body: T/t09b, t09c, t09); the stub writes it the same way
  (S/s09, s19: STRICT_EQUAL, the parent is not a compared field).
- The return variable's KIND for an inline enum or struct, `type(x)`,
  `pk::C #(8)::t` and a typedef of a virtual interface (R2 enum, struct,
  typeof, pkct, vift): the base's gap in every writer; the stub writes the
  same kind (R2 *_w7stub: golden's method listed, the variable of the
  other kind: the two cells whose key count rose, enum_w7stub and
  pkct_w7stub).
- A type parameter of the base class named in a derived class's prototype
  (S/s28, T/t28): unsupported_typespec in golden, bit_typespec ours, with
  a body too.
- A class in a module of two instances, elaborated view: the class's full
  name (S/s08, T/t08b), with an inline method too.
- A base declared after the class (U/u18, u20, u22) and the members it
  would give (U/u16, u16b, u16c, u25): as the implementer's b02 and b08.
- no type, pure (R2 none_w5pure): ours places the variable, golden does not.

## Item (e): CP0328 in the goldens

Surelog logs `[ERR:CP0328] Undefined base class` and `[ERROR] : 1` on every
undeclared-base cell and on the five K3 rows. The harness does not read the
error count: verify_golden.py (lines 1101-1116) takes any database Surelog
wrote as the golden and caches it as OK. So the goldens of the K3 rows and
cases are served and gated as any other.

## Prediction of the movers (written before the gate)

Written before the first gate:

- probe: the implementer's v11u413repro VA/va06 and v11u483repro VI/vi10
  (STRICT_NOTEQUAL col -> EQUAL); r11u412repro OR/or05 (STRICT_NOTEQUAL
  line -> EQUAL, the fix); the fresh cases of both passes (ONLY_FRESH);
  possibly a few more open probe rows the fix moves toward golden (the
  sample saw one in five hundred sources).
- surelog: the implementer's 14 Google rows (default mode); ClassExtendParam
  moves toward golden in both modes and stays open.
- uhdm2rtlil, svtests: no conversion predicted.

The first gate (the first verified binary, which also placed the implicit
type) read: probe regressions=1 (v11u257repro P/vp03_func_return_2d, the
implicit two-dimension return) conversions=5 (va06, vi10, or05 and, not
predicted, r11u112repro t/t08_int_td and v11u206repro D/d03: a module
typedef and a class-scope typedef return whose variable sat at the
typedef), only-fresh=118; deaths=4, all KNOWN; surelog regressions=0
conversions=14 (exactly the implementer's 14); uhdm2rtlil 0/0; svtests 0/0.
Its scan: besides the movers, ClassExtendParam (both modes, toward golden),
Verilator t_func_const.v (default: `function flist f_list_swap_2` moves
from the typedef 25:12 to golden's 117:13-117:18) and Zachjs
packed_array_shadow .v/.sv (both modes: the implicit `function [0:1][0:1]
ret`, the vp03 shape). Prediction for the second gate (the binary
delivered): probe regressions=0, conversions=5 (va06, vi10, or05, t08_int_td,
d03), only-fresh=120; surelog the same 14; uhdm2rtlil and svtests none; the
scan as the first without packed_array_shadow.

## Slips of the verifier

One build call started a background job with `cd <worktree> && ... &` and
ran the build wrapper after it in the same line: the `cd` stayed with the
background job, so the wrapper ran once in the main checkout. Its `cmake
--build` compiled nothing (the main tree was current; three directory times
under its build/CMakeFiles changed, its binary and CMakeCache.txt did
not), and the binary copied from there was discarded; the build was then
repeated in the worktree. The first gate ran on a binary that also placed
the implicit type (its one regression, above); the delivered binary is the
second gate's.

## Gate (the verified binary, stages probe surelog uhdm2rtlil svtests)

Exit status 0.

| stage | line | movers |
|---|---|---|
| probe | regressions=0 conversions=5 changes=0 only-fresh=120 | va06, vi10 (the implementer's), or05, t08_int_td, d03 (the fix); 120 fresh cases of both passes |
| evidence | runs=145771 deaths=4 exit5=4 | the 4 KNOWN deaths in slang; none new |
| surelog | regressions=0 conversions=14 | the implementer's 14 Google rows, default mode |
| uhdm2rtlil | regressions=0 conversions=0 | none |
| svtests | regressions=0 conversions=0 | none |

As predicted. The golden cache served 18895 of 18896 runs; the one other is
the sv-tests row uvm-examples/uvm_tb_build_ss_tb, a TIMEOUT in the baseline
that the harness retries every sweep (not cached by design).

Content scan against the control of the head (2 jobs): content moved in
142 pairs: the gate's movers above, the 120 fresh cases, and three open
rows, each read against golden by object key:

| row | mode | keys only golden / only ours, base | verified | new keys | what moved |
|---|---|---|---|---|---|
| ClassExtendParam | default | 9 / 2 | 5 / 2 | 0 | `uvm_component::get_full_name` (a bodiless `extern virtual function string`) listed, its string_var and typespecs: golden's |
| ClassExtendParam | testflags | 10 / 2 | 5 / 2 | 0 | the same |
| Verilator t_func_const.v | default | 10 / 7 | 9 / 6 | 0 | `function flist f_list_swap_2`'s ref_var from the typedef 25:12-25:24 to golden's 117:13-117:18 |

ClassExtendParam stays open on the implementer's K4a (the class_typespec
`uvm_sequence_item` of a type parameter's default, ours two
logic_typespecs) and K4b (the `uvm_report_warning(m_sequencer.get_full_name())`
call: func_call, hier_path, ref_obj, method_func_call); our exit status is
4 before and after. r11u123canon t07 and sv-tests tnoc read
RAW_STRICT_EQUAL (the known noise). No uhdm2rtlil row moved. The UVM rows
that keep a database moved only where they are the 14 targets; every UVM
row that is equal stayed equal.

## Landing check (master, land-change 1a)

The verified patch on the head that holds pass 872, with pass 873 under
it; the base binary is that state's, both views, the collection on. The
patch applied with no conflict and the three sources hold exactly the
verifier's delta.

Held-out cells of the master (`landing/z01` to `z04`, written before the
verified patch was read): a package class with four `extern` prototypes
without a body (a function with a default argument, a task with an
output, a static function, a protected virtual function) beside a method
with a body (z01); a class that extends a name no file declares, with a
constructor and a method, used as a property of another class (z02);
three functions that return `virtual ifc`, `virtual interface ifc` and
`virtual ifc.mp` (z03); a generic class with a bodiless `extern` function
of its type parameter and a bodiless `extern` constructor, specialized
once (z04). z01, z02 and z04 are not equal on the base, z03 reads
STRICT_NOTEQUAL (col) on the base; all four are STRICT_EQUAL on the
patched binary in both views.

Deaths: the patched binary was run on every source of the pass's four
directories (172 sources) in both views: no signal and no exit 5.

Held cells (the landing cells of the earlier passes, 312 a view): 311
write the same bytes before and after in each view; the other one is
`v11u844repro/landing/z04` (no database on either binary: Surelog dies
on it in the elaborated view).

Own cells (168 a view): the 120 gated cases are STRICT_EQUAL after in
both views (21 before). Of the 48 evidence cells 10 are STRICT_EQUAL
before and after (9 in the elaborated view), one goes from not equal to
STRICT_EQUAL (STRICT_NOTEQUAL in the elaborated view), 31 stay not
equal and on 6 slang rejects the source. By object keys 224 cell views
are nearer golden and 96 the same.

Two evidence cells are further from golden by keys in both views, and
they are the verifier's named residue: `R/enum_w7stub` (`extern function
enum {EA, EB} f7();`, 7 keys apart before, 9 after) and `R/pkct_w7stub`
(`extern function pk::C #(8)::t f7();`, 3 before, 5 after). The base
lists nothing for the bodiless prototype, where golden lists the
function; the patched binary lists it, and its return variable has the
kind every writer of a method WITH a body gives such a type today (an
enum_var and a class_var where golden has a logic_var): the new listing
shows a difference the base has at every other method of that return
type. No gated case and no suite row is further (the verifier's scan).
The other cells that hold a key neither golden nor the base has (22
cell views) are the same residue at other return types, a default
argument's expression without a parent, and `z04`'s type parameter
typespec, whose parent differs (the parent is not part of equal).

### The landing gate

One gate for passes 873 and 874, on the binary that holds both, all five
stages, exit 0:

    probe       regressions=0 conversions=7 changes=0 only-fresh=317 only-committed=0
    evidence    runs=146327 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=28 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Fourteen of the 28 conversions of the Surelog stage are this pass's, the
verifier's fourteen lines; the others and the two of the uhdm2rtlil
stage are pass 873's. Five of the seven probe conversions are this
pass's (r11u112repro t08_int_td, r11u412repro or05, v11u206repro d03,
v11u413repro va06, v11u483repro vi10), and 120 of the 317 fresh probe
cases (59 of the implementer, 61 of the verifier), all EQUAL. Content
scan against the control sweep of the head: 358 databases moved, the
142 of this pass's verifier's scan and the 216 of pass 873's, and none
else; this pass's are the 120 fresh cases, the five probe conversions,
the fourteen converted rows, and toward golden ClassExtendParam in both
modes and Verilator t_func_const.v.
