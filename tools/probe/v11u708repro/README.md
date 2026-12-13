# Pass 708, verifier (v11u708repro)

Base 3a027a8e6 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch was verified in place, in the implementer's
worktree. The verifier ran in the same tree, so it is not independent of
the implementer's tree state. All numbers below are from the verified
binary, in both modes (default and `--elabuhdm` against Surelog
`-elabuhdm`), unless a line says otherwise.

## Verdict per law

| Law | Verdict |
|---|---|
| § defGenLpPathSel708 | ACCEPT |
| § genLpNamedDimsTdClone708 | ACCEPT-WITH-FIX (§ genLpPkgTdNamedBareAbstains708v, § genLpNdCloneRefNames708v, § genLpDefWholeMemAbstains708v) |
| § genLpElemSelMemberClone708 | ACCEPT-WITH-FIX (§ genLpElemSelQualBaseOnly708v, § genLpPkgTdNamedBareAbstains708v) |
| § phantomKeepsAsmImportConst708 | ACCEPT-WITH-FIX (§ phantomImportCopyOrphanPa708v, § phantomKeepsAsmImportConstOnce708v) |

The converting row, uhdm2rtlil stamped_gen_param, reads STRICT_EQUAL on
the verified binary in both modes: 1092 objects default, 1002 testflags.

## The master's items

The distance is the order-free distance: the multiset of dump lines with
`id:N` normalised and indentation stripped. "gmiss" counts golden's
objects that ours lacks. "beyond" counts our objects that golden lacks.
Both are counted by idlist key. Each triple reads golden / base / patched.

1. **m02, the key above golden's and the base's count.** The key was
   `logic_typespec 'pa::row_t' 0:0 ^ref_typespec`, counted 0 / 1 / 13.
   - It comes from § genLpNamedDimsTdClone708. With its switch off the
     key is gone.
   - The spelling that makes it is the bare `row_t` that the module
     reaches through `import pa::*`.
   - Golden then locates the package typedef L at the FIRST bare use
     (21:16). Every clone of L, the interface's qualified `pa::row_t`
     clones included, carries that location: golden writes 15 objects
     keyed `'pa::row_t' 21:16 ^ref_typespec`. Golden names the object
     `pa::row_t`, with the location of the use. It does not use the
     bare name.
   - Minimal pair: U u07 (`import q2::*;` with `q2::row_t`; golden's
     clone is unlocated; STRICT_EQUAL) against U u02 (the same with
     `row_t`; golden's clone is at 9:16 and its definition view writes
     an unsupported_typespec).
   - Fix § genLpPkgTdNamedBareAbstains708v (`R11V708_NDUNQUAL_OFF`):
     both views of the named-dims law, and the element-select law,
     abstain when L is named bare anywhere outside its package (a
     syntax scan).
   - m02 now: ABOVE 0, distance 5889 / 5830 (base 5889), gmiss 896 →
     885, beyond 106 → 95. The patched-only distance of the
     implementer's binary was 3486, but that came with the 13 misnamed
     objects.
   - Next hypothesis (not taken): locate the clone at the first bare
     use.
2. **m04, the phantom law that does not fire.**
   - In m04 the parent `top` also has `import cfgp::*`. The older
     phantomKeepsImportUnderNamedParent643 (pass 643) (parentSeesName643) keeps
     the import's Rhs first, so the 708 branch, an `else if` after it,
     never runs. This is not a refusing clause of 708.
   - Taken apart: P p02 is the child under a top without the import;
     the law fires there. P p06 is the same with `module top import
     cfgp::*`; it gives the base's bytes. The first divergence of p06
     is the parent's OWN import copies of the package parameters,
     folded INT:8 and INT:2176 where golden writes BIN. That divergence
     is older and lies outside the phantom.
   - The law has a strictly equal case: P p03 (`parameter user_cfg_t
     UserCfg = cfgp::UserCfg`, one call), STRICT_EQUAL in both modes
     (CMP_FAIL on the base).
   - The import-copy parent is fixed (§ phantomImportCopyOrphanPa708v).
     Golden keeps the import copy as the Lhs of an unparented
     param_assign. Every key of p03 at 22:25 and 22:35 is now golden's
     count (`param_assign ^-` 1/0/1, `parameter ^param_assign` 1/0/1,
     `constant ^param_assign` 3/1/3). On the implementer's binary the
     copy sat at `^module_inst` with a full name.
   - Three instances (F f17): golden keeps ONE import copy. Fix
     § phantomKeepsAsmImportConstOnce708v makes the law fire for the
     first instance of a definition only (residue A on f17).
   - The law is kept: no row is lost with it, and ff_nested_cfg_guard
     moves closer (3282 / 2922, against 2998 on the implementer's
     binary, with no key above).
