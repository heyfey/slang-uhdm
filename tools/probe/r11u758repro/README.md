# Pass 758 (r11u758): the UVM chain after pass 753

Base: the pushed head plus pass 753 as verified (a local base commit, never
pushed; base binary = that tree's build). Every "base" below is that binary.
The measure is the comparators' chain on BuildUVMPkg (both gate modes) and
the 156 UVM sv-tests rows: first divergence, minimal cell, golden pairs,
scratch build, next. The key distance is a guard only. No Surelog run on a
UVM row; every row's golden comes from the cache.

Every cell ran in four modes (without and with the builtin package, parse
and elaborated listing), with `--parent` checks and every exit status read.
The class is instantiated in a module (a handle and `new`) in at least one
cell of each law (a02, a19, a22, a24, a26, b05, b10, c02, c08, d01).

No independent verifier has run on this pass yet; the master assigns one.

## The laws

| Law | Switch | Cases |
|---|---|---|
| § oobClsTdArrLocalForeach758 | `R11U758_FELOCALTD_OFF` (the bare spelling and all), `R11U758_FESCOPEDTD_OFF` (the class-scoped spelling) | tests/probe/r11u758repro/cases/A, D |
| § dottedLoopVarRootArrVarInt758 | `R11U758_DOTLVROOT_OFF` | tests/probe/r11u758repro/cases/B |
| § refVarDeclSkippedSelAssign758 | `R11U758_REFVARDECL_OFF` | tests/probe/r11u758repro/cases/C |

`R11U758_OFF=1` gives the base binary's bytes on all 65 cells of the grids
in all four modes. Each switch alone moves only its own cells (nobuiltin
parse mode):

- FELOCALTD: the A and D cells, the B cells whose root is the local's loop
  variable, and the C cells over a class-typedef local;
- FESCOPEDTD: a18, d01, d02, d06, d07;
- DOTLVROOT: b01, b02, b05, b08-b11;
- REFVARDECL: c01, c02, c04, c06-c08.

None of the three laws adds a step before the save. The third half of
§ oobClsTdArrLocalForeach758 lives in pass 753's pre-save binder
(oobPropLoopVarBind753, UhdmExporter.cpp). That binder rebinds loop
variables by name and object. This pass makes it skip a loop whose array
reference is the placeholder named for a different array. It reads the
foreach's array reference and writes nothing new.

### § oobClsTdArrLocalForeach758 (src/StmtEmit.cpp, foreach emission)

The law covers a foreach over a LOCAL in the class listing of an
out-of-body definition. The local is declared with a typedef of the class
(its own or a base class's) whose target is a one-dimensional unpacked
array. Golden:

- **Bare spelling** (`edges_t x;`). Surelog writes the local as a ref_var
  bound to the typedef's listing, as the base already does.
  - The array reference binds a placeholder named for the local at the
    reference, stamped with the package.
  - The loop variable is an array_var bound to the typedef's listing.
  - Cells: a01 (class key), a03 (string), a04 (int), a05 (queue),
    a06 (dynamic), a08 (initialized local), a09 (two loops), a15 (task),
    a17 (a base class's typedef), a19 (parameterized class), a24 (nested
    begin), a26 (class element), a27 (static local), a28 (static method).
- **Class-scoped spelling** (`o::edges_t e;`, `ph::edges_t x;`). Surelog
  writes the local as a class_var bound to the listing, which the base
  already does.
  - The reference binds that listing.
  - The loop variable is the same array_var.
  - Cells: a18, d01 (a class key with a select assignment), d02 (own
    class), d06 (queue).

The cause is Surelog's lateTypedefBinding. The out-of-body body is compiled
in the package, so the reference is a placeholder registered for late
binding. The late binder walks the block ancestors' Variables. It skips a
ref_var declaration (the placeholder stays) and finds a class_var (its
typespec is taken). The loop variable is getSimpleVarFromTypespec of the
declaration's typedef, an array_typespec without Index_typespec, so it is
an array_var.

The law abstains in these cases:

- **The formal** of the same definition (a21): it binds the io_decl's
  typespec, which is the base's.
- **No foreach** (a10-a12): the base's.
- **An in-body method** of a scoped spelling resolves already (d04).

The A lines are residues. Each differs at its declaration, which is the
base's difference:

- an in-body local (a13, a14);
- a package typedef's local (a16, a20);
- a two-dimensional typedef (a25);
- a class-scoped local in a package or module function (d03, d05);
- a fixed target keeps the base's parented listing `INT:1` (a07, d07).

The UVM sources:

- uvm_phase::get_adjacent_predecessor_nodes'
  `foreach (predecessors[p])` over `edges_t predecessors` (a29 is pass
  753's v17);
- uvm_phase_hopper::sync_phase's `foreach (edges[p])` over
  `uvm_phase::edges_t edges`.

### § dottedLoopVarRootArrVarInt758 (src/StmtEmit.cpp, the loop variable)

A dotted array reference rooted at an ENCLOSING loop variable that is an
array_var gives the int_var fallback as its loop variable. The same holds
when the root is the int_var fallback itself (b11, three levels).
decodeHierPath finds no class to look the member up in.

Golden cells:

- b01: the root is the local loop's variable;
- b02: the root is the property loop's (pass 753);
- b08: a typedef'd string-keyed member;
- b09: a queue member written on the declarator;
- b10: a task with the class instantiated;
- b05: the function with the class instantiated.

A root that is a class_var resolves:

- b04: a written `bit x[ph]`;
- b07: an in-body method;
- b06: a class handle.

The formal's loop (b03) was already the base's.

In the elaborated mode Surelog's log reports
`[ERR:UH0725] Unresolved hierarchical reference ""` on every cell of this
shape, b03 included (the base already matches there). The parse mode,
which is the evidence, is free of errors. This is a Surelog bug (see
below).

UVM: uvm_phase::get_adjacent_predecessor_nodes'
`foreach (p.m_predecessors[next_p])`.

### § refVarDeclSkippedSelAssign758 (src/StmtEmit.cpp, foreachSelfSelAssign19's walk)

lateTypedefBinding skips a declaration that is a ref_var. So the block that
declares such a local does not end the ancestor walk. A select assignment
of the local in that block, or in an outer one, clears the foreach
reference's typespec. Before this law, ours ended the walk at the
declaration.

Golden cells:

- c01: `x[this] = 1;` beside `edges_t x;`;
- c02: a task, with the loop inside a while;
- c04: a string key;
- c08: the loop in an inner begin;
- c06 and c07: the statement-scope typedef local of pass 753, in an
  out-of-body function and in a package function, which converts too.

The loop body's own assignment is no ancestor (c03). A whole assignment is
the bare spelling Surelog skips (c05).

UVM: uvm_phase::wait_for_self_and_siblings_to_drop's `siblings[this] = 1;`
before `foreach (siblings[sib])`.

## The boundary asked for (item 1)

Golden pairs, one property each:

- **Local against formal and property.** The formal (a21) binds the
  io_decl's typespec and was already equal. The property (pass 753's law)
  gets the array_var sharing the property's elaborated copy. The local gets
  the placeholder reference and an array_var on the listing (a01). One
  late binder explains all three: what the reference's late binding finds
  differs (an io_decl, an unresolved property name, a skipped ref_var).
- **Out-of-body against in-body.** In-body locals differ at the
  declaration already (a13, a14: base's), and in-body loops resolve.
- **Own class, base class, package, another class by scope.** Own and base
  class (a01, a17) follow the law. A package typedef's local (a16, a20)
  differs at its declaration, so it is not taken. Another class by scope
  (a18, d01) is the class_var half.
- **Key and target kinds.** Class, string and int keys, queue, dynamic and
  fixed targets are all the same rule. Fixed (a07) keeps the base's
  listing `INT:1` parent.
- **Other properties.** An initialized local (a08), two foreach loops over
  one local (a09), a task (a15) and a parameterized class (a19) are all the
  same rule. A plain indexed read and method calls with no foreach (a10,
  a11, a12) were equal on the base.
- **The neighbour stmtScopeArrTdLocalForeachUnres753v.** These are two
  rules with one producer. The statement-scope typedef never resolves, so
  its loop variable stays the placeholder ref_var. The class typedef is
  found by getSimpleVarFromTypespec, so its loop variable is the array_var.
  The reference half is the same, which is why
  § refVarDeclSkippedSelAssign758 moves both (c06, c07).

## The chain on BuildUVMPkg (both modes)

| after | first divergence |
|---|---|
| base | `unsupported_typespec (predecessors)` 38742:15 (get_adjacent_predecessor_nodes) |
| § oobClsTdArrLocalForeach758 (bare) | `int_var next_p` 38745:36 (golden), ours array_var |
| § dottedLoopVarRootArrVarInt758 | `ref_typespec siblings` 39649:13: golden has none (wait_for_self_and_siblings_to_drop) |
| § refVarDeclSkippedSelAssign758 | `array_var p` 41912:17 in uvm_phase_hopper::sync_phase (`uvm_phase::edges_t edges`), ours class_var |
| § oobClsTdArrLocalForeach758 (scoped) | `ref_typespec CONFIG_DEFAULT` 44210:28: golden binds `bit_typespec (config_mode_t)`, ours has none |

After every scratch build that touched class code, the four equal UVM rows
read STRICT_EQUAL:

- SimpleUVM, both modes;
- Scoreboard, default;
- SeqDriver, both modes;
- MiniAmiq, both modes.

## The table of the 156 UVM rows

No row reads EQUAL.

| binary | rows | first divergence |
|---|---|---|
| base (the verifier's table on the same bytes) | 120 | `unsupported_typespec (predecessors)` 1462:15 |
| base | 35 | `class_typespec (uvm_resource)` 53:3 |
| base | 1 | `package uvm_pkg` |
| final | 120 | `ref_typespec (uvm_component::CONFIG_DEFAULT)` (the next cause) |
| final | 35 | `class_typespec (uvm_resource)` 53:3 |
| final | 1 | `package uvm_pkg` |

## The next cause (named, not taken)

A class localparam typed by a class typedef, whose value is an enum
constant: `localparam config_mode_t CONFIG_DEFAULT = CONFIG_CHECK_NAMES;` in
uvm_component.

- **Golden:** the parameter's ref_typespec binds a copy of the typedef's
  bit_typespec parented at the parameter.
- **Ours:** the parameter has no typespec.
- **Minimal cell:** tools/probe/r11u758repro/cases/E/e01_cls_lp_td_enumval.
  uhdm-cmp's first divergence there is the same `ref_typespec (p::c::D)`.
- **Neighbours:**
  - e02 (a literal value): ours writes a typespec, other differences remain;
  - e04 (a package localparam): equal on the base;
  - e05 (a param typed by the class's enum typedef): the same missing
    typespec, and our class listing lacks the enum typedef there.

## The uvm_resource group (item 3)

The 35 rows diverge at the `class_typespec (uvm_resource)` 53:3 of the
macro local `uvm_resource#(TYPE) __tmp_rsrc__` (uvm_resource_defines.svh
line 53, expanded in uvm_component.svh's
`uvm_resource_builtin_int_read`). I read the row testbenches/uvm_monitor_env
against its cached golden, using our binary only.

- Golden spans every such class_typespec at the class name alone (53:3 to
  53:15).
- Ours ends after the parameter list (53:21, 53:30, 53:32, 53:33 by
  `TYPE`).
- Golden also holds more of these objects: 376 dump lines against our 240.
  uhdm-cmp's divergence is one golden has and we lack (`RHS: <null>`).

The cells use the macro text and the class shape, written out
(tools/probe/r11u758repro/cases/R). They do not come from halving the
row's file list. They reproduce the span half:

- r01: the macro;
- r02: the same local without a macro;
- r03: the uvm_component shape.

On each, golden's `class_typespec (res)` ends at the class name and ours
after `#(T)`. Each cell keeps the base's other differences first (the
hoisted locals' typespec parents, r03's `class_typespec (base)`), so no
cell isolates the missing object. No law is taken.

## Held-out neighbours

- **q01** (the master's cell of pass 753): only the m_all property's copy of
  `list_t` remains. That is a property of an array typedef whose element is
  written as a name: golden binds the listing, ours a copy. This is the
  base's, and the residue is kept under tools/probe/r11u758repro/cases/H.
- **v17** (pass 753's residue): STRICT_EQUAL in all four modes (copied as
  A/a29).

## Gate

One gate ran on the final binary (stages probe, surelog and svtests) and
exited 0. The local base's baselines do not hold pass 753's promotion.

- **probe:** `regressions=0 conversions=1 changes=0 only-fresh=318`.
  - The conversion is pass 753's r11u183dec/cases/a/c17.
  - The fresh rows are the 47 cases of this pass and pass 753's 271, all
    EQUAL.
- **surelog:** `regressions=0 conversions=0 changes=0`.
- **svtests:** `regressions=0 conversions=0 changes=0`.

These are the predicted movers.

## Content scan

The scan compares our databases against the control sweep of the head with
pass 753. 205 rows moved:

- the 47 cases of this pass (only-sweep);
- the 156 UVM sv-tests rows (NOT_EQUAL before and after);
- BuildUVMPkg in both modes (NOT_EQUAL before and after).

No other row moved. SimpleUVM, Scoreboard, SeqDriver and MiniAmiq keep the
control's bytes. The two RAW_STRICT_EQUAL rows (r11u123canon t07, tnoc) are
in every scan and are not movers.

## Surelog bugs found (drafts internal, not filed)

1. **The foreach loop variable over an associative array keyed by a class
   gets the array's own type.**
   - It is an array_var bound to the typedef, where LRM 1800-2017 12.7.3
     gives it the index type.
   - So in the elaborated mode a member select on it
     (`foreach (p.m_pred[q])`) is reported
     `[ERR:UH0725] Unresolved hierarchical reference ""`.
   - Cells: B/b01-b03, b05, b08-b11.
2. **A class-function body: `x.delete(i)` is rejected.**
   - On an in-body class FUNCTION's local of a class associative typedef,
     Surelog reports `[ERR:CP0332] Function "delete" is not defined for
     variable "x" of type edges_t`.
   - The first a13 used this. The task twin a14 and the out-of-body
     definitions are accepted.
   - LRM 7.9.2 (delete on an associative array).
   - The cell was rewritten to an assignment; the error-bearing form was
     not kept as evidence.
