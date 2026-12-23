# Pass 753 (r11u753): the UVM chain after pass 751

Base: the pushed head plus pass 751 rounds one and two (a local base commit,
never pushed). Every "base" below is that binary. The measure is the
comparators' chain on the UVM rows (first divergence, minimal cell on the
base, golden pairs, scratch build that removes it, next); the key distance
is a guard only. No Surelog run on a UVM row; every cell's golden comes from
the cache. Every cell was run in four modes (without and with the builtin
package, parse and elaborated listing) with `--parent` checks; every exit
status read zero.

No independent verifier ran on this pass yet; the master assigns one.

Round two (the section "Round two" at the end) moved the pass onto the
pushed head plus pass 750 (base binary: that head's build) and added three
laws. The round-one sections below are kept as measured then.

## The laws

| Law | Switch | Cases |
|---|---|---|
| § mixedDimLocalOneArrayVar753 | `R11U753_MIXEDDIM_OFF` | tests/probe/r11u753repro/cases/L |
| § assocIndexTsLastDim753 | `R11U753_ASSOCLASTIDX_OFF` | tests/probe/r11u753repro/cases/X |
| § stmtScopeArrTdListed753 | `R11U753_BLKARRTD_OFF` | tests/probe/r11u753repro/cases/T |
| § stmtScopeTdCastUnsupported753 | `R11U753_BLKTDCAST_OFF` | tests/probe/r11u753repro/cases/C |
| § tdArrFormalUseCopy753 (round two) | `R11U753_TDARRFORMAL_OFF` | tests/probe/r11u753repro/cases/F, E, G |
| § stmtScopeArrTdLocalRefVar753 (round two) | `R11U753_BLKARRTDLOCAL_OFF` | tests/probe/r11u753repro/cases/S, T/t20 |
| § oobClsTdArrPropLoopVarShares753 (round two) | `R11U753_FEPROPTD_OFF` | tests/probe/r11u753repro/cases/V, E/e02 |

With the four switches set, the 73 cells of the grids read byte-identical to
the base. In round two, `R11U753_OFF=1` on the final binary gives the base
binary's bytes on all 134 cells (round one's, the master's two held-out
cells and round two's grids), in all four modes.

### § mixedDimLocalOneArrayVar753 (src/TaskFuncEmit.cpp)

A block-item local whose declarator writes two or more unpacked dimensions,
at least one of them a queue or a dynamic dimension (or associative
dimensions mixed with fixed ones), is ONE array_var. Its one array_typespec
carries a range per written dimension in written order, each in the form of
its own kind:

- `[string]`: the whole bracket, UINT:0 and the associative marker carrying the index typespec;
- `[$]`: the `$` token, UINT:0 and `$`;
- `[]`: the whole bracket, UINT:0 and `unsized`, both at the `[`;
- `[N]`: the literal, UINT:0 and N - 1.

It is spanned from the name through the last range. vpiArrayType is the LAST
dimension's kind, vpiIndexTypespec the last associative dimension's index.
The element typespec and the element variable are the base type's.

Ours wrote a logic_var, or an array_var with only the outermost range and a
logic_var or array_var element. The UVM head is uvm_reg_block::find_blocks'
`static uvm_reg_block find_blocks_cache[string][$];` (124 of the 156 UVM rows
and both BuildUVMPkg rows at round two's end).

The law abstains on:

- an index written as a name;
- `[*]`;
- a bounded queue;
- a fixed dimension other than a decimal literal;
- an element that is itself an unpacked array type.

The law is silent where the variable is not a block item. A module variable
and a package variable of these shapes (h4, h5) keep the base's bytes.

Second cause, named apart: a CLASS PROPERTY of these shapes is missing from
ours altogether (s08, h3: golden lists `int a1[string][$]` and the others
under the class, ours lists none of the queue-mixed ones). UVM declares no
such property, so it is off the chain.

### § assocIndexTsLastDim753 (src/TaskFuncEmit.cpp, the associative arm)

With two or more associative dimensions, golden's vpiIndexTypespec is the
LAST associative dimension's index:

- x01 `[int][string]`: string;
- x02 `[string][int]`: int;
- x03 `[string][byte]`: byte.

The earlier arm took the outermost. The later dimension re-points the one
ref, so the single-dimension shape keeps its bytes.

Residue: a dimension indexed by a NAME (l23, l24, l25). Golden promotes it to
the associative form in the package function's own listing; ours keeps the
size model there, which is another cause. The index moves toward golden in
l24 and l25.

### § stmtScopeArrTdListed753 (src/TypeEmit.cpp, the factory of § 157)

The law stmtScopeTdListedOnEnclosingScope157 declined every typedef with written
unpacked dimensions. Golden lists it on the enclosing statement scope as ONE
array_typespec with these fields:

- named for the typedef, with no parent and no vpiInstance;
- spanned from the written element type through the `]`;
- one range in the declarator form of its kind;
- an associative marker whose ref_typespec carries the typedef's name as
  full name;
- no vpiIndexTypespec;
- an element ref_typespec full-named for the typedef, bound to the element
  typespec at the type.

The homes in the cases are a task's `begin`, a named begin, a task body, a
module `initial` and an in-body and an out-of-body class task. The UVM head
is `typedef bit bit_q_t[$];` in the `begin` of uvm_reg_map::do_bus_access
(both BuildUVMPkg rows after the first law).

The law abstains on:

- an element other than the forms pass 157 builds;
- an index written as a name;
- `[*]` and a bounded queue;
- a fixed dimension other than a literal, and a range;
- more than one dimension. In t16 `int m_t[string][$]` golden spans the
  typedef through the FIRST dimension only; the rest is unmeasured.

An enum or a struct typedef stays declined by pass 157 and declines its whole
scope (t04, t05, t19).

Residue t20: a variable declared with the begin's array typedef keeps
another difference (golden ref_var).

### § stmtScopeTdCastUnsupported753 (src/ExprEmit.cpp, the explicit cast arm)

A cast whose target is written as the bare NAME of a typedef declared in a
statement scope is golden's placeholder. It is an unsupported_typespec named
as written and spanned at the name. When there is a home package it carries
that package as vpiInstance:

- c01 package task: stamped;
- c05 out-of-body class task and c08 in-body class task: stamped;
- c09 function body: stamped;
- c06 module `initial`: no stamp.

This holds for a typedef of any form: c01 and c04 `bit q_t[$]`, c02 `int`,
c03 `logic [3:0]`. Ours bound the resolved type.

The law has the same two gates as blockLocalTdDeclIsRefVarUnsupported155's
declarations:

- the name must be unique in the design. In c10 a package declares the same
  name and golden resolves to it;
- the cast must not be in a program's procedural block (c11).

A package typedef keeps the resolved type (c07). The UVM head is
`bit_q_t'({<< {p}})` in uvm_reg_map::do_bus_access (both BuildUVMPkg rows
after the second law).

## The chain on the target rows

| after | BuildUVMPkg default | BuildUVMPkg testflags |
|---|---|---|
| base | find_blocks_cache (array_var) | find_blocks_cache |
| § mixedDimLocalOneArrayVar753 | do_bus_access begin (typedef bit_q_t missing) | same |
| § stmtScopeArrTdListed753 | unsupported_typespec bit_q_t (cast) | same |
| § stmtScopeTdCastUnsupported753 | array_typespec edges_t > ref_typespec (vpiTypedefAlias) | same |

## The next cause (named, not taken)

The cause is a subroutine formal typed by a CLASS typedef of an unpacked
dynamic, queue or associative array: `ref edges_t preds` with
`typedef bit edges_t[uvm_phase];` in uvm_phase.

Golden binds a use-site COPY of the typedef's array_typespec, spanned at the
written name (37545:45). The copy carries a vpiTypedefAlias ref_typespec to
the typedef, its ranges, and an element ref to a parented copy of the
element typespec, the shape of tdArrLocalBareVar529's local copy. Ours
binds the typedef's own object.

Minimal cell: tools/probe/r11u753repro/cases/E/e04 (`typedef bit
edges_t[$];`, an extern method's `ref edges_t preds`). Every dimension kind
(e03 to e07), the named index (e01, e02, e06) and an in-body method (e08)
alike; the base already differs on each.

## The table of the 156 UVM rows (uhdm-cmp first divergence)

No row reads EQUAL after any of the three laws. uvm/uvm_files follows the
group of 120 to 124 rows at every step.

| after | rows | first divergence |
|---|---|---|
| base | 124 | array_var find_blocks_cache |
| base | 31 | class_typespec uvm_resource (53:3) |
| base | 1 | package uvm_pkg (uvm_param_vif_config_db) |
| § mixedDimLocalOneArrayVar753 | 122 | begin of uvm_reg_map::do_bus_access |
| § mixedDimLocalOneArrayVar753 | 33 | class_typespec uvm_resource |
| § mixedDimLocalOneArrayVar753 | 1 | package uvm_pkg |
| § stmtScopeArrTdListed753 | 122 | unsupported_typespec bit_q_t (the cast) |
| § stmtScopeArrTdListed753 | 33 | class_typespec uvm_resource |
| § stmtScopeArrTdListed753 | 1 | package uvm_pkg |
| § stmtScopeTdCastUnsupported753 | 120 | ref_typespec edges_t (the formal copy) |
| § stmtScopeTdCastUnsupported753 | 35 | class_typespec uvm_resource |
| § stmtScopeTdCastUnsupported753 | 1 | package uvm_pkg |

The uvm_resource group grows as rows whose earlier divergence is removed
reach it. It is the parentless `class_typespec uvm_resource` (`T =
uvm_integral_t`) that types the hoisted macro locals `__tmp_rsrc__`. It is
not taken in this pass, so it is the second next cause.

Before the gate, single runs of the final binary read STRICT_EQUAL against
their cached goldens:

- SimpleUVM, both modes;
- Scoreboard, default;
- SeqDriver, both modes;
- MiniAmiq, both modes.

## Gate

One gate ran on the final binary (stages probe, surelog and svtests) and
exited 0.

- **probe:** regressions 0, conversions 3, changes 1, only-fresh 83.
  - The 47 cases of this pass and the 36 of pass 751 read EQUAL.
  - One conversion is new to this pass: r11u183dec/cases/a/c17 `bit m[e][ti]`
    (two associative dimensions indexed by names) reaches EQUAL by
    § assocIndexTsLastDim753. Golden's index there is the inner one too.
  - vo06, vo07 and vp06 are pass 751's.
- **surelog:** regressions 0, conversions 0, changes 0.
- **svtests:** regressions 0, conversions 0, changes 0.

## Content scan

The scan compares our databases against the control sweep of the pushed head
2220eacb1. 255 rows moved; round two's scan of pass 751 had 206. Three
groups are new against round two:

- **47 rows:** the cases of this pass (only-sweep).
- **r11u183dec/cases/a/c17:** the conversion above.
- **v11u252repro/cases/VL/vl03_two_dim:** an open probe case, NOT_EQUAL
  before and after. Its `static int values[$][$];` is now golden's array_var,
  and the key distance falls from 194 to 126. Its first divergence moves to
  the foreach loop variable `i`. Golden writes that variable as an array_var
  bound to the declaration's array_typespec; ours is an int_var. That is a
  residue: the law does not register its array_typespec for a foreach, and
  no golden of a foreach over a mixed-dimension local was measured.

Every other mover is one of round two's (the 156 UVM rows, BuildUVMPkg, the
probe rows pass 751 moved).

## Round two

Base: the pushed head plus pass 750 as verified (pass 751 with its verifier's
four fixes included). Round one was applied on top unchanged.
`R11U753_OFF=1` gives the base binary's bytes on every cell, in four modes.
Every equal cell of round one stays STRICT_EQUAL in four modes.

### The two held-out findings

Neither surplus is written by a law of this pass. Each is an object the base
already writes in surplus, which the base's missing objects hid in the
count.

- **a01** (locals with several unpacked dimensions). Parentless constants
  without a span: golden 8, base 8, patched 9.
  - Golden's 8 are 7 `INT:1` operands of the fixed dimensions' `N - 1`
    (`c [2][$]`, `h [3][2]` twice each, `loc [$][2]`) and one constant beside
    the module's import_typespec.
  - The base's 8 are 6 `INT:1` (it missed `loc`'s, its array was wrong) and
    two import constants.
  - Patched writes golden's 7 `INT:1` and the base's two import constants.
  - The surplus is the import's second constant. The minimal cell
    (`import pk::*; holder h;` in a module) reads golden 1, base 2,
    patched 2. With `--parent`, a01's only difference left is that
    import_typespec's parent, the base's difference in that cell too.
- **a02** (typedefs in statement scopes, casts to them). Range constants
  without a span: golden 5, base 4, patched 9.
  - Golden's 5 are the left bounds of the listed typedefs `bit_q_t`,
    `four_t`, `iq_t` and `pq_t` (twice). The fixed `[4]` and the vector
    `byte_t` add none; `byte_t` has no unpacked dimension and no law of this
    pass touches it.
  - The base's 4 belong to the unnamed array_typespecs of the locals `q`,
    `q`, `q` and `x` (the base's array_var pairs).
  - Round one added golden's 5 and kept the base's 4.
  - The parentless constant (golden 2, base 2, patched 3) is the same import
    surplus as a01's, beside the `four_t` `INT:1` golden also writes.
  - The base's 4 are the first divergence of a02. Golden writes these locals
    as `ref_var` bound to an `unsupported_typespec` named as written, the
    scalar statement-scope rule. That is § stmtScopeArrTdLocalRefVar753
    below. After it, patched writes exactly golden's 5 and a02 reads, like
    a01, equal but for the base's import_typespec parent, in four modes.

### § tdArrFormalUseCopy753 (src/TaskFuncEmit.cpp, the formal's typespec)

A formal written with the bare name of an unpacked-array typedef (queue,
dynamic, fixed, associative) binds a per-use copy of the typedef's
array_typespec, in two cases:

- the typedef is declared in the subroutine's own class;
- the typedef is declared in a package.

It is the clone tdArrLocalBareVar529 gives a local, spanned at the written
name. Golden:

| cells | what they cover |
|---|---|
| f01-f05 | ref, input and output formals; function and task; the in-body method and an out-of-body prototype |
| f06, f11, f13 | a package typedef in a class method, in a package function and in an out-of-body definition |
| f10, f14, E e01-e08 | every dimension kind |
| G g1 | a keyword element in a parameterized class |

The copy owns its fixed dimension's `INT:1` operand, parented at the copy's
operation, while the listing's stays unparented (f14). The law abstains where
golden binds the typedef itself:

- the formal of an out-of-body DEFINITION typed by a class typedef (the
  definition is compiled outside the class; f01-f03);
- a typedef inherited from a base class (f07);
- a return type (f08);
- a typedef whose element is written as a name, a typedef or a type
  parameter (g2, g3, g5, and the UVM uvm_spell_chkr::check's
  `ref tab_t strtab` with `typedef T tab_t[string]`). The first final build
  lacked this clause and turned SimpleUVM, Scoreboard, SeqDriver and
  MiniAmiq STRICT_NOTEQUAL; the clause was measured on g1/g2/g3/g5 and the
  rows read STRICT_EQUAL again.

Residues:

- f09, f16: a fixed class typedef's listing writes its `INT:1` with a
  parent where golden has none. This is the base's, with no formal at all.
- f12: an in-body local of a class array typedef (pass 166's split).

### § stmtScopeArrTdLocalRefVar753 (src/TaskFuncEmit.cpp, both local sites)

A local written with the bare name of a statement-scope typedef whose target
is an unpacked array is compileVariable's last arm, exactly like the scalar
one: a `ref_var` bound to an `unsupported_typespec` named and spanned as
written, stamped like the scalar one.

- Golden s01-s06 and s10 cover:
  - an in-body task;
  - an out-of-body task (package stamp);
  - a package function's named begin;
  - a module initial (no stamp);
  - a module function;
  - fixed and associative targets.
- s09: a dimension written on the declarator keeps the array pair.
- Residue s08: a name also declared in a package, which golden binds to that
  typedef.

### § oobClsTdArrPropLoopVarShares753 (src/StmtEmit.cpp; bound in uhdm_main before the save)

A foreach over a class property declared with the bare name of a typedef of
its class whose target is a one-dimensional unpacked array, in a subroutine
whose body is compiled outside every class, makes the loop variable an
array_var. That subroutine is an out-of-body definition (own property or
another object's), another class's out-of-body method, or a package
function. The array_var shares the property's own array_typespec: the copy
the elaborated listing gives the property's variable (v07 showed it). It is
bound before the save because that copy exists only after elaboration.

- Golden v05, v07, v08, v10, v11 and v13: class, int and queue keys.
- The in-body twins resolve the index: v01, v02, v04, v12.
- A dimension written on the property resolves too: v09.
- The formal of an out-of-body definition takes the typedef itself, which
  is the formal's own object (v16).
- The law abstains for a dotted reference rooted at a class property read
  through `this`. Golden resolves the index there (v15, residue; uvm_phase::add's
  `m_end_node.m_successors[succ]`).
- Residue v14: a module function keeps the base's import_typespec
  difference and binds the class's first listing.

### The chain on BuildUVMPkg (both modes)

| after | first divergence |
|---|---|
| round one on the new base | ref_typespec edges_t (the formal copy, 37545) |
| § tdArrFormalUseCopy753 | uvm_phase::add `foreach (with_phase.m_predecessors[pred])`: array_var, ours class_var |
| § oobClsTdArrPropLoopVarShares753 | uvm_phase::add's second loop (`m_end_node.m_successors[succ]`), then, with the property-root abstention, uvm_phase::get_adjacent_predecessor_nodes |

### The next cause (named, not taken)

In uvm_phase::get_adjacent_predecessor_nodes, `foreach (predecessors[p])` runs
over the out-of-body LOCAL `edges_t predecessors;`. Golden:

- the foreach's array reference is an `unsupported_typespec (predecessors)`
  named after the variable;
- the loop variable is an array_var bound to the typedef's listing.

Ours writes an unnamed array_typespec and a class_var. Minimal cell:
tools/probe/r11u753repro/cases/V/v17_td_classkey_oob_local. The
class_typespec (uvm_resource) group stays the second next cause; its cells
(scratch U) did not reproduce it outside the macro's package context.

### The table of the 156 UVM rows, round two

No row reads EQUAL. The heads below are uhdm-cmp's first divergence.

| binary | rows | first divergence |
|---|---|---|
| round one on the new base | 120 | ref_typespec edges_t (the formal copy) |
| round one on the new base | 35 | class_typespec uvm_resource (53:3) |
| round one on the new base | 1 | package uvm_pkg |
| round two | 120 | unsupported_typespec predecessors (the next cause) |
| round two | 35 | class_typespec uvm_resource (53:3) |
| round two | 1 | package uvm_pkg |

Single runs of the final binary read STRICT_EQUAL before the gate:

- SimpleUVM, both modes;
- Scoreboard, default;
- SeqDriver, both modes;
- MiniAmiq, both modes.

### Gate, round two

One gate ran on the final binary (stages probe, surelog and svtests) and
exited 0. The local base's baselines predate the promotion of pass 750, so
that pass's rows show up as conversions and only-fresh rows; the control
sweep of the pushed head reads each of them EQUAL already.

- **probe:** `regressions=0 conversions=30 changes=2 only-fresh=332`.
  - r11u183dec/cases/a/c17 is the one conversion of this pass (round one).
    The other 29 conversions and both changes (g3_rhs98, v2_fenceface)
    match the control.
  - Only-fresh: the 92 cases of this pass, all EQUAL, plus 240 cases of
    pass 750.
- **surelog:** `regressions=0 conversions=2 changes=0`. The two conversions
  are Earlgrey_0_1 in both modes, pass 750's (EQUAL in the control).
- **svtests:** `regressions=0 conversions=0 changes=0`.

### Content scan, round two

The scan compares our databases against the control sweep of the pushed
head (with pass 750). 252 rows moved:

- the 92 cases of this pass (only-sweep);
- the 156 UVM rows (NOT_EQUAL before and after);
- BuildUVMPkg, both modes (NOT_EQUAL before and after);
- r11u183dec/cases/a/c17 (the round-one conversion);
- v11u252repro/cases/VL/vl03_two_dim (round one's residue).

Earlgrey_0_1 and pass 750's cases do not appear. SimpleUVM, Scoreboard,
SeqDriver and MiniAmiq do not appear either: their bytes are the control's.
The RAW_STRICT_EQUAL rows t07_nested_struct_dag16 and tnoc are in every
pass's scan; they are not movers.
