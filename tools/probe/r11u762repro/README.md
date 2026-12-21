# Pass 762 (r11u762): the UVM chain after pass 759

Round 1 ran on head 6ca3a35c3 plus pass 759 as delivered. Round 2 runs on
head f7941e39d plus pass 763 as delivered (a local base commit, never
pushed): passes 760 and 763 landed or were delivered while round 1 worked,
and three of round 1's four laws overlapped pass 760. Every "base" below is
the round 2 base's build.

The measure is the comparators' chain on BuildUVMPkg (both gate modes) and
the 156 UVM sv-tests rows: first divergence, minimal cell, golden pairs,
scratch build, next. No Surelog run on a UVM row; every row's golden comes
from the cache. Every cell ran in four modes (without and with the builtin
package, parse and elaborated listing), with `--parent` checks and every exit
status read; Surelog's logs of every cell kept are free of `ERR:` and `SNT:`.

No independent verifier has run on this pass yet; the master assigns one.

## Round 2

### The laws now

| law | file | switch | standing |
|---|---|---|---|
| § oobClsRetEnumOperandFold762 | src/StmtEmit.cpp | `R11U762_OOBRETENUM_OFF` | round 1, unchanged |
| § inheritedTdRetRefVar762 | src/TaskFuncEmit.cpp | `R11U762_INHTDRET_OFF` | round 1 law 3, rewritten beside 760 |
| § hoistedLocalSpecAtName762 | src/ParamEmit.cpp | `R11U762_HOISTSPECNAME_OFF` | new |
| § impPkgCopySpecPair762 | src/ModuleEmit.cpp | `R11U762_IMPPKGSPEC_OFF` | new (cause 8) |
| § stmtCallArgEarlyBound762 | src/ExprEmit.cpp | `R11U762_STMTCALLARG_OFF` | new |
| § oobFormalClsTdListing762 | src/TaskFuncEmit.cpp | `R11U762_OOBFORMALTD_OFF` | new |
| § nestedForeachShadowFreshVar762 | src/StmtEmit.cpp | `R11U762_FOREACHSHADOW_OFF` | new |

`R11U762_OFF=1` switches every law off; on the law 1 binary it reproduced
the base's bytes on every cell in all four modes.

### Cut

- **clsPropTdCopy762** (round 1 law 2, no longer a law): every P cell except p08 and p21
  reads STRICT_EQUAL on the base (pass 760's property law covers it). Its
  cases left tests/probe; p08 (a class's string typedef) and p21 (a type
  parameter) stay residues of the base in tools/probe.
- **pureVirtRetAliasTwin762** (round 1 law 4, no longer a law): with law 3 alone, V v01,
  v02, v04, v05, v08 and Q q02 read STRICT_EQUAL. Pass 760's unparented copy
  is golden's object; no twin of this pass is needed and none is made. V v10
  (a type parameter) reads equal on the base and left tests/probe. The cells
  that law 3 makes equal now carry law 3.

Settled on golden: in the V cells the Return is a `ref_var` (law 3) AND its
typespec is the listing pass 760 binds, so "ref_var vs listing" is both, not
either; and "twin vs copy" is 760's copy. The V and Q cells law 3 makes
equal read STRICT_EQUAL on the final binary, so they hold no second copy;
the P cells were measured equal on the base and with law 3 and were not run
again after the cut.

### § inheritedTdRetRefVar762 on the new base

Take an in-body method, or a pure virtual prototype, whose return type is
the bare name of a typedef declared in a base class (any depth). Its Return
is a `ref_var` at the written type's span (trailing blanks trimmed); the
typespec binding is pass 760's. An `extern` prototype sits at its written
name; its out-of-body definition keeps the placeholder. A typedef of a class
abstains (R r20). Converts R r01 to r04, r06, r12 to r16, r18 (r05 in the
builtin modes), V v01, v02, v04 to v06, v08, Q q02, q04.

### § hoistedLocalSpecAtName762

The package listing copy of a hoisted out-of-body constructor local written
as a specialization `G #(...)` spans its class_typespec at the class name
token, like a package member's. S s08 converts in all four modes; an
importing module's copies (S s07) abstain: golden gives them the pair, the
module part is a residue.

### § impPkgCopySpecPair762 (cause 8)

An importing package's copy of such a hoisted class variable (UVM's
`uvm_resource#(T) __tmp_rsrc__`) takes pass 760's class_typespec pair
(`clsImpCopySpecPair760`) of the home listing, parented at the copy, with the
importing package as instance. With it, S s01 to s04, s06, s11 and 763's
N/n01 hold golden's class_typespecs. No cell converts: the next difference in
them is that golden also lists the out-of-body constructor `ap::comp::new` in
the importing package's task_funcs, with its nameless `tmp` typespecs under a
ref_typespec. Abstains: a package variable copy (S s05) and a specialization
without arguments (s10), whose 760 copies are parented elsewhere; a scoped
argument (s09). Nine UVM rows moved from the uvm_resource head to their own
user package (the task_func head above).

