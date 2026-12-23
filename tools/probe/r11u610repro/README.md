# Pass 610 (r11u610repro): a connection binds the object golden binds

Two laws, both on the object a port connection's reference is bound to
(field `actual` of `tools/uhdm-strictcmp`; the rows
`results/opened_by_reference_target.txt` opened).  Direction everywhere:
A / LHS / `-` = golden (Surelog v1.94), B / RHS / `+` = ours.

No independent verifier has run yet (a verify-pass follows).

**Verifier's note (v11u610repro, Surelog/UHDM v1.95 pins).**  Every number
of this README was measured against v1.94 goldens.  The verifier judged the
pass again on v1.95 goldens (tools/probe/v11u610repro/README.md): both laws
stay, with two fixes (a parenthesized connection, a generic `interface.mp`
passing port); B/k_tparam_struct no longer reads strictly EQUAL on v1.95
(golden now writes a `logic_net s_t` the database lacks before the law) and
moved to the residues under tools/probe/r11u610repro/cases/B; the head-C cases
read NOT_EQUAL on v1.95 before and after the law (the `interface_array`
head of pass 613), are judged at the HighConn's bound object, and moved to
the residues under tools/probe/r11u610repro/cases/C (paths in CLAUSES
follow).

## Census (base 41523797e)

Target rows (first differing references, `uhdm-strictcmp --max 200`):

| row | reference | A golden | B ours |
|---|---|---|---|
| type_param_unpacked_port (both modes) | ref_obj in_i 42:19 (top LowConn), 50:14 (HighConn), out_o 43:19, 51:14 | struct_net in_i 42.19-42.32 | array_net in_i 42.19-42.23 |
| unpacked_asc_field (both) | ref_obj cfg 44:18 (HighConn of an internal `cfg_t cfg [4]`) | struct_net cfg 38.9-38.16 | array_net cfg 38.9-38.12 |
| BitsSelectedMember (default) | ref_obj app_i 10:27 (top LowConn) | struct_net app_i | array_net app_i |
| UnpackPort (default) | ref_obj var3 1:12 (top LowConn, non-ANSI) | struct_net var3 1.12-6.26 | array_net var3 |
| iface_array_of_one_port_passthrough (both) | ref_obj register_if 71:19 (HighConn `.register_if(register_if)` in `dut`) | interface_inst register_if[0] 88:0 (dut's own port view) | interface_inst register_if_i[0] 87:0 (the top's array) |
| iface_array_port_elem_count_deep (both) | ref_obj register_if 55:74 (HighConn in u_adapter) | interface_inst register_if[0] 71:0 (u_adapter's port view) | interface_inst register_if[0] 65:0 (csr's home array) |

Probe rows of the opened list (`census.py` over the list, fenced filter
applied): 79 `ref_obj struct_net -> array_net` records in 55 cases, every
one a top LowConn or a bare HighConn; 7 `interface_inst -> interface_inst`
records in 7 cases (r10rgg3repro/h1_two_level_arr, n5_gen_scope_recv,
r10rgg4repro/a7_ovr_pos_paramref, r10rggen7repro/t4,
r10vrgg3repro/x9_nested_iface_port, r11u200dec/cases/I/i06,
v11u518repro/cases/ve/whole_pass), every one a HighConn passing the
instantiating module's own interface-array port.  (v11u307repro
VD/vd11_iface_inst_gen_depth1 binds a logic_net in golden: another head, not
this pass.)  The subroutine-local heads of pass 609 were not touched.

## § arrStructConnElem610 (switch R11U610_ARRSTRUCTCONN_OFF)

Site: `arrStructConnElem610` in src/ModuleEmit.cpp, called at the
elaborated top's LowConn (`emitTopPorts`) and at a bare HighConn (the
`p->High_conn(h)` of emitInstance's connection loop).  The child's LowConn
already had the rule (unswitched, at its site in emitInstance).

Cause: Surelog binds a connection's name through the netlist symbol table
(`NetlistElaboration::bind_net_`, NetlistElaboration.cpp:3472; top LowConn
:3332, HighConn :1271/:1693).  `elabSignal` registers there its `obj`
(:2925-2926): on the anonymous-struct branch (:2796), the struct-typespec
branch (:2838) and the type-reference branch (:2443) `obj` stays the element
net it wraps in the array_net; on the plain logic branch it becomes the
array_net (:2911).  We bound the array_net in every case.

Rule as measured: a top LowConn or a bare HighConn whose actual is an
array_net whose element is a struct_net binds that struct_net.

## § ifaceArrPortPassElemView610 (switch R11U610_IFARRPASS_OFF)

