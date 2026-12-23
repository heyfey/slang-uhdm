# Pass 739: the bare copies of package typedefs and of compilation-unit parameter types

Targets: the UVM rows of the Surelog suite: SimpleUVM (both modes),
Scoreboard (default; its test flags make slang reject the sources),
BuildUVMPkg (both modes).

## Census of SimpleUVM (default mode, base 333323b29), the vis keys

Key distance as nearvis measures it: `all=` keys (kind, name, line:col,
parent kind and name) not shared with golden, `vis=` the same keys without
the parent. Base: all=7937 vis=3251 (golden-only 3178, ours-only 73).

| # | Cause | vis keys | Minimal source | Status |
|---|---|---|---|---|
| A1 | the bare copy of a package vector typedef (uvm_reg_data_t, uvm_reg_addr_t, uvm_reg_cvr_t, uvm_reg_byte_en_t, uvm_bitstream_t) shares the listing's range; golden's copy owns its range, constants and operations | ~1340 | `cases/td/local` | § lawSCopyOwnsRange739 |
| A2 | one copy serves every declaration of the typedef; golden makes one copy (with its own alias reference) per declaration | ~1380 | `cases/td/local2` | § lawSCopyPerDecl739 |
| A3 | the per-reference clone of an out-of-body method's return variable binds the shared copy; golden gives each its own copy and an alias chain named by the variable | ~165 | `cases/rv/oob` | § retNameRefChain739 |
| B | a package parameter imported into `$unit` (and into a `$unit` class's import copy) shares the package's int/string/vector typespec; golden clones it under each copy's reference | ~395 | `cases/up/int1`, `cases/up/unitcls` | § unitImpParamTsOwnCopy739 |
| C1 | ours-only `class_typespec` keys (39, e.g. `rsp_type`) | 39 | not reduced | open |
| C2 | ours-only `array_typespec` (15) and `string_typespec` (9) keys | 24 | not reduced | open |
| D1 | the copies `typespec_member` holds: golden parents them at the member, ours leaves them unparented (parent only, not in vis) | 0 vis | `cases/td/member2` | open (parent only) |
| D2 | the foreach loop variable over a formal array binds the formal's copy in golden | ~10 | `tools/.../td/foreachloc` | open |
| D3 | `uvm_reg_cvr_t` copies inside operations (lines 105, 1406, 1897) | ~20 | none | open |
| D4 | enum- and struct-typed `$unit` parameters (golden copies the whole chain) | few | `cases/up/enum1`, `tools/.../up/struct1` | abstained |

Ten largest causes measured: A1, A2, B, A3, C1, C2, D3, D2, D4, D1.

## Results per law (default mode; testflags reads the same where slang accepts)

vis with every law of the pass on, and with one switch off:

| Row | base | all on | COPYRANGE off | PERDECL off | RETREFCHAIN off | UNITPARAMTS off |
|---|---|---|---|---|---|---|
| SimpleUVM | all=7937 vis=3251 | all=4819 vis=119 | all=6157 vis=1457 | all=6184 vis=1500 | all=5071 vis=283 | all=5215 vis=513 |
| Scoreboard | all=7971 vis=3219 | all=4855 vis=87 | | | | |
| BuildUVMPkg | all=8213 vis=3537 | all=5212 vis=596 | all=6694 vis=2078 | all=6716 vis=2040 | all=5473 vis=763 | all=5212 vis=596 |

Verdicts: SimpleUVM d/t, Scoreboard d, BuildUVMPkg d/t stay CMP_NOTEQUAL
(first divergence `decompile:`), Scoreboard t stays SLANG_REJECT.

BuildUVMPkg's ours-only count rises 320 to 373: its base was 207
`ref_typespec '' 0:0` short of golden, which hid 39 surplus ones elsewhere in
the parent-free multiset; the laws add 246 where golden has 245 more, so the
rise is the exposure of a base surplus, not an over-production.

## Laws

| Law | Switch | Site |
|---|---|---|
| § lawSCopyOwnsRange739 | R11U739_COPYRANGE_OFF | TypeEmit.cpp ranges18 of bareScalarTdCopyOfFresh16; UhdmExporter.cpp copy223 |
| § lawSCopyPerDecl739 | R11U739_PERDECL_OFF | TypeEmit.cpp rebind records the reference; UhdmExporter.cpp final739 splits |
| § retNameRefChain739 | R11U739_RETREFCHAIN_OFF | UhdmExporter.cpp final739 |
| § unitImpParamTsOwnCopy739 | R11U739_UNITPARAMTS_OFF | UhdmExporter.cpp final739; ModuleEmit.cpp importParamCopy82 / importPaCopy82 record the class copies' references |

`R11U739_OFF` gives the base's bytes: 70 cells x 2 modes byte-identical with
the base binary.

Clauses, pairs and abstentions: `CLAUSES`. Every probe case under
`tests/probe/r11u739repro/cases/` is STRICT_EQUAL in both modes with the law
(nearvis n=0, idnew over=0, lcobjects go_n=0). Residues under `cases/` here:
td/foreachloc, td/genfor, td/genif, td/ifcvar, td/localfn, td/modfn2,
td/modfnloc3, td/modnet, td/modvar1, td/modvar2, td/pkgfnfn, td/portelem,
up/int1cls, up/struct1. Each moves toward golden or stays (over=0); none is
worse in the order-free dump distance.

No independent verifier has run yet (the verifier's pass follows).

## First gate (binary before the separator clause)

Probe stage read regressions=2: r11u644 RV/rv06_bit_td and RV/rv12_int_td,
EQUAL to STRICT_NOTEQUAL fullname(2). The return-name chain of a module
function is named `work@top.f.f.t_t` in golden; ours joined with `::`. The
separator is now the variable's own (a dot for a hierarchical name, two
colons otherwise; clause in `CLAUSES`), and all of r11u644's RV cases read
STRICT_EQUAL in both modes again, most of them nearer golden by keys (rv06:
p=18 to n=6). Surelog and uhdm2rtlil stages read regressions=0 conversions=0.
The gate below is the second one, on the final binary.

## Prediction of the gate, written before it ran

No status change in any baseline row (regressions=0, conversions=0): the UVM
rows keep other differences (C, D). Content movers: every row with a package
vector typedef bound by two or more declarations or by a local/formal of a
class method, or with a package parameter imported into `$unit`: the UVM
rows (SimpleUVM, Scoreboard, BuildUVMPkg, MiniAmiq, Rggen, SeqDriver, and the
other uvm-based rows), and package-heavy designs (Earlgrey_0_1, Tnoc,
BlackBePipeInt and similar).

## Gate (final binary; probe, surelog and uhdm2rtlil stages): exit 0

- probe: regressions=0 conversions=7 changes=0 only-fresh=56 (this pass's
  cases). The conversions were not predicted: r11u468 SP/sp07, r11u474 RG/rg11,
  r11u478 AP/ap02 and AP/ap04, r11u513 PC/pc08_type_id_create and
  PC/pc26_no_own_method, v11u474 VC/vc05 (all STRICT_NOTEQUAL depth(1) to
  EQUAL).
- surelog: regressions=0 conversions=0. Earlgrey_0_1 testflags read
  CMP_NOTEQUAL, not TIMEOUT.
- uhdm2rtlil: regressions=0 conversions=0.

Content scan against the control sweep of 333323b29: 32 rows moved.
- Surelog suite: SimpleUVM d/t, Scoreboard d, BuildUVMPkg d/t, MiniAmiq d/t
  and SeqDriver d/t. MiniAmiq goes from vis=10481 to 4633 and SeqDriver from
  9573 to 4649; their ours-only counts do not change.
- uhdm2rtlil: const_func_case_chain d/t and pkg_class_only d/t. Not predicted.
- 19 probe cases. All of them still read EQUAL to golden.

Predicted but did not move: Rggen, Earlgrey_0_1, BlackBePipeInt and Tnoc
(their bytes are the base's).