### § stmtCallArgEarlyBound762

A reference written as a whole argument of a subroutine call statement
(`f(a, x);`, `h.m(a, x);`) is compiled like a predicate
(`condPredEarlyBound81`): it binds before the package listing is built and
keeps the out-of-body formal. slang wraps the argument in
SimpleSequenceExpr / SimplePropertyExpr nodes; the walk skips them. Golden
pairs: B b01, b02, b05 to b08 (converted in the nobuiltin modes, equal
before in the builtin modes) against b03 (assignment), b09 (the call inside
an assignment), b10 (a return), which bind the hoisted package variable, and
b04 (no package variable of the name). A system call statement
(`$display(x);`, B b11) abstains: golden binds its argument late, to the
package variable; so do the tf-item locals of
tests/probe/r10uvm148repro g148_a_prod and g148_b_scope. BuildUVMPkg:
`set_local(rsrc)`.

### § oobFormalClsTdListing762

A formal of an out-of-body definition written `<A>::<td>`, A the method's
own class and `td` declared in A itself, binds the typedef's listing (pass
763's `clsScopedTdFormalReach763` gives the placeholder when `td` is
inherited). T t01 to t04 convert in all modes. Residues: another class's
scope (t05, t09), in-body formals and prototypes written with a class scope
(t06, t07, t10, t11, t12), an enum typedef (t08). BuildUVMPkg:
`uvm_lru_cache::m_update(uvm_lru_cache::node_type node)`.

### § nestedForeachShadowFreshVar762

In a class method compiled in the class body, a nested foreach whose loop
variable has the enclosing loop's name gets a fresh `ref_var` over its own
placeholder, as any unresolved loop variable; the enclosing one is restored
after the loop. Golden F f01 (the UVM shape `foreach (setting.used[i])`
inside `foreach (settings[i])`), f03 (int key), f04 (queue), f05 (another
local array), f06 (`foreach (m[i][j])` inside `foreach (m[i])`), f07 (a
handle's member), f08 (`this.`) against f02 (another name) and f10 (a module
function: golden re-lists the outer resolved variable). An out-of-body
method (f09) and a package function (f11) diverge earlier on the base and
stay residues; golden gives their unresolved view a fresh variable too.
BuildUVMPkg: `uvm_cmdline_set_verbosity::check`.

### The chain, round 2

| build | BuildUVMPkg (both modes) | cause |
|---|---|---|
| base | constant (the enum fold) | law 1 |
| law 1 | STRICT_NOTEQUAL endcol (uvm_resource class_typespec spans) | hoisted spec span |
| + law 3, hoisted span, cause 8 | STRICT_NOTEQUAL actual: `set_local(rsrc)` | statement call argument |
| + statement call, own-class formal | STRICT_NOTEQUAL type: `foreach (setting.used[i])` 50909:33 | foreach shadow |
| final | STRICT_NOTEQUAL file: class_typespec `uvm_phase` 37529:13 without file, then `edges_t` range | next |