3. **The elem-select clone's reach.** On stamped_gen_param (default),
   golden / base / patched:
   - member copies `typespec_member 'UnitTypes' ^struct_typespec`
     4 / 2 / 4, with their refs 4 / 2 / 4;
   - the member's `logic_typespec 14:5`: 1 / 1 / 1;
   - bare `logic_typespec 'row_t' 0:0 ^ref_typespec` 2 / 0 / 2, with
     ranges 2 / 0 / 2 and refs 2 / 0 / 2;
   - `ut_e` copies 22 / 2 / 16 (older).

   The unreach tool lists 0 objects in all three files. The chain is
   reached from the value constant's ref_typespec (its actual is the
   `row_t` copy), and upward by parent: elem ref, member logic_typespec,
   member ref, member copy, the package struct. That is the same
   chain golden builds. No key is above golden's.

   Shapes (m01, default): `row_t` 6 / 0 / 3, `pair_t` 6 / 0 / 3, member
   copies 8 / 2 / 5. Every key is at or under golden's.
   - UT, generate-for of 3 iterations read by a child override: fires,
     3 chains.
   - PR (`ALT.Pairs[grp % 2]`): fires.
   - UNT (`logic [5:0]`) and P2 (nested generate): both are read by a
     continuous assignment, so they abstain.
   - Golden boundary for the assignment reader: S s01 (no reader:
     golden builds the chain) against S s02 (`assign o = UT`: golden
     builds none). Both are STRICT_EQUAL. So the abstention under a
     reader is golden's own boundary.

   m03:
   - golden writes no bare `row_t` chain at all (every localparam is
     read by an assignment);
   - TOPL, at module level, abstains, and golden writes no chain there
     either;
   - `rest`, a select of a select, abstains.

   First divergence, both modes: m01 is CMP_FAIL at the `leaf`
   module's `'0` default typespec (older). m03 is CMP_FAIL (older). In
   both, every key is at or under golden's. Distance: m01 6464 /
   3343, m03 1124 / 330, both modes alike.
4. **Pairs and the 13 probe movers.** All implementer pairs were rerun
   in both modes, on the pristine binary and the verified one. Every
   implementer case under tests/probe is STRICT_EQUAL in both modes.

   All 10 conversions and 3 changes are moved by `R11U708_GENLPSEL_OFF`
   alone (§ defGenLpPathSel708). No other switch touches them. They are
   the law's statement: the definition-view generate-block parameter
   whose right side is a path, written by the SEL writer. The paths
   take these forms, with or without a select:
   - `q2::IMPL.v`, `HCF.dep`;
   - `CFG.d[i]`, `CFG.d[3]`, `CFG.e[1:0] * 3`;
   - `Cfg.A / Cfg.B`, under an operation.

   The 3 changes (ip07, b37, b41) go from col to fullname(1): a
   ref_typespec named `work@top` / `work@dut.k0` where golden has
   none. The base already has that difference (strictcmp `--max`).

   The verifier found two new golden boundaries:
   - the element-select law fired with an unqualified struct base
     (`IMPL.M[g]` through the import), where golden builds no chain:
     member copies 13 / 13 / 15 on the implementer's binary. Fix
     § genLpElemSelQualBaseOnly708v (`R11V708_ESUNQUAL_OFF`), pair U
     u08 / u09;
   - the definition view of the named-dims law bound L on a WHOLE
     member value, where golden binds the member's typespec 6:5: A a14
     distance 512 → 522, B b02 584 → 594. Fix
     § genLpDefWholeMemAbstains708v (`R11V708_DEFWHOLEMEM_OFF`); a14
     is now 512 → 499.
5. **Switch-off identity.** Measured on 125 distinct cells (the
   implementer's and the verifier's cases, the master's four cells and
   the 13 moved probe cases) and on 18 suite-row runs. The rows are the
   six suite rows whose sources hold a generate localparam valued by a
   select of a package parameter (EarlgreyPackParam,
   PackedTableFlatSelect, PkgConcatParamFold, pkg_concat_param_default,
   pkg_table_flat_multi_index, stamped_gen_param; grep of both suites
   through fence.py), plus ff_nested_cfg_guard,
   struct_array_param_pattern and struct_param_indexed_member_read, in
   every mode the gate runs.
   - `R11U708_OFF=1` gives the pristine binary's bytes on 125/125 cells
     in each mode and 18/18 rows.
   - `R11V708_OFF=1` gives the implementer's binary's bytes on 125/125
     and 18/18.
   - Cells changed by each switch alone, per mode, with the rows it
     moves:

     | Switch | Cells | Rows moved |
     |---|---|---|
     | GENLPSEL | 67 | stamped |
     | GENLPNAMEDDIMS | 46 | stamped |
     | ELEMSELCLONE | 29 | stamped |
     | PHASMCONST | 12 | ff_nested |
     | NDUNQUAL | 3 | none |
     | ESUNQUAL | 1 | none |
     | NDREFNAME | 46 | stamped |
     | DEFWHOLEMEM | 2 | none |
     | PHORPHAN | 12 | ff_nested |
     | PHONCE | 1 | none |

   No other row moves under any switch.
6. **Object identity on stamped_gen_param** (default):
   - distance 1651 / 804 (patched STRICT_EQUAL);
   - gmiss 217 → 74, beyond 10 → 2, totals 738 / 531 / 666;
   - unreached 0 / 0 / 0, no key above.

   The remaining key differences are objects the comparators do not
   read (`ut_e` copies, older). The implementer's six `--parent 3`
   differences are the base's. The parent-only class was checked on P
   p07, which is equal before and after and shows the same
   member-default-constant parent class: it is older than the pass.
7. **The gate.** See below.

## Residues (A lines in CLAUSES)

- u02, u05, u10: a bare-named L. The laws abstain, and golden's clone
  is located at the first bare use.
- p00 / f09: two fullnames. Golden's orphan constant reads a deep struct
  copy with references named `cfgp::cfg_t.u`. A copy built for it is
  not kept by the collection; tried, no byte moved, so it was taken out.
- f17: a later instance of a definition abstains from the phantom law.
- p06 / m04: the parent imports the package. 643 decides there, and the
  first divergence is older.
- f12: one member-default constant copy, 0 / 2 / 3.
- u08: one ref key, 5 / 8 / 9, from four older located `row_t` copies.
- b12: one range beside an older stray `q2::ut_e` copy.

## Where 704 and 708 meet

genLpTableSelElemTs704 (pass 704) (main checkout, src/ModuleEmit.cpp, read only)
fires only on a localparam declared with a PREDEFINED INTEGER type
(`int unsigned`). Its value must be an element select chain whose base is
a NamedValue packed-array parameter, read by a continuous assignment
(`caRead9 && !bare9`).

The 708 laws need other forms:
- § genLpNamedDimsTdClone708 needs a declared type that is a package
  TypeAlias in namedDimsL695;
- § genLpElemSelMemberClone708 needs a MemberAccess base, and it runs
  only while `gl.crt` has no actual.

Both conditions separate the predicates: the declared type (integer atom
against typedef) and the select's base (NamedValue against MemberAccess).
No cell can satisfy both. At landing the hunks meet in the same drain
block of emitTopPorts. That is a textual merge only.

## Predicted movers (written before the gate)

- probe: the implementer's 10 conversions and 3 changes (r11u117 g13,
  r11u174 u14, r11u294 pf09 ps10 ps11, r11v174 b04, v11u294 vs23,
  v11u498 b27 b36 b38; changes r11u498 ip07, v11u498 b37 b41), and
  only-fresh entries for the implementer's 30 cases and the verifier's
  7.
- surelog: none.
- uhdm2rtlil: stamped_gen_param, default and testflags, conversions.
- svtests: none.
- Content movers without a verdict change:
  - ff_nested_cfg_guard, both modes;
  - in the probe set, only cases of this pass.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary (the downstream stage is the landing gate's). Exit status
0. Every mover is the predicted one:

- probe: `regressions=0 conversions=10 changes=3 only-fresh=37
  only-committed=0`. The 13 cases are those listed above, and all 37
  only-fresh cases read EQUAL.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`. The two
  conversions are stamped_gen_param, default and testflags, CMP_NOTEQUAL
  to CMP_EQUAL.
