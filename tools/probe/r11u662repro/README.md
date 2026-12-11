# r11u662repro: the nets of a port and the instances of an array

Implementer of pass 662 on the matrix slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4 (base 9470814af). No independent verifier has run yet
(the campaign's verifier follows).

Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause (both modes read: d = default, t = the test's flags)

The four uhdm2rtlil targets of the census heads "a `logic_net` / a
`module_inst` whose vpiName differs", read on the base 9470814af against
golden, whole database, both modes. What is new since passes 633 and 643:
those passes read the port tests on the v1.95 pins and left the order of
the directionless typedef port and the instance-array connection open;
on v1.96 the first difference of each row is the same object as then, so
nothing came from the pin move; the smallest causes are the ordering of a
directionless typed header (one clause, golden pairs AN) and the
elaborated element connection of an instance array (IA).

| test | first difference on the base | where / view | cause | taken |
|---|---|---|---|---|
| ansi_grouped_typedef_port_dims (d/t) | `logic_net` names in another order | def and elab nets of a module whose ANSI ports `S5 [1:0] b, c` have no direction | (A) a header with no direction and a type NAME is made late (an interface-port header to Surelog's parser): its net goes after the directed ports and the body | yes: `§ ansiNamedTypeHeadLast662` |
| ansi_grouped_typedef_port_dims | after (A): golden `packed_array_var` over `struct_var`, ours `struct_net` | elab signal of the undirected unscoped typedef port with a packed dimension | (B) the base's dimension drop of an undirected port holds only for a scoped type name (Surelog #4211) | yes: `§ bareAnsiTdDimsKeptUnscoped662`; the row reads STRICT_EQUAL after (both modes) |
| ansi_grouped_typedef_port_dims | (C) the package struct typespec's parent | listing | read after (A)(B): not a difference of the comparators | nothing to take |
| iface_array_port_elem_member_elem_read (d/t) | `logic_net` order | an interface with an interface port, an interface-array port read by element member | a long tail: the interface member `flit_t [CH-1:0] flit` kind (packed_array_var), the ports of interface instances of an interface with an interface port (D), the parameter `CH`'s parent, a hier_path bit_select, a module_array port, a def net line | no: D is shared with the next row and was not proven on pairs in this pass |
| iface_actual_named_like_child_port (d/t) | `module_inst` order | def view: the ref_module `u_rt` of `rt #(...) u_rt (t, ...)` missing | (R) the "ordered interface connection omits the ref_module" rule was read off a udp-shaped list; a module_instantiation lists it | yes: `§ ifaceOrderedConnKeepsRefModule662` |
| iface_actual_named_like_child_port | after (R): the elaborated interface LowConn at the declaration | elab port `types` of `u_rt` | (L) the multi-port fallback is the udp-shape rule of the ordinary port | yes: `§ ifaceOrderedLowConnAtActual662` |
| iface_actual_named_like_child_port | after (R)(L): golden's interface instance has ports | elab: an interface whose port list holds an interface port, reached through a module's interface port | (D) not taken; the row moves (518 dump lines from 590) and stays open | no |
| instance_array_port_slice (d/t) | `module_inst` order; ours exit 4 (`element select base unsupported`) | elab: the elements of `mux2 #(1) LRUMuxes[NUMWAYS-3:0](CurrLRU[NUMWAYS-3:0], ~WayExpanded[...], ...)` in a generate-if | (I) an array element's ordered select / operation actual is the written expression on every element | yes: `§ arrayElemWrittenConnWhole662` (exit 0 now) |
| instance_array_port_slice | the definition listing of an ordered or operation actual | def view module_array (grid; the target's array is in a generate block, where golden lists none) | (M) the udp shape of the statement decides the listing; (LI) the written actual is listed | yes: `§ modArrUdpShapedNoDefListing662`, `§ modArrListWrittenActual662` |
| instance_array_port_slice | after (I): golden keeps `NUMWAYS` in the element's select bounds as an unbound ref_obj (`...LRUMuxes[0].d0.CurrLRU.NUMWAYS`), ours folds it; golden gives `mux2`'s definition an implicit `logic_net NUMWAYS` | elab bounds (K) and def nets (J) | the generate-scope netlist holds no param_assign (pass 632's rule, not reached by the written-actual rules) and Surelog's implicit net from the array's range | no: residues IA ia07 ia08 ia25; the row moves (151 dump lines from 321) and stays open |

## Laws

### § ansiNamedTypeHeadLast662 (R11U662_NAMEDHEADLAST_OFF)

Site: `src/EmitHelpers.h` (`ansiNamedTypeHeadLast662`, read in
collectNetOrder's deferred group). An ANSI header with no direction
keyword and no `var`, whose type is a type name, is an interface-port
header to Surelog's parser (CompileHelper.cpp:2316-2343): a port and no
signal, the signal made at elaboration after every body declaration. Its
net goes last, in both views. Clauses: CLAUSES.

### § bareAnsiTdDimsKeptUnscoped662 (R11U662_BAREDIMS_OFF)

Site: `src/EmitHelpers.h` (`ansiBareDimDropHolds662`), read at
ModuleEmit's `bareAnsiPort9`. The base drops the packed dimension of every
undirected port's signal; Surelog loses it only for a scoped type name
(the dimension is not the name's sibling, Surelog #4211); a continuation
follows its header, and the continuation of a directed header keeps it.

### § arrayElemWrittenConnWhole662 (R11U662_ARRCONNWHOLE_OFF)

Site: `src/ModuleEmit.cpp`, the elaborated port loop after the base's named
written-select rule. Surelog's module_instantiation netlist elaboration
compiles every element's connection from the written actual: an ordered
select and any operation actual (named or ordered) are written whole on
every element, operation operands named through the element and the
formal. Its leftovers (the port copies the --elabuhdm elaborator drops
hold a copy; a folded bound's replaced reference) leave the file before
the save (`arrConnWholeSweep662`, uhdm_main.cpp after the pass-648 sweep).

### § modArrUdpShapedNoDefListing662 (R11U662_MODARRUDP_OFF)

Site: `src/ModuleEmit.cpp` emitModuleArray. The definition module_array is
omitted for a statement the parser reads as a udp_instantiation: the
udp-shape decoder (`udpShapedInstanceSyntax`, the body of
udpShapedInstantiation, moved unchanged), not the narrower
"no override" test: a delay2-shaped `#(1)` stays udp-shaped, a first
terminal that is an operation does not.

### § modArrListWrittenActual662 (R11U662_MODARRLIST_OFF)

Site: `src/ModuleEmit.cpp` emitModuleArray's port loop. The listed
broadcast HighConn is the written actual: an ordered list's select at the
port's position (named through the array alone, the port nameless) and an
operation actual (the base dropped the port).

### § ifaceOrderedConnKeepsRefModule662 (R11U662_IFREFMOD_OFF)

Site: `src/ModuleEmit.cpp`, the definition's ref_module loop. An ordered
list with an interface terminal that reaches the loop is a
module_instantiation; its ref_module is listed.

### § ifaceOrderedLowConnAtActual662 (R11U662_IFLOWACT_OFF)

Site: `src/ModuleEmit.cpp`, the elaborated interface port's LowConn. The
"multi-port instance anchors at the declaration" fallback is the udp-shape
rule: any ordered list that is not udp-shaped anchors at the actual. A wildcard `.*`
connection keeps the declaration (golden rm16; Surelog's Tnoc `u_fabric
(.*)`: the first gate of this pass moved Tnoc away from golden there, the
law was narrowed to ordered lists and the gate run again).

## Grid

`cases/` here holds the residues; the cases that read STRICT_EQUAL in both
modes are under tests/probe/r11u662repro/cases (AN 28, IA 22, RM 14).
Axes: ANSI headers directed / undirected, typedef / package typedef /
struct / enum / vector typedef / plain logic, packed dims 0, 1, 2 and an
unpacked dim, grouped continuations, first / last in the list, a body
declaration, an interface's list, a module instantiated twice, in a
generate-for of three and a generate-if (AN); instance arrays ordered and
named, select / unary / binary actuals, no override, `#(1)`, `#(.W(1))`,
literal and parameter ranges, ascending range of three, two arrays, sized
and unsized based bounds, a generate-for of three and a generate-if (IA);
ref_module and interface LowConn of ordered lists with an interface
terminal, overrides none / named / one, two and three ordered values, an
empty terminal, a non-lvalue first terminal, one terminal, a modport, twice,
a generate-for of three and a generate-if (RM).

Both modes, 74 cells each (rm16 added after the first gate), base and final binary:
exit 0 for the final binary in every cell (the base exits 4 on the IA
cells whose element connection is a select or an operation); uhdm-dump
reads every database; 64 cells read STRICT_EQUAL in both modes (15 already
on the base: the pair partners), 10 stay CMP_FAIL in both binaries (the
residues below). New unreached objects: 0 in every cell but the elaborated
RM cells, where the base's own unreached LowConn copy of a dropped port
copy moves to the actual's span (same count, one key out, one key in:
rm02 `ref_obj '' 2:39` becomes `ref_obj '' 7:18`). idnew keys, named: AN
an30 an31 an32 `constant 5:30/5:32 ^range` (the base's two unreached
packed_array_typespecs beside the reached ranges golden has: reached
objects equal golden's), IA ia07 ia25 (the residue K's folded bound
constants), RM the moved LowConn key above. `R11U662_OFF=1` gives the
base's bytes in all 148 cells and over the probe set.

## Residues

| case | cause |
|---|---|
| AN an10, an11 | a vector typedef port with no direction: golden logic_var / packed_array_var |
| AN an25 | an interface's port list: the signal's kind |
| AN an31, an32 | the generate scope's own objects (pass 661 in flight); the instance's signals agree with golden |
| IA ia07, ia08, ia25 | (K) unbound parameter reference in the select bound of an array in a generate block; (J) the implicit net of the parameter's name in the child's definition |
| RM rm04 | (D) the ports of an interface instance whose interface has an interface port |
| RM rm16 | the base's HighConn of a wildcard `.*` interface actual (a hier_path named by the text, golden a ref_obj); the LowConn agrees |

## Predicted movers (written before the gate)

uhdm2rtlil ansi_grouped_typedef_port_dims, default and test flags: to
EQUAL. instance_array_port_slice and iface_actual_named_like_child_port
move (content) and stay open. Other rows with an undirected type-name ANSI
header, an instance array with an ordered select or operation actual, or
an ordered interface connection may move; none is known.

## Gate and content scan

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary: exit 0; probe `regressions=0 conversions=1 only-fresh=64` (the 64
cases of this pass EQUAL; r11u283repro/cases/B/b10_iface_port_positional
STRICT_NOTEQUAL -> EQUAL, an ordered interface connection whose LowConn
`§ ifaceOrderedLowConnAtActual662` moves to the actual), surelog
`regressions=0 conversions=0`, uhdm2rtlil `regressions=0 conversions=2`
(ansi_grouped_typedef_port_dims default and test flags, as predicted).
Google's test-flags TIMEOUT is the baseline's.

Gate history: the first gate (exit 0, same movers) was run on a binary
whose interface LowConn law also took the wildcard `.*`; its content scan
showed Surelog's Tnoc moved AWAY from golden (`u_fabric (.*)`: three
LowConns moved from the declaration, golden's, to the `.*` token). The
law was narrowed to ordered lists (case RM rm16), the binary rebuilt, the
switch-off run repeated; the second gate read the same verdicts but exited
1 on a stale law index (a README edit after the index), the third gate is
the one above.

Content scan (the second gate against control/9470814af): 52861 pairs
differ in bytes; 52742 STRICT_EQUAL, 3 RAW_STRICT_EQUAL (Tnoc both modes,
byte-identical to the base binary's now; a probe case no law touches), 64
ONLY_SWEEP (the new cases), 52 moved. Of those: the gate movers above
(ansi_grouped_typedef_port_dims d/t, b10_iface_port_positional), the
targets that stay open (iface_actual_named_like_child_port d/t: objects
643 -> 654 of golden's 662, no key beyond golden and the base;
instance_array_port_slice d/t: 358 -> 412 of golden's 401, exit 4 -> 0,
five keys beyond golden and the base, all residue K: the folded `NUMWAYS`
bound constants `28:45 29:47 29:69` with their typespec references where
golden keeps unbound references), and 45 rows of checkout-path noise
(ibex, prim_lfsr_perm, the UVM rows, ApbSlave): the base binary rerun on
each row's own command line in this worktree reads STRICT_EQUAL against
the gate's database (`--canon-fullname 2`), 45 of 45. No open row moved.