Site: the "WHOLE interface-ARRAY connection" HighConn of emitInstance
(src/ModuleEmit.cpp), state `ifaceArrPortElemView610` in src/law/LawState.h
(the first element view emitted for a modport-qualified interface-array
port, keyed by its InterfacePortSymbol).

Cause: a child connected with the instantiating module's own interface-array
port (`recv(itf.mp p[2]); inner ui (.p(p));`) has its name bound in the
instantiating instance's netlist, where `elab_interface_` registered that
instance's element views (:1999-2004): golden binds the instantiating
instance's FIRST element view (work@top.u.p[0], located at u's
instantiation).  We bound the first element of the array the port resolves
to (work@top.arr[0]).

Rule as measured: the connection's text names, from the connection's scope
up through generate blocks to the instance body (nearest declaration),
an InterfacePort that is a modport-qualified interface array -> bind its
first element view.

## Clauses

`CLAUSES` holds every clause with its pair or residue.

## Grid (tests/probe/r11u610repro/cases, residues tools/probe/r11u610repro/cases)

Judged at every reference's target (`grid.sh <repo> <bin> <out> <cases>`:
each reference record of golden against ours, by position).

B (head B, template: a typedef'd packed struct array port connected to a
child, one axis per cell):
element type (struct e01/h_*_struct, anonymous struct k_anon, type param
k_tparam_struct / k_tparam_logic, union e02, enum e03, logic vector e04 /
h_*_logic, typedef of a logic vector e05, scalar e06, bit vector e07, packed
array of structs e08/e09, int e10); name kind (input, output k_out, internal
net k_innet, `var` k_var, `wire` k_wire, inout k_inout); dimensions ([N],
[0:1] d_asc, [1:0] d_desc, [2][2] d_two); reference (whole HighConn
h_whole, element h_elem, member h_member, concat h_concat, operation h_xor,
`$bits` h_bits, continuous-assign read r_assign_read against r_conn_read);
listing (top, below the top l_below, a `bit` member k_bitmember, twice l_twice, positional
l_positional, non-ANSI l_nonansi, in a generate block l_gen).

| | cells | golden target != base target | law right | moved away |
|---|---|---|---|---|
| B | 41 (34 strict EQUAL on the final binary, 7 residues) | 24 (22 strict-measured cells + k_wire, k_inout) | 24 | 0 |