- svtests: `regressions=0 conversions=0 changes=0`. The one TIMEOUT row
  is already in the baseline.

## Content scan against the control sweep of 3a027a8e6

`scripts/content_scan.sh` compares the gate's databases with the control
sweep's. 255 pairs show content moved:

| Pairs | Rows | Verdict |
|---|---|---|
| 37 | the pass's fresh probe cases | ONLY_SWEEP |
| 13 | the probe movers above | STRICT_NOTEQUAL against the control (their old col and endcol differences) |
| 2 | stamped_gen_param | the conversion |
| 2 | ff_nested_cfg_guard | the predicted mover, closer to golden (item 2) |
| 201 | rows that read UVM, ibex or prim sources | NOT_EQUAL stage1 or STRICT_NOTEQUAL col |

The last group is `__FILE__` path noise, because the control was swept
from another tree. The pristine binary was rerun on each of those 201
rows in this tree, with the gate's own command line and working
directory:
- 45 reruns are byte-identical to the verified binary's database;
- the other 156 read STRICT_EQUAL under
  `uhdm-strictcmp --canon-fullname 2`.

So the pass moves no content there.

In the suite, the pass moves the content of stamped_gen_param and
ff_nested_cfg_guard only.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 702 to 710 (the
state header merged by taking both sides whole; the sources
applied without a conflict), built in the main tree, against the
binary of that head. Four held-out cells (`landing/`) and the
twenty cases of the ten clause pairs, default and `-elabuhdm`:
every run exits 0, no cell is further from golden than the base by
order-free distance, none holds fewer of golden's objects or more
objects beyond golden, no new object is unreached or without a
parent. Distance of the dumps to golden (base to patched; golden's
objects missing; objects beyond golden), default mode (the
elaborated mode reads alike):

