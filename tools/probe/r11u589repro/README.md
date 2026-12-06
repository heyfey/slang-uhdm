# r11u589repro: golden types a program's definition ports and directionless integer-atom ports (implementer pass 589)

Base 333ef1500 (the commit that moved the pins to Surelog / UHDM v1.94 and
uhdm2rtlil v0.71.2). Matrix slang v12.2, Surelog / UHDM v1.94. Direction in
every diff: LHS / `-` / golden = Surelog v1.94; RHS / `+` = ours. No
independent verifier has run on this pass yet.

## Census head and clusters

Head: golden has a `ref_typespec` under a `port` that ours lacks (140 probe
cases from 67 older passes), and golden has a `program` under the design
that ours lacks (34 probe cases). Suite rows: InterfaceModPort, OneNetInterf,
OneNetModPort, OneNetModPortGeneric, OneNetRange (Surelog suite, default and
testflags, CMP_EQUAL on v1.92) and ansi_port_no_direction (uhdm2rtlil, new
in v0.71.2).

| cluster | Surelog v1.94 change | what golden writes now | this pass |
|---|---|---|---|
| P | c4ff9fc6cd "Type program ports and keep a program's continuous assignments", first half | a program DEFINITION port carries the vpiTypedef a module definition port carries | closed by § progDefPortTyped589 |
| D | 846972a829 "Type ANSI ports that omit the direction keyword" | a directionless ANSI port of an integer atom type carries vpiTypedef in both views | closed for the variable headers by § dirlessAtomPortTyped589; net headers named below |
| C | c4ff9fc6cd, second half | a program's written `assign` is kept: listed by the definition and by every instance (one shared object) | NOT started: decoded, grid PC kept, notes below |
| G | 1ad92b5d21 "Bind a generic interface port to the interface each instance connects" | the elaborated program (and module) with a generic `interface` port lists no port net, and the port's LowConn binds the connected interface | not this pass (the elaborated view; named below) |

## Law 1: § progDefPortTyped589 (switch R11U589_PROGPORTTS_OFF)

Decode. `UhdmWriter::writePorts` (third_party/Surelog/src/DesignCompile/
UhdmWriter.cpp:635-783) compiles a port's typespec only when it has a
component to scope the type in. v1.92's `writeProgram` passed none, so a
program's definition ports had no vpiTypedef; v1.94 passes the program
(`tcomp`, :643-647 and the call at :1824-1825). The call is the one the
module writer makes (:1464), with `Reduce::No`; the elaborated program's
ports come from the netlist (`writeElabProgram`, :1953) and were typed
before. So a program definition port is now typed exactly as a module
definition port, with what golden shows differs:

- the program definition's bounds stay symbolic even when the program is a
  design top (a module definition that is a top folds): `Reduce::No`, and
  no elaborated view of a program definition exists (PT/t12, t32 against
  MT/m12, m32);
- an interface port: interface_typespec (modport typespec under
  `ifc.mp`); a generic `interface` port: unsupported_typespec named and
  spanned by the port (the run head under § genericIfcPortRunSharedTs454,
  r11u185verify PG/p02); a modport array port: the module's array_typespec
  parented at the port, but the program lists no interface_array (PT/t25
  against MT/m25). The LowConn stays as the older program laws write it
  (§ progTypedPortLowConnUnlocated176: no port-type binding pass runs for a
  program).

Implementation. In `emitPorts` (src/ModuleEmit.cpp) the ordinary-port
branch no longer excludes a program definition: the program takes the
module definition's road through every module_inst gate of that branch
(`modDef589`: deferred override-gated bounds, the type-parameter default
typespec, the package-typedef top link, the unpacked-array wrap and its
struct element), with `nonTopDefP` forced true; a deferred port reference
is noted in `progPendingPortTs589()` (src/law/LawState.h) so that
`materializeDefNetTs` keeps its bounds symbolic too. The interface-port
branch of a program definition adds the ref_typespec it lacked;
`makeIfaceArrayPortTs` takes `listIfaceArray589=false` for a program.

Older laws this law takes over (on the cells golden v1.94 shows changed):
the comment "a def-view PROGRAM port of any kind carries no typespec"
(emitPorts, the ordinary-port gate) and "A `program` DEF port is bare"
(the interface-port branch). Both wrote what v1.92 wrote; with the switch
set they write it again, byte for byte.

## Law 2: § dirlessAtomPortTyped589 (switch R11U589_DIRLESSATOM_OFF)

Verifier's note (tools/probe/v11u589repro/README.md): golden types the
`logic` / `reg` / `bit` / implicit headers too (older laws already wrote
them), and `real`, `string`, `shortreal`, `realtime`, `event`, anonymous
enum and struct headers and the first ports of a list as well; the
integer-atom list and the position clause below were no boundaries. The
verified law is the general rule: every directionless ANSI variable header
is typed.