The pass stops on the cause count (law 1 plus five causes). The next head
of 115 UVM rows is named by a minimal cell:
tools/probe/r11u762repro/cases/N/n05_unitcls_scoped_enum_call_arg (CMP_FAIL
in all four modes). In a `$unit` class method, a package-scoped enum
constant `p::SEV_INFO` written as a method call argument is a constant in
golden (`INT:0`, vpiSize 2, the enum's width) where ours writes the ref_obj.
It is `uvm_pkg::UVM_INFO` in `uvm_report_begin`
(uvm_message_defines.svh 134). The bare spelling (N n02, n04) reads equal.
In n04's first form golden also folds `p::NO_ACTION` in a comparison (size
64) and writes an unsupported_typespec for a local typed `p::ro`. N n03
(the uvm_phase `edges_t` shape alone) reads equal: BuildUVMPkg's file head
is not reproduced yet.

### Measured

The 156 UVM rows (first divergence of uhdm-cmp, or the strict field):

| head | base | final |
|---|---|---|
| constant 3426:48 (law 1) | 148 | 0 |
| constant 134:60 (`uvm_pkg::UVM_INFO`, n05) | 0 | 115 |
| class_typespec uvm_resource 53:3 | 5 | 10 |
| parameter UVM_ALL_ON 288:28 | 0 | 8 |
| ref_typespec work@packet_out / packet_in | 0 | 8 |
| a user package (the importer's task_func) | 0 | 9 |
| decompile | 2 | 3 |
| package uvm_pkg | 1 | 1 |
| CMP_EQUAL, STRICT_NOTEQUAL file | 0 | 2 |

The two strict rows are apb_protocol_monitor and uvm_files. No row reads
EQUAL. The table was taken on scratch build s5; the final binary differs
from it only by the system call abstention (byte-identical on every cell of
this pass but B b11, and on the 53 neighbour cells s5 moved).

Gate (probe, surelog, svtests) on the final binary, exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=102 (the 67
  cases of this pass and pass 763's 35);
- surelog: regressions=0 conversions=0 changes=2 (BuildUVMPkg, both modes,
  CMP_NOTEQUAL to STRICT_NOTEQUAL file);
- svtests: regressions=0 conversions=2 (apb_protocol_monitor and
  uvm_files, DIFFERENT to STRICT_NOTEQUAL; not equal, no promotion).

Neighbours (`--parent 3`, before the gate): a byte scan of the base against
the final binary over every probe case of passes 255, 257, 412, 595, 605,
609, 747, 753, 758, 759, 760 and 763 (r11u and v11u, tests/probe and
tools/probe) and of passes 34, 81 and 148 under every prefix found 53
moved cells, all in tools/probe. Against
golden with `--parent 3` none left a verdict: 14 converted in all four
modes (N n01, n03, n04, P p04, p10 to p12, R k10, S s01, s13, U u10, SP
sp01, sp10, VR vr05 of the 760 and 763 trees), three went CMP_FAIL to
STRICT_NOTEQUAL (763's T t21, t30, t35), and the rest kept the same first
divergence. In 760's residues
V v15 to v20, C c04, c23 and landing z01 the dump differs from golden in
more lines after the same first divergence (the importer copies of
§ impPkgCopySpecPair762 beside the earlier difference); in 763's K k04 the
class_typespecs now match golden's where the base's did not.

The F cases read STRICT_EQUAL for the gate but STRICT_NOTEQUAL parent
under `--parent 2`: the base leaves the class_typespec of a property typed
by a queue of its own class (`static sv settings[$]`) unparented where
golden parents it at the class_var (F f02 the same on the base; f06 has
no such property and is equal under `--parent 3`). These rows read STRICT_EQUAL after every scratch build: SimpleUVM,
SeqDriver, MiniAmiq, ApbSlave (both modes), Scoreboard (default).

## Round 1 (history)

### Item 1: the two rows at a design net (16.2 assert, 16.2 assume)

Their first divergence on round 1's base was `LHS: <null>` against our
`logic_net work@adder.c`: ours binds the foreach loop variable `c` in
`m_children[c]` of `uvm_component::m_set_full_name` (uvm_pkg.sv 46145) to
the design's net; golden leaves that ref_obj without vpiActual. It predates
passes 758 and 759. Not reached in round 2.

### § oobClsRetEnumOperandFold762

The class_defn's copy of an out-of-body method body is compiled with the
package's Reduce::Yes. A direct `return` of an operation there replaces every
operand that references an enum constant with a constant: the enum_const's
value (`UINT:<v>` vpiConstType 9, or `INT:<v>` vpiConstType 7 when
negative), size 64, the digits as decompile, no typespec, the reference's
span, the operation as parent. Both views do this. The name must resolve,
from the home package, to an enum typedef of a package, its own or an
imported one. Golden keeps the reference for an in-body method; an
assignment, an `if` condition, a task, a return inside `begin`; a scoped
`p::LOW`; an enum typedef of the class; an anonymous enum of a class member
or of a package variable. The law abstains when every operand is an enum
constant (golden folds the whole operation, e13).

On the round 2 base, law 1 converts E e01 to e06, e09, e10, e12, e14, e20,
e21, e23 to e27 in all modes, and moves 148 UVM rows and BuildUVMPkg off
`return (uvm_verbosity'(recording_detail) != UVM_NONE);`.

## Residues (tools/probe/r11u762repro/cases)

- E/e13 (constants only), e16, e17 (a package or module function), e18 (a
  class enum), e22 (a package's anonymous enum), e29 (a module's class).
- P/p08, R/r07, V/v03: a class's string typedef is not listed by the base.
- P/p21: a property typed by a type parameter (the base, unchanged).
- R/r05: a class enum in the nobuiltin modes. R/r09, R/r17: a local of an
  inherited typedef. V/v09: an override written `c::size_t`. Q/q01: the
  uvm_cache shape. Q/q05: a derived out-of-body local with initializer.
- S/s01 to s07, s09 to s12: cause 8's rest (the importer's task_func, the
  module copies, the scoped argument; s12 a package variable keyword
  argument, CMP_FAIL in the importing package).
- T/t05 to t12: see § oobFormalClsTdListing762.
- F/f09, F/f11: see § nestedForeachShadowFreshVar762.
- N/n05: the next cause.

## Slips

- Round 1: scratch builds s9 to s11 made the twin for a type parameter
  (caught by the pre-row check); a cell R r19 made Surelog report errors and
  was removed; the first gate's content scan showed 17 probe rows moved, the
  class-alias abstention (R r20) fixed it at the cost of a second gate.
- Round 2: my first summaries read the wrong awk field when a verdict held
  blanks (now sum.sh); I first compared S cells against the base's dump
  instead of the new one; F cells first called a class method by the
  package scope, which Surelog rejects (`UH0748`), and were rewritten to
  instantiate the class; the own-formal law first fired on another class's
  scope too and was restricted to the method's own class.
- Round 2, the gate: the statement call law first took system calls too.
  My pre-gate neighbour scan listed the probe directories of pass 148 as
  r11u148 / v11u148 and missed tests/probe/r10uvm148repro, so the first
  gate's probe stage read regressions=2 (g148_a_prod, g148_b_scope:
  STRICT_NOTEQUAL actual, a `$display` argument bound to the tf-item local
  instead of the package variable). I stopped that gate after the probe
  stage, added the system call abstention and cell B b11, scanned every
  probe directory of passes 34, 81, 148, 605 and 609 under every prefix
  (no byte moved against the base), and ran the gate again.

Source comments cite equal cases by their tests/probe path and residues by
their tools/probe path.