| cell | distance | verdict |
|---|---|---|
| m01 a generate-for of three, two array members of two package struct parameters, a nested generate-for, a localparam typed `logic [5:0]` | 6464 to 3343 (974 to 484; 47 to 25) | CMP_FAIL |
| m02 the select spelled four ways (through a wildcard import, from another package, from the module's own parameter, with an expression index) and an interface | 5889 to 5830 (896 to 885; 106 to 95) | CMP_FAIL |
| m03 a generate-if with a literal index, a module-level localparam, a select of a select, two instances | 1124 to 330 (178 to 53; 66 to 42) | CMP_FAIL |
| m04 a child's own parameters defaulted to an import's function-built constants, overridden per instance | 3741 to 3741 (477; 84) | CMP_FAIL, the base's bytes |

m02 is the cell on which the implementer's binary wrote thirteen
typespecs named `pa::row_t` that golden does not have; on the
landing binary no key of it stands above golden's count (the laws
abstain where the typedef is named bare). m04 is decided by pass
643's law before this pass's (the parent imports the package
too). One named count: the first case of the qualified-base pair
(u08, a residue case) reads the key `ref_typespec` under
logic_typespec `row_t` at 9 where golden has 5 and the base 8,
both modes; the cell goes from 1379 to 975. The clause pairs read
as the laws state; the plain case of the phantom law stays
STRICT_NOTEQUAL on two objects by full name (golden reads a deep
struct copy that the collection does not keep), its orphan-copy
case is STRICT_EQUAL.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil stamped_gen_param converts (default and
testflags); ten open probe cases of passes 117, 174, 294 and 498
convert and three of pass 498 change their strict field from col
to fullname (all thirteen by § defGenLpPathSel708); 37 new probe
cases, all EQUAL; Surelog, the downstream stage and sv-tests: no
mover. Content scan against the sweep of the previous head: those
rows and the open row the pass moves nearer (ff_nested_cfg_guard,
both modes); every other database is identical.
