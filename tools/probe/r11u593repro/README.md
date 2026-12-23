# r11u593repro: Surelog v1.94 keeps a program's written continuous assignments (implementer pass 593)

Base f982d2cb5 (the pin move to Surelog / UHDM v1.94 and uhdm2rtlil v0.71.2,
plus the landing of pass 589). Matrix slang v12.2, Surelog / UHDM v1.94.
Direction in every diff: LHS / `-` / golden = Surelog v1.94; RHS / `+` =
ours. No independent verifier has run on this pass yet.

## Census head and clusters

Head: golden lists a `program` under the design that ours lacks (first
difference program / <null>, golden-only): 37 probe cases from older passes
that were EQUAL or STRICT_NOTEQUAL on v1.92, the Surelog-suite row
OneNetModPortGeneric (default, testflags) and the sv-tests row
generated/hdlconv_std2017/hdlconvertor_std2017_p745.sv. Pass 589 decoded
cluster C ("a program keeps its continuous assignments", its grid
tools/probe/r11u589repro/cases/PC) and closed the port half of the same
Surelog commit.

| cluster | Surelog v1.94 change | this pass |
|---|---|---|
| C | c4ff9fc6cd "Type program ports and keep a program's continuous assignments", second half | closed by § progKeepsContAssigns593 (residues below) |
| G | 1ad92b5d21 "Bind a generic interface port to the interface each instance connects" (OneNetModPortGeneric; probe r11u176repro PG g05 g06 g07 g12, r11u185verify PG/p02, v11u176repro GV/v12) | NOT started: no time left in this pass for a second proven law; pass 589's README names its shape |

## Law: § progKeepsContAssigns593 (switch R11U593_PROGCA_OFF; R11U593_OFF drops the pass)

Decode. v1.94 `CompileProgram::collectObjects_`
(third_party/Surelog/src/DesignCompile/CompileProgram.cpp:234-249) pushes every
`cont_assign` that `compileContinuousAssignment` returns onto
`m_program->getContAssigns()` (v1.92 dropped them). `writeProgram`
(UhdmWriter.cpp:1868) and `writeElabProgram` (:2017) both list THAT vector and
re-parent each element to the object they write; the vector never goes
through `writeCont_assign` (UhdmWriter.cpp:2101, a netlist's assignments
only), so nothing reduces or re-types it. The net-declaration assignment is
still a netlist cell the program writers never drain: golden v1.94 lists no
cell for `wire w = e;` in a program (PN n01, n02, 589's PC c04).

The rule golden v1.94 shows (grid below):

- a written `assign` of a program, and the `assign` of every generate block of
  a program (taken arm or not, one copy of a loop body, the walk
  § caProgramGenFlattens93 / § caProgramGenFlattensEveryKind95 already
  transcribe for nets and processes), is listed in the program's own
  cont_assign vector, in source order;
- an uninstantiated program (and a program reached only by `bind`, which
  Surelog does not elaborate) lists it in its definition, every reference
  unbound and named after the definition (`work@prg.i`);
- an instantiated program's definition and every instance list ONE set of
  objects, compiled at the instance FIRST in source order (its nets bind the
  references) and re-stamped by every later instance, the LAST in source
  order naming and parenting it (the rule § progDefKeepsLastInstProcs283
  states for the processes: ref_obj work@top.u2.i with actual
  work@top.u1.i);
- the objects are the definition's compile: no parameter read folds in the
  elaborated view (PR r10), no call is evaluated (no formal typespec on a
  call actual, PR r08), no left-side typespec on a whole-side system call
  (PR r09); a cast keeps its typespec (PR r20). A module or an interface does
  each of these differently (twins under tools/probe/r11u593repro/cases/PB).

Implementation (src/ModuleEmit.cpp, `emitContAssigns`, at the gate of
§ caProgramHomeNoCells92; state in src/law/LawState.h, pass 593):

- the definition view of an instantiated program writes nothing (deferred);
  the definition view of an uninstantiated or bind-only program emits as
  before 92 under `suppressRefActual` (unbound references);
- the elaborated view of the FIRST instance in source order (the
  `buildProgSrcIdx283v` walk, bind instances left out) emits the set with
  `topView=false` over the instance's nets (no definition sharing, no
  `lhsSyms` un-parenting) and, on leaving, lists the same vector on the
  definition and on any instance emitted earlier (`progCa593().pending`);
  every later instance lists it and, when later in source order, renames it
  with OwnedRename283 plus OwnedRename593 (the selects 283's renamer does not
  visit) and re-parents it;
