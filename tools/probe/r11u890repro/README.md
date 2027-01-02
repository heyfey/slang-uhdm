# Pass 890 (implementer): a `$unit` typedef at a submodule's port, the language of a `.v` file, the delay of a primitive instance

Base: scratch commit e5652bd7a1 (pushed head 135b6976ab + passes 885 and 887
as verified), binary `pristine.bin` of slot D. Direction everywhere: `<` /
LHS / golden = Surelog v2.3; `>` / RHS = ours.

Grids (generators under `bin/`, cells under `cases/`): `bin/gen_u.py` ->
`cases/U` (35 cells), `bin/gen_e.py` -> `cases/E` (33 `.v`/`.sv` pairs),
`bin/gen_d.py` -> `cases/D` (101 cells). Each cell is run in both views
(Surelog `-parse` / `-parse -elabuhdm`, ours without / with `--elabuhdm`,
our binary with the harness's accept options) and read by the chain
(uhdm-cmp, then the strict comparator) and by object keys (idlist23).

## Step 0 (written before any source edit)

### The rows on the base, both modes (vg.sh, golden cache hit on every row)

| row | default | testflags | keys go/oo (default) | first difference | mechanism |
|---|---|---|---|---|---|
| Verilator/t_typedef_signed.v | CMP_NOTEQUAL | NO_DATABASE | 9/4 (5/1 outside parent-only pairs) | `logic_typespec 'rc_t'` (the `$unit` typedef's copy with range and constants) golden only | U, then the elaborated port net's `vpiSigned` (golden none) |
| Zachjs/relong/struct.sv | CMP_NOTEQUAL | CMP_NOTEQUAL | 12/2 | `logic_typespec 'Word_t'` copies golden only | U |
| Verilator/t_typedef_port.v | CMP_NOTEQUAL | NO_DATABASE | 14/11 | `threeansi_t` / `three_t` copies | U and more (a non-ANSI port `three_t` at 14:12 only ours) |
| Verilator/t_package.v | CMP_NOTEQUAL | NO_DATABASE | 6/10 | `ref_typespec work@t.vdu.unit_type_t`, `int_typespec 'unit_type_t' ^int_var 'vdu'` golden only; import_typespec parents | another: an `int` typedef of `$unit` and package types read in a submodule (not the port clone) |
| YosysTests/regression/issue_01360/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 2/4 | `logic_net 'not_an_empty_interface' ^interface_inst` golden; ours a logic_var | E (interface) |
| YosysTests/regression/issue_00987/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 2/4 | `unsupported_typespec 'var'` 1:20 golden; ours logic_typespec 1:24 | E (`var`) |
| Verilator/t_udp.v | CMP_NOTEQUAL | NO_DATABASE | 4/3 (1/0 outside parent-only pairs) | `constant` 32:15 (the delay `#(0.1)` of a UDP instance) golden only | D (UDP `#(...)`) |
| Keywords1364 | CMP_NOTEQUAL | CMP_NOTEQUAL | 5/0 | `operation` 20:9 (list of two min:typ:max over `d` and `0`) golden only | D (UDP `#(...)`, a name operand) |
| Unisim IDELAYE2, ODELAYE2 | CMP_NOTEQUAL | CMP_NOTEQUAL | 160/33 | `assign #(DELAY_D)` and `#CALC_TAPDELAY`: golden a ref_obj of the VARIABLE (`integer DELAY_D`, `real CALC_TAPDELAY`), ours a constant / an operation | D (a variable name as a delay), then ~150 keys of other mechanisms |
| Unisim IDELAYE2_FINEDELAY, ODELAYE2_FINEDELAY | CMP_NOTEQUAL | CMP_NOTEQUAL | 190/40 | the same | D, then other |
| Unisim DCM_SP | CMP_NOTEQUAL | CMP_NOTEQUAL | 34/33 | `clkin_period` array_net (golden) / array_var (ours); `#(period_50)` (a `time` variable) | pass 888's ground (a variable with an initializer) first, then D |
| Verilator/t_lint_implicit_port.v | CMP_NOTEQUAL | NO_DATABASE | 0/0 | the implicit `logic_net 'implicit_also'`'s place | B |
| u:yosys_issues/issue_3618 | CMP_NOTEQUAL | CMP_NOTEQUAL | 1/8 | `ref_typespec ^func_call 'narrow'` golden only; a cont_assign 17:9 only ours | B |

(A key pair that differs only after `^` is a parent difference and no
difference of equal; the counts in parentheses leave those out.)

### U: a typedef used at a port (grid `cases/U`, base)

Golden's objects, decoded by object identity (uhdm-cmp prints ids): for
`typedef logic signed [3:0] rc_t;` at `$unit` and `module Test(input rc_t rc)`
instantiated under the top (u07):

- the design's vpiTypedef: the listing object X (no alias);
- the definition port's vpiTypedef: an aliased copy A (Typedef_alias -> X);
- the elaborated net `work@t.u.rc`: X;
- the elaborated PORT's vpiTypedef: an aliased copy B of its own, with its
  own range and constants.

Ours: the same, except that the elaborated port of the SUBMODULE binds X
(no copy B). For the top's own port (u05) ours writes B (emitTopPorts calls
`portVectorTypedefClone`); the child-instance port arm of `emitInstance`
(ModuleEmit.cpp, § importedPkgVecPortClone elab half) calls it only for a
PACKAGE typedef ("module-local / file-level ones keep the shared-object
binding"): that is the clause that leaves `$unit` out.

| cell | def | elab | note |
|---|---|---|---|
| a_vec/wvec/svec/arr2/bvec/int _subport, u07 | CMP_FAIL | CMP_FAIL | the copy B missing (vec, wvec, svec, arr2); bvec and int fail at the top port too (no copy for a `bit` or `int` typedef at any port: another clause of the clone writer, residue) |
| a_vec/wvec/arr2 _topport, u05 | EQUAL | EQUAL | control: the top port has B |
| a_svec_topport, c_pkgwild_svec | CMP_FAIL | CMP_FAIL | ours writes `vpiSigned:1` on the elaborated port NET of a signed typedef, golden does not (a second mechanism, in t_typedef_signed) |
| a_enum, a_pstr (top and sub) | EQUAL | EQUAL | no per-use copy for an enum or a struct (golden and ours) |
| b_twoinst, b_twolevel, b_gen, b_twoports, b_onedecl, b_nonansi, b_topandsub, b_suboutport, b_subvarport, b_alias | CMP_FAIL | CMP_FAIL | the same missing copy (b_alias: an alias of an alias, more) |
| b_subvar, b_uninst, b_unused_sub | EQUAL | EQUAL | no port use |
| b_subnet | STRICT_NOTEQUAL | STRICT_NOTEQUAL | a body net (not a port): another mechanism |
| c_pkgwild_subport, c_pkgqual_subport, c_modlocal_subport, u06 | EQUAL | EQUAL | controls: the package arm |
| c_iface_port | CMP_FAIL | CMP_FAIL | an interface's port (another site) |

### E: the language of a file (grid `cases/E`, base)

Golden's rule, one statement: a source file whose extension is not `.sv`
(and no `-sverilog` on the command line) is lexed by Surelog in Verilog
mode, where the SystemVerilog-only words are identifiers. The exporter has
that predicate already, once: `UhdmExporter::verilogLexMode`
(UhdmExporter.cpp, § svModeAllFiles188 and the `begin_keywords` rule),
asked by `vlogUnresolvedLogicNet` and the Verilog-mode laws of passes 237,
844, 857. Of the 33 pairs the `.sv` side is equal in 30; the `.v` side:

| pair | `.v` on the base | golden's `.v` |
|---|---|---|
| e01 `interface I(); logic x;`, e06 (two names), e07 (used), e08 (uninstantiated) | CMP_FAIL | `logic x` is a NET without typespec (vpiNet of the instance; the definition's net without typespec), as `vlogUnresolvedLogicNet` writes for a MODULE with an empty-parenthesis header |
| e02 `interface I;` (no parens), e03 (ANSI header), e04 (`logic [1:0]`) | EQUAL | ordinary (the header rule of the module law holds for the interface) |
| e05 `logic x = 1'b0;` | STRICT_NOTEQUAL endcol | another (an initializer) |
| e10 module `m();` (the law of the module), e11 program | EQUAL | |
| e20 `output var a`, e21 `input var a`, e23 `output var [1:0] a`, e24 body `var v;`, e25 | CMP_FAIL | `var` is a type NAME: the port's vpiTypedef an `unsupported_typespec 'var'` at the word, the signal without typespec |
| e22 `output var logic a` | Surelog rejects (no row) | |
| e32 `byte x;`, e37 a module typedef | CMP_FAIL | other consequences (residues) |
| e30 bit, e31 int, e33-e36, e38-e45 | same verdict as `.sv` | already modelled or not a difference |

### D: a delay (grid `cases/D`, base)

| form / position | cont_assign | net declaration | gate | UDP |
|---|---|---|---|---|
| `#5`, `#0.1`, `#(5)`, `#(0.1)`, `#(1,2)`, `#(1:2:3)` | EQUAL | EQUAL | EQUAL | `#5`, `#0.1` EQUAL; every parenthesised form CMP_FAIL: golden writes the delay (`#(5)` the constant at the value, `#(1,2)` a list operation 37 over min:typ:max operations 38), ours NOTHING |
| `#P`, `#(P)`, `#L`, `#(L)` (parameter) | EQUAL (pass 90 / 857: ref_obj) | CMP_FAIL (golden folds: constant 2 size 32) | CMP_FAIL (golden folds: constant 2 size 32 at `#P`), ours nothing | CMP_FAIL, ours nothing |
| `#iv`, `#(iv)`, `#rv`, `#tv`, `#wn` (variable, net) | CMP_FAIL: golden a ref_obj of the name (`#iv` from the hash through the name, `#(iv)` at the name), bound to the view's object of that name; ours a constant `UINT:0` / an operation 38 over it; and because ours is no ref, the elaborated view SHARES the definition's cont_assign (the sharing test asks for a ref_obj delay) | CMP_FAIL, the same | CMP_FAIL: golden the ref_obj (bound to the variable), ours nothing | CMP_FAIL, ours nothing |
| `#(P+1)`, `#(iv+1)`, `#(iv,2)`, `#(rv,0)` | CMP_FAIL: golden the operation over ref_obj operands | CMP_FAIL | CMP_FAIL, ours nothing | CMP_FAIL, ours nothing |

The writers: `emitAssignDelay` (ModuleEmit.cpp; cont_assign and net
declaration; laws 90, 152, 164, 857) and `buildDelay` of `emitGates` (gate
and UDP written as a `PrimitiveInstantiation`; law 857). A UDP instance
written with `#(...)` is parsed by slang as a `HierarchyInstantiation`
whose parameter list is the delay: `buildDelay` returns nothing for it
(the only delay of such an instance in ours is the elaborated literal of
the unknown-module UDP path of pass 307/858).

### The regrouping, ordered by rows

| mechanism | rows (row-modes) | nearest row | what stands after it |
|---|---|---|---|
| D1: the delay of a UDP instance written `#(...)` | t_udp d, Keywords1364 d t (3) | t_udp (1 key) | Keywords1364 needs D2 for its `d` operand |
| U: the elaborated port's own copy of a `$unit` vector typedef at a submodule | struct.sv d t, t_typedef_signed d, t_typedef_port d (4) | struct.sv | t_typedef_signed: the net's vpiSigned; t_typedef_port: a non-ANSI port's typespec |
| E1: `logic x;` in an interface with an empty-parenthesis header in a `.v` file | issue_01360 d t (2) | issue_01360 | |
| E2: `var` as a type name in a `.v` file | issue_00987 d t (2) | issue_00987 | |
| D2: a variable or net name as a delay (or a delay operand) | the five Unisim rows d t (first difference only), Keywords1364 | IDELAYE2 | about 150 keys of other mechanisms |
| B1 implicit net in an operation of a port actual, B2 func_call typespec | t_lint_implicit_port d, issue_3618 d t | | |
| t_package | another (an `int` typedef of `$unit` read in a submodule) | | |

The laws, in that order: D1 with D2 at the same writer (one delay value
writer for the primitive instance), U, E1. E2 if a fourth law fits.

## The laws (src/ModuleEmit.cpp only)

Four laws, each on its switch. The clauses and their cases stand in
`CLAUSES`. Equal cases (both views STRICT_EQUAL on the patched binary) are
under `tests/probe/r11u890repro/cases`, moved there by `bin/promote_cases.py`;
residues stay under `cases/` here (rerunning a generator writes only the cells
that are missing, so it rewrites the moved ones here: do not rerun it
before the moved cells are accounted for).

### § udpParamListDelay890 (R11U890_UDPPARDLY_OFF)

A UDP instance written `u1 #(...) g (...)` is a `HierarchyInstantiation` to
slang, and its parameter list is the delay. `buildDelay` of `emitGates` now
reads that list (1 to 3 ordered values) through the same value writer as a
gate's `Delay3`: `#(5)` the constant at the value, `#(0.1)` the REAL
constant, `#(1,2)` the list operation (37) over min:typ:max operations (38),
`#(1:2:3)` a min:typ:max. Pairs: udp_plit / udp_lit (parentheses against
none), udp_two / udp_nodly. The strength check is skipped for this parent
(it has none). Abstention: a parameter name or an expression in the list
(udp_ppar, udp_expr): golden folds it to a constant of size 32 at an odd span,
and ours keeps the base's answer (no delay).

### § delayNameRef890 (R11U890_DLYNAME_OFF, two sites: one rule)

A delay value that NAMES a variable or a net is the name's `ref_obj`
(golden: at `#iv` from the hash through the name, at `#(iv)` the name),
fullname `<scope>.<name>` only where the view writes one.

- At a gate or UDP (`buildDelay`, the lambda `delayNameRef890`): a value
  standing alone binds the instance's own object of the name (the integer_var
  / logic_net / real_var); an operand of a list or a min:typ:max binds, in the
  default view, the DEFINITION's net of the name (defSigNet), in the
  `--elabuhdm` view the instance's object. Pairs gate_ivar / gate_lit,
  udp_twovar / udp_two, gate_pnet (a net).
- At a continuous assignment (`delayParamSym90`, the one lookup of pass 90,
  now also answering a Variable or a Net): the ref_obj of
  § caDelayParamRefSpelling90, bound by `emitContAssigns` to the definition's
  net in the definition view and to the instance's object in the
  `--elabuhdm` view (the default view's elaborated copy stays unbound). The
  ref makes § caDelayParamElabFresh164's test true, so the statement is
  re-elaborated in the elaborated view, which golden does (ca_ivar). Pair
  ca_ivar / ca_lit.
- Abstentions: a parameter name at a gate or UDP (gate_par, gate_ppar: golden
  folds it), a name inside an expression (gate_vexpr, ca_vexpr), a net
  declaration's delay (nd_ivar: its writer does not ask the lookup), a name
  operand of a continuous assignment's list (ca_twovar), a continuous
  assignment in a generate block (gen_ca_pivar: the lookup walks only the
  holder's own body).

### § unitVecSubPortClone890 (R11U890_UNITSUBPORT_OFF)

The child-instance port arm of `emitInstance` (after § importedPkgVecPortClone)
calls `portVectorTypedefClone` also for a typedef whose home is the
compilation unit (`$unit`), as the top's port already does (emitTopPorts).
Golden's objects decoded by identity: the ELABORATED port's copy is bare (no
Instance), the DEFINITION port's copy carries the design Instance, which the
base did not write either for a child: the law writes it there (only when it
is empty). Pairs a_vec_subport / b_unused_sub (the same type inline),
a_vec_subport / c_pkgwild_subport (package arm), a_vec_subport / b_uninst.
Abstentions: a bit or int typedef (the clone writer declines it at every
port), an alias of an alias (b_alias), an output `var` port (b_subvarport),
and the signedness of the net of a signed typedef (a_svec_subport, u07, and
on the base a_svec_topport, s_unit_bodynet, s_inline_bodynet: golden writes
no `vpiSigned` on such a net where ours does; a separate mechanism).

### § vlogIfaceLogicNet890 (R11U890_IFACELOGIC_OFF)

`vlogUnresolvedLogicNet` (the module law: a bare `logic x;` of a
Verilog-lexed file under a non-ANSI header is a net without a net type and
without a typespec) now accepts an interface definition. Its two readers on
the interface road follow: the definition's net writes no net type, and the
instance's signal, which makeVar declines, is a `logic_net` under the
interface instance (no net type). Pairs e01_iface_logic_paren_v / _sv (the
language), e01 / e02_iface_logic_noparen_v (the header), e01 /
e04_iface_logic_vec_v (a dimension). Abstention: an initializer
(e05_iface_logic_init_v).

## Grids on the final binary (both views)

428 cell-views (U 46 cells, E 66, D 99; 2 Surelog-rejected): 296 STRICT_EQUAL
patched, 186 on the base. 55 cells convert in both views (110 cell-views); no
cell that was equal on the base moves; no cell holds an object key that
neither golden nor the base holds (newk=0 on every cell). The cells whose
bytes move and stay not equal: U a_svec_subport, u07, b_subvarport (fewer
differences in each; the vpiSigned and var-port residues).

## The rows after the laws (vg.sh on the final binary, both modes)

| row | default | testflags | remaining |
|---|---|---|---|
| Keywords1364 | EQUAL | EQUAL | |
| Unisim IDELAYE2, ODELAYE2, IDELAYE2_FINEDELAY, ODELAYE2_FINEDELAY | EQUAL | EQUAL | |
| Verilator/t_udp.v | EQUAL | NO_DATABASE (slang) | |
| YosysTests/regression/issue_01360/top.v | EQUAL | EQUAL | |
| Zachjs/relong/struct.sv | EQUAL | EQUAL | |
| Unisim DCM_SP | CMP_NOTEQUAL | CMP_NOTEQUAL | keys 29/31: `clkin_period` array_net (golden) / array_var, case_item constants' parents (pass 888's ground) |
| Verilator/t_typedef_signed.v | CMP_NOTEQUAL | NO_DATABASE | keys 4/4: the net's vpiSigned, `rc_t` listing parent, part-select constants' parents |
| Verilator/t_typedef_port.v | CMP_NOTEQUAL | NO_DATABASE | keys 8/15: non-ANSI port `three_t` copy, range constants |
| Verilator/t_package.v | CMP_NOTEQUAL | NO_DATABASE | keys 6/10: `$unit` int typedef in a submodule, import_typespec parents |
| YosysTests/regression/issue_00987/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | E2 (`var` as a type name), no law this pass |
| Verilator/t_lint_implicit_port.v | CMP_NOTEQUAL | NO_DATABASE | B, untouched |
| u:yosys_issues/issue_3618 | CMP_NOTEQUAL | CMP_NOTEQUAL | B, untouched |

t_typedef_port after the law: the four per-use copies of `threeansi_t`
golden holds (two definition ports, two elaborated ports) are all written;
the one extra `threeansi_t` object ours holds (parent `logic_net 'outa'`)
is the base's (it has it too). Measured after the gate on four more cells
(a `reg` typedef at a child's input, a `reg` and a `logic` typedef at a
child's output driven by `always`, the same at the top): all STRICT_EQUAL in
both views, so a variable port is not where the row's remainder lies (those
cells are not in the tree: the gate had run).

## Prediction of the gate's movers (written before the gate)

Conversions: the 15 row-modes above. Regressions: none (`regressions=0` in
every stage). Rows whose bytes may move and stay open: rows with a UDP
instance written `#(...)`, a gate or continuous-assignment delay naming a
variable or a net (the Unisim and Icarus libraries), a `.v` interface with a
bare `logic`, and a `$unit` vector typedef at a submodule's port; DCM_SP,
t_typedef_signed, t_typedef_port among them.

## The gate (final binary, `probe surelog uhdm2rtlil svtests`, exit 0)

- probe: regressions=0, the 66 cases of this pass EQUAL (only-fresh).
- evidence cells: 4 deaths, all known (pass 853's slang deaths).
- surelog: regressions=0 conversions=30: the 15 predicted (Keywords1364 d t,
  IDELAYE2, ODELAYE2, IDELAYE2_FINEDELAY, ODELAYE2_FINEDELAY d t, t_udp d,
  issue_01360 d t, struct.sv d t) and 15 of the base (passes 885 and 887:
  PatAssignOp, t_func_endian, the two task_func, issue_00888, hierarchy,
  hierarchy_error, hierarchy_huge).
- uhdm2rtlil: regressions=0 conversions=0. sv-tests: regressions=0.

Content scan against the control of head 883, less the 268 rows the base
moves: 85 rows, the 66 cases of this pass (new) and 19 rows of the surelog
stage: the 15 conversions and DCM_SP d t, t_typedef_port d,
t_typedef_signed d, which stay open with fewer differences and no object key
that neither golden nor the base holds.

No independent verifier has run on this pass yet.