Decode. `CompileHelper::compileAnsiPortDeclaration`
(third_party/Surelog/src/DesignCompile/CompileHelper.cpp:2156-2190): a
header with no direction keyword was sent down the typed path only for
`reg` / `logic` / `bit` (§ ansiGroupedVecPortDirected514); v1.94 adds the
integer atom types (`integer`, `int`, `shortint`, `longint`, `byte`,
`time`), an implicit type with a range or signing, and the net type
keywords. Golden: the integer atom port carries the vpiTypedef of a directed
port in the definition and the elaborated view (DN d05-d10, d25, d26), while
`logic` / `reg` / `bit` and the implicit forms do not (d01-d04, d11-d14,
unchanged). Ours skipped the typedef for every directionless variable header
(`ansiDirectionlessVarPort`, the two port writers of src/ModuleEmit.cpp);
the law keeps it for an integer atom header (EmitHelpers.h
`dirlessAtomPortTyped589`, the header the port owns or continues) when a
direction keyword was written before it in the list.

## Clauses (the file CLAUSES holds them for the gate)

| law | kind | clause | evidence |
|---|---|---|---|
| progDefPortTyped589 | B | a PROGRAM definition port is typed, an INTERFACE definition port is not | PT/t04_logic_range / IT/i04_logic_range |
| progDefPortTyped589 | B | the program definition's bounds stay symbolic though it is a top; a top module definition folds | PT/t12_param_range / MT/m12_param_range |
| progDefPortTyped589 | B | typed interface port: program typed, interface definition not | PT/t18_iface_plain / IT/i18_iface_plain |
| progDefPortTyped589 | B | generic interface port: program typed (unsupported_typespec), interface definition not | PT/t20_iface_generic / IT/i20_iface_generic (both residues for cluster G; the typedef itself agrees) |
| progDefPortTyped589 | B | modport array port: array_typespec, no interface_array on the program; a module lists one | PT/t25_iface_array / MT/m25_iface_array |
| progDefPortTyped589 | A | plain typed array interface port (`ifc p [2]`) abstains | PT/t33_iface_array_plain (MT/m33 fails the same way on the module road) |
| dirlessAtomPortTyped589 | B | integer atom keyword typed, `logic` not | DN/d06_int / DN/d01_logic |
| dirlessAtomPortTyped589 | B | `integer` typed, `reg` not | DN/d05_integer / DN/d03_reg |
| dirlessAtomPortTyped589 | B | `byte` typed, `bit` not | DN/d09_byte / DN/d04_bit |
| dirlessAtomPortTyped589 | A | a direction keyword written before: the first ports of a list abstain (golden also types them, and moves the net) | DN/f05_integer, DN/f10_time |
| dirlessAtomPortTyped589 | A | net headers (`wire`, `tri`, `wand`, `wor`, `uwire`, `wire logic`) abstain (golden types port and net and sets vpiNetType) | DN/d15-d20, d23, f15-f19, f23 |
| dirlessAtomPortTyped589 | A | `real`, `string` abstain (golden types them) | DN/d21_real, DN/d22_string |

Paths: `tests/probe/r11u589repro/cases/...` for the cells that judge
EQUAL, `tools/probe/r11u589repro/cases/...` for the residues. Every pair
differs in the one keyword named and nothing else.

## Grid and coverage

`tools/probe/r11u589repro/grid.sh OUTDIR` runs every cell (converge +
strict comparator with `$SLANG_UHDM`). Axes: the port's data type form
(implicit, implicit range, signed implicit, logic, logic range, wire, int,
bit signed, unpacked, package struct, `$unit` typedef, enum typedef, type
parameter, type-parameter vector, parameter range with and without an
override, class, string / real, inout / tri), continuation ports,
directionless ports after a directed one and first, a default value, the
program instantiated or not, interface ports (plain, modport, generic,
modport array, plain array, generic array, a generic run); every program
cell has its module twin (MT) and the key ones an interface twin (IT).