- generate-block assignments (`programGenBlocks95`) join `caOrder`, sorted by
  source location once something joined;
- `progCaNoReduce593()` is raised while a program's assignments are built: the
  call-argument formal stamp (src/ExprEmit.cpp, `stampCond48`) and the
  system-call left-side stamp (writeCont_assign's, src/ModuleEmit.cpp) do not
  fire.

With R11U593_PROGCA_OFF (or R11U593_OFF) the output is the pristine binary's,
byte for byte (measured: 155 cases, the grid and the 37 targets, `cmp` of the
.uhdm files).

### Older law taken over

§ caProgramHomeNoCells92 LAW A (R11U92_PROGCELL_OFF) wrote no cont_assign for
any program home, what v1.92 wrote. Under R11U593_PROGCA_OFF on, the program
home's WRITTEN assignments take its cell over; its net-declaration half stands
(golden v1.94 still lists none). The pair that shows the old behaviour gone:
tests/probe/r11u593repro/cases/PR/r02_net_u (a written assign: golden lists
it) against tests/probe/r11u593repro/cases/PN/n01_nda_and_assign_u (the same
net with a declaration assignment: golden lists only the written one). The
older law's code and switch are untouched.

### Clauses (also tools/probe/r11u593repro/CLAUSES)

Cases of tests/probe/r11u593repro read STRICT_EQUAL on the pass binary;
module / interface twins (golden's other side of a pair, untouched by the law)
and residues are under tools/probe/r11u593repro/cases.

| | clause | pair / residue |
|---|---|---|
| B | a written `assign` is listed; a net declaration assignment is not | PR/r02_net_u, PN/n01_nda_and_assign_u |
| B | an uninstantiated program: definition listing, references unbound; an instantiated one binds | PI/i01_none, PI/i02_one |
| B | a bind instance is not elaborated: a bind-only program reads as uninstantiated | PI/i23_bind (tools), PI/i02_one |
| B | ONE set for the definition and every instance; a module keeps a copy per instance | PI/i03_two, PB/m03_two (tools) |
| B | compiled at the FIRST instance in source order, held by the LAST, whatever the emission order | PI/i09_gen_then_direct, PI/i22_direct_then_gen |
| B | the re-stamp renames the selects too | PI/i25_select_two, PR/r06_select_i |
| B | the definition's compile: a parameter read is not folded (a module's elaborated assignment folds) | PR/r10_param_i, PB/m_r10_param_i (tools) |
| B | no call evaluated: no formal typespec on an actual (a module stamps) | PR/r08_func_u, PB/m_r08_func_u (tools) |
| B | no writeCont_assign stamp on a whole-side system call (a module stamps) | PR/r09_sysfunc_u, PB/m_r09_sysfunc_u (tools) |
| B | a generate block's `assign` is listed flat in the program (a module lists it in its generate scope) | PG/g01_genif_i, PB/m_g01_genif_i (tools) |
| B | the untaken arm's `assign` is listed flat too (a module definition keeps it under its generate statement) | PG/g08_if_false_u, PB/m_g08_if_false_u (tools) |
| B | generate and body assignments in source order | PG/g06_body_and_gen_u, PG/g06r_gen_after_u |
| A | a folded wildcard-imported package parameter: golden's constant is parented at the package param_assign, its ref_typespec named after the DEFINITION (`work@p`); ours names it after the instance (STRICT fullname) | PT/t01_pkgparam_sel_i, PT/t05_pkgparam_rhs_i (and t02; target v11u256repro B/vb17_program) |
| A | a program declared inside a module: Surelog writes a module_inst `work@top::prg` (pre-existing first difference) | PI/i17_nested_in_module |
| A | an instance array of programs: ours writes a module_array golden lacks (pre-existing first difference; the assignment itself matches) | PI/i07_array |
| A | a bind instance: ours elaborates it, golden does not (pre-existing first difference; the definition's listing matches) | PI/i23_bind, PI/i24_bind_and_direct |

Not a clause of this law: PB/f01_uninst (an uninstantiated INTERFACE lists
its assignment with unbound references; ours binds them) fails on the
pristine binary and on this one alike; it is the interface road.

## Grid (grid.sh; golden v1.94)

Axes: the right side's form (PR: port, internal net, variable, constant,
expression, select, concatenation, function call, system call, parameter,
localparam, conditional, bit / part select and concatenation / struct member
on the left, delay, strength, unary, cast, replication, a comma list), each
uninstantiated (`_u`) and instantiated once (`_i`); the instances (PI: none,
one, two, three, in two modules, a generate loop, an array, a module
instantiated twice, generate then direct and direct then generate, two tops,
parameter with and without override, no ports, nested in a module, a package
import, an initial beside, bind); where the assign stands (PG: generate if
named / unnamed, nested, for loop, generate region, body and generate in both
orders, case generate, untaken arm, if / else, one-iteration loop); a net
declaration assignment and a variable initializer beside (PN); package
parameter forms (PT); the module and interface twins (PB).

Pristine: 5 of 91 first-built cells read STRICT_EQUAL (the module twins),
every program cell CMP_FAIL. Pass binary: 118 cells, 109 STRICT_EQUAL, 4
STRICT_NOTEQUAL (PT t01 t02 t05: the package-parameter abstention; PB
m_r09_sysfunc_i: a module twin, pristine alike), 5 CMP_FAIL (PI i07 i17 i23
i24: pre-existing first differences named above; PB f01: the interface road).
Coverage: golden lists a written assignment in each of the 103 program cells;
the law reproduces the cell STRICT_EQUAL in 96; the other 7 are the named
abstentions (t01 t02 t05 differ in one name; i07 i17 i23 i24 in pre-existing
objects, their listing of the assignment reads as golden's).

## Targets (37 probe cases of cases593.txt)

Pass binary: 32 STRICT_EQUAL; 3 STRICT_NOTEQUAL as on v1.92 (r11u279repro
A/a29_program value, v11u192repro K/k11_program_owner value, v11u284repro
VA/va21_program_assign name: back to their v1.92 status); 1 STRICT_NOTEQUAL
(v11u256repro B/vb17_program, fullname: the package-parameter abstention,
EQUAL on v1.92); 1 CMP_FAIL (v11u408repro VI/vi08: an interface class's
`implements` in a program, first difference class_defn / vpiImplements, not
a cont_assign: another v1.94 change, not this cluster).

## Predicted and observed movers (pass binary, implementer's runs)

Predicted before the stage runs: the 32 target probe cases whose only
difference was the cluster (CONVERSION), the 4 target cases whose first
difference was the cluster and whose v1.92 status was STRICT_NOTEQUAL or
holds the package-parameter abstention (CHANGE to STRICT_NOTEQUAL), vi08
unmoved; no other probe case (every other case with a program and an
`assign` holds its assign in a module or was already equal); the
Surelog-suite test ProgramPortTypes (new in v1.94, both modes); the
uhdm2rtlil test program_as_top (both modes); the sv-tests row
generated/hdlconv_std2017/hdlconvertor_std2017_p745.sv (the only sv-tests
source with a program and an `assign` that has a row). OneNetModPortGeneric
does not move (cluster G).

Observed:

- probe stage (`tests/sweep.sh --corpus probe`): regressions=0
  conversions=32 changes=4 only-fresh=96 (this pass's cases), exactly the
  predicted set: 32 CONVERSION = the 32 targets above; CHANGE a29_program,
  k11_program_owner (value, as on v1.92), va21_program_assign (name, as on
  v1.92), vb17_program (fullname, the abstention), all NOT_EQUAL ->
  STRICT_NOTEQUAL.
- uhdm2rtlil stage, `--filter '^program_as_top$'` only: CONVERSION
  program_as_top default and testflags CMP_NOTEQUAL -> CMP_EQUAL,
  regressions=0.
- sv-tests stage, `--filter hdlconvertor_std2017_p745` only: CONVERSION
  DIFFERENT -> EQUAL, regressions=0.
- Surelog-suite stage (`tests/sweep.sh --corpus surelog`): regressions=0
  conversions=2 changes=0: CONVERSION ProgramPortTypes default and testflags
  CMP_NOTEQUAL -> CMP_EQUAL, as predicted. OneNetModPortGeneric stays
  CMP_NOTEQUAL (cluster G).
- Not run: the downstream stage, the full uhdm2rtlil and sv-tests stages
  (the law reaches no other row of them by the source scan above).