Cells where golden shows the behaviour: 24 (every struct-element array
whose top LowConn or bare HighConn is in the cell); the law reproduces it
in all 24.  Residues (database differs before the law, first differing
object unchanged): e02_union, e05_tdlogic (golden binds the element
logic_net of a typedef'd logic vector: the abstention), e08_pkdstructarr,
e09_tdpkdstruct, k_inout_struct, k_tparam_logic, k_wire_struct.  In k_wire
and k_inout the law moves the LowConn/HighConn to the struct_net, the
object golden binds there (checked in the dumps).

C (head C, template: `top` instantiates an interface array, `recv` passes
its modport array port whole to `inner`): size (2, 1 c02, parameter c03),
dimension ([N], [0:1] c04, [1:0] c05, [2:1] c06), depth (top only c07, one
level c01, two levels c08), port names (same c09), modport (none c10),
reference (whole c01, element c11, member c15, positional c12), listing
(two children c13, two parents c16, generate block c14, a generate-local
array of the port's name c19), the pair passport/passlocal (c17/c18).

| | cells | golden target != base target | law right | moved away |
|---|---|---|---|---|
| C | 19 (16 strict EQUAL on the final binary, 3 residues) | 12 (11 strict-measured cells + c06_off) | 11 + c06 (the same view object, under our older view name) | 0 |

Residues: c06_off (golden names the first view of a [2:1] port p[0], ours
p[1]; the law binds that view, the name is the older difference), c10_nomodport
(golden binds the port's interface_array; database differs before the law,
law does not fire), c15_member (database differs before the law, law does
not fire).

Switch-off identity: every grid cell (56) gives the pristine binary's bytes
with R11U610_OFF=1 and with both law switches set.

## What every cell has in common (grid invariants) and the cell that flips it

Head B template `typedef struct packed {...} s_t; module sub(input s_t p
[2], ...); module dut(input s_t a [2], ...); sub u (.p(a), ...);`:
- the typedef at $unit: package typedef (target type_param_unpacked_port,
  unpacked_asc_field, BitsSelectedMember use a package: converted rows);
- a typedef: anonymous struct k_anon_struct; type parameter k_tparam_struct;
- the array is a port: internal net k_innet_struct, `var` k_var_struct;
- input direction: output k_out_struct, inout k_inout_struct;
- one dimension [2]: d_asc, d_desc, d_two;
- the connection is named: l_positional_struct; the header is ANSI:
  l_nonansi_struct;
- the child is instantiated once at the top: l_twice_struct, l_below_struct,
  l_gen_struct;
- the connection is the bare name: h_elem/h_member/h_concat/h_xor/h_bits;
- the struct is all logic: k_bitmember_struct (a `bit` member: golden has
  no struct_net, both bind the array_var; the law does not fire).

Head C template `interface itf; ... modport mp(...); module inner(itf.mp
p[2]); module recv(itf.mp p[2]); inner ui (.p(p)); module top; itf
arr[2](); recv u (.p(arr));`:
- size 2: c02 (1), c03 (parameter);
- [N]: c04, c05, c06;
- one pass-through level: c07 (none), c08 (two);
- different names at each level: c09 (same name);
- a modport: c10 (none);
- named connections: c12 (positional);
- whole connection: c11 (element), c15 (member);
- one child, one parent: c13, c16;
- module scope: c14 (generate block), c19 (generate-local shadow);
- the passed name is a port: c18 (a local array).

## Predicted movers (written before the gate)

- surelog stage: CONVERSION UnpackPort default, BitsSelectedMember default.
  No other row (scan below).
- uhdm2rtlil stage: CONVERSION type_param_unpacked_port,
  unpacked_asc_field, iface_array_of_one_port_passthrough,
  iface_array_port_elem_count_deep, each in default and testflags.
- probe stage: CONVERSION of the 59 cases whose every differing reference
  was a head of this pass (the 55 head-B cases less 4, and the 7 head-C
  cases; list in the census above); CHANGE (the `actual` count drops, the
  row stays open on another field) r10earl115repro/p1_pos115,
  r11u199verify/cases/T/t04_struct_net, v11u244repro/cases/A/a06_gen,
  v11u547repro/cases/TR/r4_relay_parent_default_same; the new cases of
  this pass read EQUAL.
- sv-tests stage (not run by the implementer): no conversion (the opened
  sv-tests rows are the UVM head of pass 609); a CHANGE is possible only
  on a row whose design connects an unpacked array of packed structs or
  passes a modport interface-array port.
- downstream (not run): verdicts unchanged expected (only reference
  targets move).

## Gate (implementer: probe, surelog, uhdm2rtlil on the final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit 0:

    probe       regressions=0 conversions=59 changes=4 only-fresh=50 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0

Every CONVERSION and CHANGE is a predicted one (above), none other; the 50
fresh probe rows are this pass's cases, all EQUAL.  Not run: svtests,
downstream (the verifier's and the master's gates).

## On/off scan

`onoff.py <repo> <pristine sweep> <final sweep>` over the same three stages
(the pristine sweep read the baselines exactly: regressions=0
conversions=0 changes=0 on each stage): 137 databases of 46371 differ.
- 108 with a strict record dump: 167 references moved, every one TOWARD
  golden's target, none away, none to a third object.
- 20 differ with no reference record moved: 17 probe rows whose bytes the
  binary does not reproduce run to run under the sweep (a direct run of
  the pristine and the final binary gives identical bytes: not this
  law); r11u610repro C/c09_samename (the HighConn moves to u.arr[0],
  golden's object, whose record reads like top.arr[0]); UnpackPort and
  BitsSelectedMember testflags (a reference the judge does not reach moves
  to the struct_net).
- 9 not strictly comparable (uhdm-cmp differs before the law), read in the
  dumps: Earlgrey_0_1 (both modes: the generate-block HighConn of
  prim_sram_arbiter's `req_t req_packed [N]` moves to the struct_net,
  golden's object), Rggen (both modes: rggen_adapter_common's HighConn
  `register_if` moves to u_adapter.register_if[0], golden's object),
  r11u177verify S/s05 (run-to-run bytes, direct runs identical),
  genfor_local_unpacked_array_pattern_assign (both modes: the generate-
  local `flags_t fmux_in [3]` HighConn moves to the struct_net, golden's
  object; the assign's LHS keeps its earlier difference), Tnoc (both
  modes: only ifaceArrPortPassElemView610 fires, on HighConns that pass an
  instance's own modport interface-array port; golden binds those, on the
  two sampled, to the passing instance's first port view
  `u_input_block.sender_if[0]`, `u_switch.receiver_if[0]`, the object the
  law binds; the full dump of the 1 GB pair was not read).

No independent verifier ran on this pass before the hand-off (the
master schedules the verify-pass).
