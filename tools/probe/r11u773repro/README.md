# r11u773repro: the UVM chain with passes 769, 770 and 771 together

Base: the pushed head plus passes 769, 770 and 771 as delivered (a local
commit). Implementer pass. No independent verifier has run yet; the master
assigns one.

## Step 0: the 156 UVM rows of sv-tests on the base

- 10 read STRICT_EQUAL: the eight uvm_classes_2 rows, apb_protocol_monitor
  and uvm_files.
- 117 pass uhdm-cmp. All of them have the same first strict field: the
  `file` of enum_typespec `uvm_pkg::uvm_door_e`. Golden reads
  uvm_reg_block.svh 2293:47-57; ours reads the typedef's own
  uvm_reg_model.svh 181:4-186:17.
- 29 fail uhdm-cmp:
  - 20 at ref_typespec `<pkg>::uvm_re_match::retval` and 8 at
    packet_out/packet_in (pass 772's);
  - 1 at `package: uvm_pkg`, uvm-examples/uvm_param_vif_config_db, which
    failed the same way before 769.

No interaction between the three passes. Against pass 769's, 770's and
771's own final tables, no row that passed uhdm-cmp or read EQUAL there
fails here.

The `--max 50` lists on urandom_1, property-uvm and uvm_agent_class_0 hold
only `uvm_door_e` objects: 4, 12 and 4 objects, at depth 4-6.

## § clsOobEnumParamCloneFollows773

src/UhdmExporter.cpp: the class-method branch of the typedef writer loop and
a design-final drain beside § elabCopyFollowsOutsideMove766's. Switch
`R11U773_OOBPARAMCLONE_OFF`.

The objects are the copies of uvm_pkg's
`parameter uvm_door_e UVM_DEFAULT_PATH = UVM_DEFAULT_DOOR` under the module:
`work@top.UVM_DEFAULT_PATH`, its param_assign's value, and the
definition-module copies.

Why golden reads 2293:47:
- `uvm_door_e` is named by a formal of the OUT-OF-BODY definition
  `function void uvm_reg_block::set_default_door(uvm_door_e door)`.
- That definition is a package item. It moves the DEFINITION listing of the
  typedef at the package's compile, the last such formal in source order.
- The classes' prototypes move the ELABORATED object at the class compile
  (law tfArgClassMethodOrder176).
- Surelog compiles every package before any module. So a module's copy of a
  package parameter typed by that enum clones the moved definition listing.
- A module's OWN parameter is cloned from the elaborated object, which by
  then carries the class prototype's span.

This is the class and out-of-body twin of law
pkgEnumTfArgParamCloneFollows574 (a package function's formal). Its
own-parameter half is the inside-writer twin of law
elabCopyFollowsOutsideMove766. It is not the mechanism of law
pkgTopTdVarDimEnd770 (770 is the write-time end stretch from a package
variable's dimension). Pair D/d06 shows this: a package variable of the
enum with an out-of-body formal reads equal on the base, so the
out-of-body move alone does not reach a non-parameter copy.

Cases are under tests/probe/r11u773repro/cases/D. All are STRICT_EQUAL in
the four modes on the final binary. Each case's clause is in CLAUSES.

| case | shape | base | final |
|---|---|---|---|
| d01 | package parameter, out-of-body formal | line | EQUAL |
| d02 | in-body method only | EQUAL | EQUAL |
| d03 | out-of-body definition in an included file | file | EQUAL |
| d04 | module's own parameter | line | EQUAL |
| d05 | two out-of-body definitions, the last wins | line | EQUAL |
| d06 | a package variable, no parameter | EQUAL | EQUAL |
| d07 | two instances of an importer | line | EQUAL |
| d08 | own parameter, in-body only | EQUAL | EQUAL |
| d09 | imported and own parameter in one module | line | EQUAL |
| d10 | out-of-body return type only | EQUAL | EQUAL |
| d11 | out-of-body task formal | line | EQUAL |
| d12 | interface importer | line | EQUAL |
| d13 | importing package with its own parameter | line | EQUAL |

Every cell's Surelog log is free of `ERR:` and `SNT:`, and every slang
log is free of `error`.

With `R11U773_OFF=1` set, all 52 cell databases read STRICT_EQUAL to the
base's.

In ours, the copies of an importing package (d13) share one object, hung
at the instance. The law moves that object only when every reference to
it is a copy of the same kind.

## Rows after the law

These are the 156 UVM rows of sv-tests, run on the scratch binary that
carries this law alone on the base:

| | base | after |
|---|---|---|
| STRICT_EQUAL | 10 | 127 |
| pass uhdm-cmp, not strict-equal | 117 | 0 |
| fail uhdm-cmp | 29 | 29 |

All 117 conversions are the rows whose first difference was `uvm_door_e`.

The 29 rows that still fail all stop at pass 772's heads:
- 21 at ref_typespec `<pkg>::uvm_re_match::retval`;
- 5 at packet_out and 3 at packet_in.

uhdm-cmp reports uvm-examples/uvm_param_vif_config_db at `package:
uvm_pkg` because it pairs the wrong package after a failed match. The
strict walk (it continues past stage one) finds that row's first
difference at ref_typespec `sfr_agent_pkg::uvm_re_match::retval`, where
ours has the int_var `retval`. It is a retval row.

Suite rows on the scratch binary read STRICT_EQUAL with database bytes the
same as the base's: SimpleUVM, SeqDriver, ApbSlave, Scoreboard and MiniAmiq
(default), the testflags rows, and BuildUVMPkg in both modes.

The pass stops here, as the brief directs: the 115 rows read EQUAL. No
second cause is in this pass's scope. The next cause on every row left is
pass 772's.

## Dependence on passes 769 and 771 as delivered

No object this law writes depends on how module copies share a typespec.
The law only re-spans enum_typespec copies under parameters and
param_assign values; its cases hold no class copy.

Whole rows are another matter. The 117 rows pass uhdm-cmp because of 769
and 771 as delivered: impCopySpecShared771 and the module-copy pair of
769. When the verified 769 (with impCopyVarSpecShared769v) and the
verified 771 are in the base, the rows must be measured again. Any mover
then is a class_typespec under the module's copies, not a `uvm_door_e`
object.

## Gate (probe, surelog, svtests on final.bin, the scratch binary above)

The gate exits 1. The probe stage reports regressions=13, conversions=6 and
changes=4, plus the fresh cases of passes 769, 770, 771 and 773.

These 23 movers are the base's, not this law's. Each of the 23 cases was
run in the four modes on base.bin and on final.bin: all 92 database pairs
read STRICT_EQUAL to each other.

The 13 regressions are endline and endcol fields on cases of r10sd10,
r11u280 and r11u285. That is the end-stretch family of
pkgTopTdVarDimEnd770 as delivered; its verifier changed that law before
landing.

The other stages:
- surelog: regressions=0, conversions=0.
- svtests: regressions=0, conversions=125, as predicted.

## Content scan (against control/base768, the pushed head without 769, 770 and 771)

Content moved in 126 rows; the rows are listed in scratch/A/p773/scan.txt.
The scan reads 34 NOT_EQUAL and 18 STRICT_NOTEQUAL.

- 23 are the probe movers of the gate. They are the base's (base.bin and
  final.bin give STRICT_EQUAL databases on all 23).
- The rest are sv-tests UVM rows:
  - the 125 conversions;
  - the 29 open rows at pass 772's heads, whose content the chain moved.

One open row was checked for this law's share. On
uvm-examples/uvm_param_vif_config_db, with the strict walk compared to
golden up to its divergence:
- base.bin differs at 3 objects: two `uvm_door_e` enum_typespecs and the
  retval ref_typespec;
- final.bin differs at 1 object: the retval ref_typespec.

So in that row the law moves objects toward golden only.

## Gate prediction (written before the gate)

- probe: the 13 cases of D as fresh STRICT_EQUAL rows, beside the fresh
  cases of passes 769, 770 and 771 (the base's). No regression expected.
- surelog: no mover. The suite rows' bytes are the base's.
- svtests: 125 UVM rows convert to EQUAL (the baseline holds 2 of the 127
  as EQUAL: apb_protocol_monitor and uvm_files). 117 of them are this
  law's. 8 are the base's: the eight uvm_classes_2 rows.
