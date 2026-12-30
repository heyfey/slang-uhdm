# Pass 866 (implementer): the instance of a module no file defines, where pass 858 left the instance as it was

Base: the pushed head 0a24867cc5 (every pass up to 858, with 861 and 862).
Pins slang v12.3, Surelog/UHDM v2.3, uhdm2rtlil v0.71.5. Direction in every
diff: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours. Every run of our
binary takes the accept options (`SLANG_ACCEPT` of scripts/verify_golden.py).

## Step 0 (measured on the base binary, before any edit)

### 0.1 The rows on the base

The 97 lines of the rows file are 96 tests of the Surelog suite and
uhdm2rtlil's rand_const. Every row was read on the control sweep of the
base (its databases, the base's binary) and run again on the base's binary
in this tree through `scripts/verify_golden.py --filter` (both modes; the
verdicts are the control's: default 96 CMP_NOTEQUAL; testflags 88
CMP_NOTEQUAL and 8 NO_DATABASE, the Verilator commands whose test
suppresses UHDM output). No death: every run exits 0. The object-key
distance (idlist23 without the id: kind, name, line:col, parent kind and
name; G- keys only golden has, O+ keys only ours has) is the rows file's
in the default mode for every row (the testflags mode reads the same
distances, Assertions excepted: G-131 O+75).

`R11U858_TRACE` on the same runs names, per row, where pass 858's laws
abstained: `UNKELAB_ABSTAIN_REDUCED <actual>` (the whole stub not written:
an actual Surelog reduces), `UNKELAB_PARAM_ABSTAIN` (a named override left
out of the stub's param_assigns), `UNKELAB_ABSTAIN_STMT` (the statement is
not a HierarchyInstantiation).

### 0.2 The regrouping by mechanism

| mechanism | Surelog step (lead) | exporter function | rows (tests) | nearest row | what stands after it |
|---|---|---|---|---|---|
| M1 the stub's port actual: the whole stub abstains because an actual reduces | NetlistElaboration::high_conn_ (NetlistElaboration.cpp:1500-1660), the same compile of the actual for a known and an unknown module | `emitUnknownInsts858`'s check `stubActualFolds858`, then `stubConnPorts307`'s `emitExpr` (the known instance's actual goes through the connection window of `emitInstance`) | 47: UtdSV (44: `x[145-1:0]`, `x[28-1:6]` literal-operation bounds, `{N{a}}` replications, `{5'b00000, x[...]}`, `{2{a}}`), Unisim RFADC (`real` with an initializer), Verilator t_param_first_a (`varwidth[X:0]`, a parameter bound), YosysTests issue_00655 jtag (R10, the net's location) | UtdSV/cpx_datacx2_ff.v (G-21, one stub `dff_s #(145)` with `[145-1:0]` selects) | the ordered override `#(N)` (dropped by golden too), the implicit net of a named actual |
| M2 a named override of the stub left out | NetlistElaboration::elab_parameters_ `!mod` arm (:177): the Value DesignElaboration stored for the override, `uhdmValue()`/`decompiledValue()`/`getSize()`/`vpiValType()`, line of the actual, column 0 | `emitUnknownInsts858`'s `value858` (literals and unsized-literal arithmetic only; a bare name abstains) | 27: Unisim (19: bare parameter names `.BANDWIDTH(BANDWIDTH)`: PLLE2/3/4_BASE, MMCME2/3/4_BASE, OSERDESE2, ISERDESE2, PHASER_IN/_PHY/OUT/_PHY, GT{X,H,P}E2_COMMON, GT{X,H,P}E2_CHANNEL, PCIE_2_1, PCIE_3_0, ICAPE3), YosysTests issue_00810 (4: posedge_pulse_generator, skid_buffer, Master_AXI_Transactor, Master_AXI_Write_Response_Channel: bare names), equiv_make_fsm, equiv_make_fsm_error, equiv_simple_fsm (literals wider than 64 bits `196'b1zz...`), issue_00628 (`{1'b0, KEEP, KEEP, 1'b0}`) | posedge_pulse_generator (G-3: one `parameter` + `param_assign` + constant `UINT:0` size 32) | PHASER_*: a parameter's `int_typespec` range (G-4 more); GT*/PCIE: unmeasured |
| M3 the definition view's `module_array` of an unknown instance array | CompileModule / UhdmWriter's module_array of an instance array (the same writer as a known module's) | the definition view's ref_module loop writes one ref_module | 1: UtdSV/efc_lib.v (`bw_u1_scanlg_2x u_lat[SIZE-1:0]`, G-22 O+5) | efc_lib | |
| M4 the implicit net of an actual | the implicit net Surelog declares for an undeclared actual of an instance | `implicitNetKeptInElab` (two branches) and the nets' location | 3: Verilator t_lint_implicit_port (the net located at its first use inside an expression where golden has the bare actual: R6), Icarus sp2 (`write_sp_vectors #("sp2", "foo") v0 (Clk, a, b, c)`: ours writes an elaborated net `Clk` golden lacks), YosysTests issue_00655 top (R10 class) | t_lint_implicit_port (G-1 O+1) | |
| M5 the statement is not a HierarchyInstantiation | `dff_s #16 name(...)`: a delay-shaped value list | `emitUnknownInsts858` (`UNKELAB_ABSTAIN_STMT`) | 1: UtdSV/fpu_in_ctl.v (G-17) | fpu_in_ctl | |
| not this pass: a KNOWN module or no instance at all | | | 17 (below) | | |

The rows that do not stand on the unknown module's instance (named, passed on):

| row | first difference (golden-only / ours-only keys) | what it is |
|---|---|---|
| Verilator/t_interface_gen7.v | gen_scope_array `t` / `genblk1`, interface parameters | generate-scope naming of interface arrays (R9 class, not an unknown module) |
| UnsignedParam | gen_scope_array `genblk1` with module_inst `good` (G-3) | an unnamed generate `if` scope the base does not write (R9 class) |
| YosysTests/frontends/read_verilog_generate/top.v | ours has gen_scope_array `genblk2` (O+2) | unnamed generate block naming (R9 class) |
| Verilator/t_enum_name3.v | struct_var `PS` against our struct_net + cont_assign | a declaration's kind |
| Verilator/t_func_named.v | hier_path `s.j` argument against our folded constants | function call arguments |
| Verilator/t_dpi_qw.v | task `set_value` against our function | DPI import kind |
| Icarus/ivltests/contrib8.2.v | an interface port's net | interface ports |
| rand_const (uhdm2rtlil) | logic_var against our logic_net | a declaration's kind |
| Assertions | always/bit_typespec under module_inst '' | a module without a name |
| Verilator/t_mod_interface_array1.v | interface array's parameters, modport io_decls | interface arrays (pass 864's ground) |
| YosysTests/regression/issue_00111/top.v | a udp-shaped list of instances of a KNOWN module (`expand_key_128 a1(k0, ...), a2(...)`): golden ref_module with unnamed ports | known module (pass 864's ground) |
| Yosys/YosysTestSuite various/attrib05_port_conn.v | an attribute on an ordered connection of a KNOWN module `bar` (golden's ref_module with unnamed ports) | known module, R5 attribute |
| Icarus/ivltests/npmos2.v, rnpmos2.v | switch_array of a primitive array | primitives |
| Verilator/t_gate_implicit.v, Icarus/ivltests/test_mos_strength_reduction.v, vcd-dup.v | implicit nets of gate primitives (`bufif1 I2(RBL2, n3, 1'b1)`) and typespec parents | the primitive's implicit net |
| Unisim MMCME2/3/4_ADV.v | param_assign Rhs of a KNOWN module's override `ref_obj` against golden's constant | known module overrides (passes 859, 863, 865) |
| YosysTests/simple/zinit_error/synth.v, issue_00655 top (part) | `attribute` under a logic_net | attributes on nets |
| RiscV | a port `ext_interrupts` of a known module, nets twice | a known module's ports |
| UtdSV/lsu_qdp1.v (part) | O+18 unparented constants at 1510-1516 | after M1 |

Order of the mechanisms by rows they would convert: M1 (up to 44 UtdSV
tests and two more), M2 (up to 27), then M3, M4, M5 (one to three each).

### 0.3 The grid of actuals on the base (scratch, both views)

The held-out grid of pass 858's verifier, rebuilt (`gen866.py`): 61 actual
forms x (unknown `foo` named, unknown ordered, known `bar` named) plus 9
forms in a generate loop (unknown, known). On the base, the known writer is
STRICT_EQUAL on 52 of the 61 named forms in the definition view; the stub
on 19 (it abstains on every form golden reduces). The forms where the
known writer is not equal either (named, and the stub's pass may not
change): `bitexpridx` `v[LP+1]`, `bitlitexpr` `v[4-1]`, `bitofpar` `PV[1]`,
`constcall` `f(2)`, `memberpar` `SP.f`, `pkgparam` `pkg::PP`, `sysclog`
`$clog2(4)`, `intinit`, `realinit`.

## Step 1: the laws (M1 and M2; M3, M4, M5 left)

The grid grew to 250 cells a view (`gen866.py`, scratch): the 61 actual
forms plus six of the rows' (`{P{a}}`, `{2'b00, v[4-1:2]}`, `{{2 {a}}}`,
`v[P+1:0]`, `{P{v[1:0]}}`, `~(P + 1)`) x (unknown named, unknown udp-shaped
ordered, known named), 15 forms with ONE ordered actual (unknown, known), 9
generate-loop forms (unknown, known), 26 named overrides of the unknown
module. Each cell in both views through the gate's chain (uhdm-cmp, then
the strict comparator), base binary against the pass's.

### M1: one writer of a port's high connection

The known instance's port is written by emitInstance's connection arm:
the elaborated connection window (`elabConnEmit21`, `connRoot668v`,
`connHome692`, `connFromBind84`, `hpConnPortFull752`), the bare-name folds
(the enum constant and § connActualParamFold, inline in the arm), emitExpr,
then the reduce after the compile (§ hcConcatReducesWhole814, inline in the
arm, and hcConstFolds809). The stub (stubConnPorts307) called emitExpr
outside that window and folded nothing. The two inline blocks are now
functions (connNamedConstFold866, which reads parameters through
paramReadConst866; hcConcatFolds866) that the known arm calls where it had
the blocks (its bytes unchanged: every K cell, both views, byte-identical
to the base) and the stub's port calls through stubActualExpr866 and the
two reduces after its compile.

- § stubActualConnWindow866 (R11U866_STUBWINDOW_OFF): the stub's actual is
  written by the known writer's window and reduces; not on a udp-shaped
  statement (the udp_instantiation road's terminal keeps its operation:
  W/w19).
- § stubReducedActualWritten866 (R11U866_STUBREDUCE_OFF): pass 858's
  abstention (`stubActualFolds858`: the whole stub is not written when an
  actual reduces) is lifted where the window writes golden's object, a
  recursive predicate over the actual (stubActualWrites866). Its clauses
  and abstentions are CLAUSES' lines; each abstention is a form whose
  window object is not golden's (and for six of them a known instance's
  port is not golden's either: the two writers stay equal).

### M2: the named overrides

- § stubOverrideParamRead866 (R11U866_OVPARAM_OFF): an override that is a
  bare parameter is the parameter's elaborated param_assign constant (the
  same read as a bare name at a connection: paramReadConst866).
- § stubOverrideBinValue866 (R11U866_OVBIN_OFF): a binary literal wider
  than 64 bits, and a concatenation of sized literals and parameters, is the
  stored Value's binary form.

### The grid after the laws (final binary)

| view | right on base and after | wrong on base, right after | wrong on base and after | right on base, wrong after |
|---|---|---|---|---|
| definition | 117 | 72 | 68 | 0 |
| elaborated | 117 | 75 | 65 | 0 |

Cells with an object key neither golden nor the base has (idlist23
multiset, ours minus golden-or-base): 0 of the 514 cell-views (an earlier
build without the predicate had 58; every one is now an abstention). The
same count over the pass's 54 cases: 0 of 108.

`R11U866_OFF=1` gives the base's bytes on all 514 cell-views; each switch
gives the base's bytes on its own cases (W: STUBWINDOW_OFF and
STUBREDUCE_OFF 42 of 42, P: OVPARAM_OFF 20 of 20, B: OVBIN_OFF 16 of 16).

### Neighbours, byte for byte against the base

Every dut.sv of the probe directories of passes 21, 54, 66, 84, 152, 307,
527, 668, 692, 752, 809, 814, 841, 858 (implementer and verifier; 2051
cases, both views, 4102 runs): byte-identical but ten runs, the five
residue cases of pass 858 this pass converts (tools/probe/r11u858repro
cases R/q01_param_actual, R/q04_literal_concat_actual,
R/q09_param_index_actual, U/p09_param_ref and tools/probe/v11u858repro
cases L/n_neg: each STRICT_EQUAL against its golden in both views now). 56
runs (pass 527's CA and TA cases) write no database with either binary
(exit 3, both).

## Step 2: the rows after the laws

The surelog stage on the final binary (`tests/sweep.sh --corpus surelog`
through heavy.sh, once): 66 tests convert in both modes (132 CONVERSION
lines), 65 of the rows file and UtdSV/scbuf.v (a stub pass 858 abstained
on, `{...}` of literals). Every converted row reads CMP_EQUAL with the
strict comparator equal. 25 more tests moved bytes without converting
(both modes where they have a database): 22 Unisim tests (BITSLICE_CONTROL,
CMAC, CMACE4, GTHE3_CHANNEL, GTHE3_COMMON, GTHE4_COMMON, GTYE3_CHANNEL,
GTYE3_COMMON, GTYE4_COMMON, HBM_ONE_STACK_INTF, HBM_TWO_STACK_INTF, HSDAC,
ILKN, ISERDESE3, OSERDESE3, PCIE_3_1, PCIE40E4, PCIE4CE4, RX_BITSLICE,
RXTX_BITSLICE, TX_BITSLICE, TX_BITSLICE_TRI), UtdSV sctag_snpdp and
sparc_exu_shft, YosysTests issue_00810 Master_AXI_Read_Data_Channel. On
each the keys only golden has fall (HSDAC G-127 to G-4, sctag_snpdp G-148
to G-44, Master_AXI_Read_Data_Channel G-3 to G-0, the strict comparator's
difference left) and the keys only ours has stay as they were; no object
key neither golden nor the control's database has, in any of the 50
row-modes (idlist23 multisets). The one regression line of the stage,
Earlgrey_f49474bc default CMP_NOTEQUAL to SLANG_CRASH (signal 9), is the
kernel's global out-of-memory kill of the run (kernel log 00:47:43:
`Out of memory: Killed process (final.bin) total-vm:6441176kB,
anon-rss:3305812kB`, constraint none, global_oom): the machine's memory
under the other agents' work, not a death of the binary (the testflags
run of the same row in the same stage reads CMP_NOTEQUAL).

The uhdm2rtlil stage (after the laws, same binary): regressions=0
conversions=0 changes=0 (rand_const, the one uhdm2rtlil row of the file,
is not this pass's).

### The rows left

| row | mechanism | what stands |
|---|---|---|
| UtdSV/sctag_snpdp.v | M1 | `instr0[\`JBI_HDR_SZ-1]`: a select index that is an operation (abstention, A/a05: golden folds the index in both views; the known writer is not golden's either) |
| UtdSV/sparc_exu_shft.v | M1 | `{48{1'b0}}` inside a concatenation: a replication of literals (abstention, A/a08: golden folds it to one constant with a ref_typespec named after the port onto an unnamed int_typespec) |
| Verilator/t_param_first_a.v | M1 | `varwidth[X:0]`: a part-select with a parameter bound (abstention, A/a06: golden's bound is the param_assign's clone, written for a known port by the part-select bound fold inline in emitInstance's arm, § hcBareBoundPaClone809 at foldBareParamBound; not shared yet) |
| Unisim/verilog/src/unisims/RFADC.v | M1 | `real` variables with initializers (abstention, A/a02: golden's high conn is the declaration's own initializer object, shared) |
| UtdSV/efc_lib.v | M3 | the definition view's module_array of an unknown instance array (not taken) |
| UtdSV/fpu_in_ctl.v | M5 | `dff_s #16 name(...)`: the statement is no HierarchyInstantiation (not taken) |
| Verilator/t_lint_implicit_port.v, Icarus/ivltests/sp2.v, YosysTests/regression/issue_00655/top.v | M4 | the implicit net (location, udp-shaped statement with an override), not taken |
| the 17 rows of 0.2's second table, YosysTests/simple/zinit_error/synth.v | not this pass | as 0.2 says |

### Prediction of the gate's movers (written before the gate)

- surelog: conversions=132 (the 66 tests above, both modes), regressions=0
  (Earlgrey_f49474bc can again be killed by the machine: if so it is the
  same out-of-memory kill, read in the kernel log).
- uhdm2rtlil: regressions=0 conversions=0.
- probe: the pass's 39 cases EQUAL (new rows, no regression).
- svtests: regressions=0, conversions=0 (no sv-tests row of the base stands
  on an abstained unknown-module stub that I know of; a mover there is read
  against its golden).

## The gate (final binary; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

| stage | regressions | conversions | other |
|---|---|---|---|
| probe | 0 | 0 | only-fresh=39 (the pass's cases, all EQUAL); evidence cells: 4 deaths, the four known in results/known_deaths.txt (inside pinned slang) |
| surelog | 0 | 132 | the 66 tests of step 2, both modes |
| uhdm2rtlil | 0 | 0 | |
| svtests | 0 | 0 | |

As predicted. No independent verifier ran in this checkout (the master
assigns one).