| grid | cells | golden shows the behaviour | law reproduces it | cells STRICT_EQUAL | residues (first difference after the law) |
|---|---|---|---|---|---|
| PT (program) | 34 | 34 (every program definition port typed) | 33 (all but the abstaining t33) | 27 | t09, t30 (the program NET of a typedef-typed port: ours sets vpiNetType 1, golden none; on pristine too), t10 (the same, plus the `$unit` typedef's vpiInstance), t20, t34, t35 (cluster G: the elaborated program's port net / LowConn; the typedef agrees), t33 (abstains) |
| DN (directionless) | 41 | 26 typed cells (d05-d10, d15-d26, f05, f10, f15-f19, f23) | 9 (d05-d10, d24, d25, d26) | 23 | d24 (`int b, c`: the typedefs agree, golden lists `b`'s net elsewhere); f05, f10, d15-d23, f15-f19, f23 abstain |
| MT (module twins) | 33 | controls | m15 (an atom port in a module) converts; the rest byte-identical to pristine | 29 | m20, m34 (cluster G), m24 (an input default `4'd3` on the module road), m33 (plain array port) |
| IT (interface twins) | 4 | boundary (untyped definition ports) | byte-identical to pristine | 3 | i20 (cluster G) |
| PC (cluster C) | 9 | not this pass | c04 converts (a net declaration assignment: law 1 alone) | 1 | c01-c03, c05-c09: the program's `assign` (cluster C) |

Coverage: law 1 reproduces the typed definition port in 33 of the 34
program cells where golden shows it (t33 abstains); law 2 in 9 of the 26
directionless cells golden types (all integer-atom variable headers after a
direction; the 17 others are the named abstentions).

Switch identity: with `R11U589_OFF=1` every grid cell's database is the
pristine binary's, byte for byte; with the law on, the module and interface
control cells are byte-identical to pristine.

## Targets (174 probe cases of the census head, 12 suite rows)

The two laws convert the port cluster: of 140 cases, 126 read EQUAL and 8
return to the STRICT_NOTEQUAL they had on v1.92 (same field, same count:
r11u291repro TB/b15_program, v11u294repro VM/vm09_program, v11u565repro
VE/a29_prog_only and a01_prog_aa, r11u208verify IA/i07 and PP/p03,
v11u283repro VI/vi11_program_view, r11u459repro UD/ud19). Residues, grouped
by their first difference after the laws:

- 34 cases, `program` under the design golden-only (cluster C, the program's
  continuous assignments; e.g. r11u153verify tn/j09_program).
- 6 cases, the elaborated program's generic interface port (cluster G):
  golden lists no `logic_net` for the port in the elaborated program and
  binds the connected interface (r11u176repro PG g05, g06, g07, g12;
  r11u185verify PG/p02; v11u176repro GV/v12).

Suite rows: InterfaceModPort, OneNetInterf, OneNetModPort, OneNetRange
(both modes) and ansi_port_no_direction (both modes) read CMP_EQUAL /
equal; OneNetModPortGeneric (both modes) stays, first difference cluster G
(golden lists no `logic_net` work@TOP.tb.intf).

## Cluster C (not started): a program keeps its continuous assignments

Decoded for the next pass. v1.94 `CompileProgram::collectObjects_`
(CompileProgram.cpp:233-249) stores each compiled `assign` on the program
component; `writeProgram` (UhdmWriter.cpp:1866-1871) and `writeElabProgram`
(:2007-2013) both list `mod->getContAssigns()`, the SAME vector, and each
re-parents its elements. So:

- an uninstantiated program lists its written assigns with unbound
  references (`ref_obj` without actual, full names `work@prg.<n>`; PC/c01);
- an instantiated program's definition and every instance list one shared
  object, parented at the LAST instance, its references bound to the FIRST
  instance's nets (`lateBinding` binds once) while their full names read the
  last instance's (PC/c02, c03: parent `work@top.u2`, `ref_obj
  work@top.u2.i` with actual `work@top.u1.i`) -- the program processes'
  rule, § progDefKeepsLastInstProcs283 and its OwnedRename283;
- a net declaration assignment is still not listed (PC/c04 reads EQUAL with
  law 1 alone), and a generate block's assign flattens into the program
  (PC/c07, as § caProgramGenFlattens93 does for its nets).

Ours: § caProgramHomeNoCells92 (emitContAssigns, src/ModuleEmit.cpp) writes
no cont_assign for any program home; the v1.94 law takes the written-assign
cell over under its own switch and shares the objects the way the processes
of an instantiated program are shared (the elaborated road in emitInstance).

## Predicted and observed movers, gate

Predicted before the gate (from the target runs): the 126 port-cluster
probe cases that read EQUAL, the 8 that return to their v1.92
STRICT_NOTEQUAL, no other probe case (the laws only fire on a program
definition port and on a directionless integer-atom port); the Surelog rows
InterfaceModPort, OneNetInterf, OneNetModPort, OneNetRange (8 rows), not
OneNetModPortGeneric (cluster G); ansi_port_no_direction (2 rows); sv-tests
rows of a program with typed ports.

Observed, full gate (`tests/sweep.sh`, all five stages, exit 0) on the final
binary:

    probe       regressions=0 conversions=126 changes=8 only-fresh=82 only-committed=0
    surelog     regressions=0 conversions=8 changes=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0
    downstream  regressions=0 (DIVERGENT=17 EQUIVALENT=55 IDENTICAL=1474 SLANG_REJECT=103 STATUS_DIFF=8; not identical and not excused=0)
    svtests     regressions=0 conversions=1 changes=0

The 126 probe conversions are exactly the 126 predicted targets; the 8
changes are the 8 predicted NOT_EQUAL -> STRICT_NOTEQUAL returns; the 82
fresh rows are this pass's cases. Surelog: the 8 predicted rows.
uhdm2rtlil: ansi_port_no_direction, both modes. sv-tests: one conversion,
chapter-24/24.3--program.sv (a program with typed ports), no other row
moved.

The switch `R11U589_OFF` (or each law's own switch) gives the pristine
binary's database byte for byte on every grid cell.
