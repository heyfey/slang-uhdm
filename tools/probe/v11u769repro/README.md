# Pass 769, verifier (v11u769repro)

Base: the local commit 7f1ceeeddb (the pushed head 0ffcf95596, plus pass
767 as verified and pass 768 as delivered). The master moved the
implementer's patch onto this base. Its build is `rebased.bin`, the base's
build is `base.bin`, and the verified build is `verified.bin`.

Every cell runs with `--nobuiltin` in two views, against Surelog v1.96's
golden:
- the parse view (d);
- the elaborated view (e, `--elabuhdm`).

Objects are judged by identity: kind, name, line, and parent kind and name,
listed for golden, base and ours (`idnew.py`, the lcobjects counts `go`, `oo`
and `idnew`). A cell is a break when ours writes an object that neither
golden nor the base has, or loses one of golden's objects that the base had.

Surelog was never run on a UVM row or on BuildUVMPkg; their goldens come from
the cache. Every Surelog run of this pass was bounded (5 GB, 120 s).

## Verdict per law

| Law | Verdict |
|---|---|
| § impCopySpecSpanByView769 | ACCEPT-WITH-FIX. An initializer moves the end of the net's span (§ impCopySpecInitSpan769v). A package variable with one non-keyword argument and an initializer is not a delay, so it takes the copies (R11V769_PKGVARINIT_OFF, inside that law's abstention). |
| § impCopySpecPair769 | ACCEPT-WITH-FIX. Copies of one written type in one instance share one elaborated class_typespec and its pair (§ impCopyVarSpecShared769v); that covers two declarators and one local reached through several import paths. Two named exceptions: a top instance where the `$unit` wildcard import stands in the declaration's own file, and a chain of two importing packages. Under a `$unit` import the elaborated view now abstains, because UHDM's elaborator recursed without end and Surelog dies there too (§ impCopyUnitImportAbstain769v). A self-referential generic abstains for the same reason (§ impCopyElabCycleAbstain769v). |
| § impPkgPairFullName769 | ACCEPT. Grid C: the keyword, typedef, vector, string and two-argument forms; an import by name; two importing packages; a package importer beside a module importer. Every pair object reads golden's name. |
| § impPkgPairArgInstance769 | ACCEPT. The same cells, read by instance: a keyword argument's typespec carries the importing package; a typedef copy carries the home package's top package object. Enum and struct arguments (C/c01, c04) are residues of pass 762's package pair; neither law writes there. |

## Fixes (verifier's laws)

Every fix is in `git diff HEAD` and switched. `R11V769_OFF=1` turns off all
of them.

| Law | Site | Switch | Pairs |
|---|---|---|---|
| § impCopySpecInitSpan769v | src/ModuleEmit.cpp `impCopySpec769` | `R11V769_INITSPAN_OFF` | B/b01 against b02; D/d06 against B/b15; D/d05; A/a02 against a01 |
| (package variable initializer, inside § impCopySpecSpanByView769's abstention) | the same function | `R11V769_PKGVARINIT_OFF` | A/a03 against a04 |
| § impCopyVarSpecShared769v | src/ParamEmit.cpp emitPackageVar hook. State in src/law/LawState.h: `impCopyVarSpec769v()`, `impCopyVarShareCount769v()`, and `impCopyBody769v()`, which src/ModuleEmit.cpp sets around its emitPackageVar call | `R11V769_VARSHARE_OFF`; the chain rule alone `R11V769_VARCHAIN_OFF` | B/b15 against b14; B/b19 against M/m01; E/e14, e15, e17 against e13, e16, e18 (chain); `$unit` top exception: E/e07 against e10, E/e05 against e06 |
| § impCopyUnitImportAbstain769v | src/ModuleEmit.cpp `impCopySpec769` | `R11V769_UNITABSTAIN_OFF` | M/m07, D/d12 to d14 (elaborated view; rebased.bin segfaults) |
| § impCopyElabCycleAbstain769v | the same function | `R11V769_ELABCYCLE_OFF` | D/d15 (elaborated view; rebased.bin segfaults) |

How the sharing rule was found:

1. On rebased.bin, B/b15 (`q#(int) tr, ts;`), D/d06, D/d07 and B/b19
   wrote one pair more than golden.
2. A first share-everywhere fix then lost one golden object on nine cells of
   passes 760 and 762 (C/c06, c16, c17, D/d02, V/v04, v08, v14, v26, v27).
   All nine have a `$unit` import in the same file.
3. The `$unit` boundary:
   - A two-file cell reads STRICT_EQUAL only when shared (unshared:
     STRICT_NOTEQUAL; base: CMP_FAIL). It puts E/e05's package `up` with one
     local alone in one file, and `import up::*;` with a top holding a `comp`
     in the other, run with `--single-unit`; its files are under
     cases/E/e12_two_files_unit_import.
   - The sv-tests UVM rows import uvm_pkg the same way, and there the share
     brings the 12 surplus `uvm_resource` typespecs of every row down to
     golden's count.
   - A `$unit`-same-file rule without the top condition overshot 760's
     B/b01 (three objects above golden). The child-instance cells E/e09 to
     e11 show that only the top keeps its copies apart.
4. The content scan of the first gate found the rest of the rule.
   - On three open sv-tests rows with a chain of user packages
     (uvm_ac_config_db, uvm_param_vif_config_db, uvm_id_register), the
     `uvm_resource` key moved away from golden.
   - The cells E/e13 to e18 locate the rule: copies through the instance's
     own import and through one importing package share; the copy that
     arrives through a chain of two importing packages keeps its own
     typespec.
   - So a chain instance shares at most (shallow paths - 1) times per
     written type.

The pair count in the parse view, golden / no share / share everywhere /
verified:

| Cell | Instances, imports | Golden | No share | Share | Verified |
|---|---|---|---|---|---|
| E/e07 | top, `$unit` import in the file | 6 | 6 | 5 | 6 |
| E/e09 | top and an interface | 9 | 10 | 8 | 9 |
| E/e10 | top and a module | 7 | 8 | 6 | 7 |
| E/e11 | top and two modules | 8 | 10 | 7 | 8 |
| 760's B/b01 (`res`, 3:20) | top, i, d, d.i | 13 | 16 | 12 | 13 |
| E/e15 | up, ap, bp (flat) | 10 | 12 | 10 | 10 (equal) |
| E/e13 | up and tp; tp imports ap | 13 | 14 | 12 | 13 |
| E/e16 | tp only; tp imports ap | 12 | 12 | 11 | 12 |

The same counts hold for E/e13, e16 and e18 by the unparented
class_typespec key: 9, 8 and 12, golden equal to verified.

## Grids (new cells; equal ones under tests/probe/v11u769repro/cases)

Case directories by role:
- Equal cases with LAW files: tests/probe/v11u769repro/cases.
- Residues: tools/probe/v11u769repro/cases.

Clauses: tools/probe/v11u769repro/CLAUSES. The implementer's
tools/probe/r11u769repro/CLAUSES is corrected:
- the pairs p03/p05 → p03/p04, p04/p01 → p04/p02 and m16/m01 → a04/d09;
- clauses added for b20, b03/b02, a01, a06/d08, b17/b09, b16/b02, b06/b07, b08/d01, c05/c09, c03/p03, c01/c06, p04/p05 and c02/c08.

| Grid | Axis | Equal (both views) | Residue |
|---|---|---|---|
| A | package variables: keyword / typedef / vector / two arguments / named / value, with and without an initializer | a02, a03, a04, a05, a08 | a01, a06, a07 (golden's package class_var is automatic: m14/m15's residue) |
| B | a hoisted local: method, task, in-body constructor, property, formal, string / bit / int unsigned / enum / struct argument, two typedef arguments, value then type, two locals, two declarators, an import by name, a generate-for importer, module and package importers | b01 to b05, b09 to b20 | b06, b07 (enum / struct arguments: the pair abstains, as golden does), b08 (int typedef: int_typespec 3:20) |
| C | an importing package: the forms above | c02, c03, c05, c07, c08, c09 | c01, c04 (pass 762's package pair), c06 (int_typespec 3:20) |
| D | a package function local; an interface importer; initializers; two declarators; a module class; `$unit` imports; self-reference | d02, d04, d05, d06, d08, d10, d11 | d01 (the module typedef listing of zp::zt_t), d03 (a generic from another package), d07, d09 (package class_var), d12 to d14 (`$unit`), d15, d16 (self-reference) |
| E | sharing: two declarators, two paths, `#()` and value arguments, `$unit` against a module import, top against child instances, flat importing packages against chains | e01, e02, e03, e06, e14, e15, e17 | e04, e05, e07 to e11, e13, e16, e18 (each differs first at another object; read by the counts above), e12 (two files) |

The master's cells, golden objects missing (go), base against verified:

| Cell | Parse view (d) | Elaborated view (e) | Objects above golden |
|---|---|---|---|
| r01 | 81 → 9 | 87 → 9 | 11 (d) and 9 (e): the base's own |
| r02 | 125 → 25 | 143 → 33 | none new |

What is left in r02 is line 7 `q#(cnt_t) qc = new`. The importing package's
copy there is abstained by pass 760's § delayOneArg760v, which belongs to
another pass: a residue.

## Checks

Most checks ran on the build before the chain rule. The chain rule moves
only the three chain cells E/e13, e16 and e18 against that build: 594 cells
× 2 views compared byte for byte. With `R11V769_VARCHAIN_OFF=1`, the
verified build writes that build's bytes.

- **Identity, switches off.** Checked over 586 cells × 2 views: the pass's
  cases and residues, the master's r01 and r02, and every cell of passes 760
  and 762. On the chain cells the check was repeated with the verified
  build: 12 runs, SAME in all three comparisons.
  - `R11U769_OFF=1` against base.bin: 1171 SAME. The one DIFF is D/d16
    elaborated, where both crash; that crash is the base's own.
  - `R11U769_OFF=1 R11V769_OFF=1` against base.bin: the same result.
  - `R11V769_OFF=1` against rebased.bin: 1135 SAME. All 37 DIFF are runs
    where both binaries segfault (the elaborated `$unit` and self-reference
    cells).
- **Each verifier switch alone moves runs**, so none is dead code. Runs
  where both crash are left out.

  | Switch | Runs moved |
  |---|---|
  | VARSHARE | 18 |
  | VARCHAIN | 6 (E/e13, e16, e18, both views) |
  | INITSPAN | 20 |
  | PKGVARINIT | 4 |
  | UNITABSTAIN | 44 |
  | ELABCYCLE | 1 (D/d15 elaborated: without it, a segfault) |

- **Exit status.** On every cell, the only crash left is D/d16 elaborated, and
  the base crashes there too.
- **Passes 760 and 762** (487 cells, base against verified):
  - 59 cells moved in the parse view and 26 in the elaborated view.
  - 13 cells converted to STRICT_EQUAL in each view: C/c15, c23, landing
    z05, S/s01 to s04, s07, s11, s12, sv01, sv04, sv06.
  - No cell lost a strict or uhdm-cmp verdict.
  - No cell has an object above golden and base (no FLAG).
- **Passes 763 to 768** (516 probe cells): every one has the base's bytes.
- **Item 5.**
  - With `R11U762_IMPPKGSPEC_OFF`, `R11U760_CLSIMPSPEC_OFF`, `R11U760_OFF` or
    `R11U762_OFF`, the package laws write nothing: p04 and s01 have the
    base's bytes.
  - The module laws do not depend on the switches of 760 and 762: m01 has
    the full pair, 2/2.
  - With `HOISTSPECNAME_OFF`, p04 and s01 have full pairs, 2/2 and 3/3.
  - No half pair anywhere.
- **Item 6.** The six P files match the README.
- **Item 7** (measured on the share-everywhere build): on 45 cell-views that
  are uhdm-cmp equal at base, the `--parent 3` count does not rise.

## The 156 UVM rows

The first divergence is taken from uhdm-cmp; for a row that passes uhdm-cmp,
from the strict comparator. The Verified column was read on the first
gate's databases. The chain rule moves only the rows with a chain of user
packages, which keep their first divergence (the second gate's verdicts
below).

| First divergence | Base | Verified |
|---|---|---|
| `class_typespec (uvm_resource)` 53:3-53:32 | 115 | 0 |
| STRICT_NOTEQUAL `endline` (pass 770's ground) | 0 | 115 |
| STRICT_NOTEQUAL `file` | 8 | 8 |
| EQUAL (apb_protocol_monitor, uvm_files: 767's) | 2 | 2 |
| `class_typespec (uvm_resource)` 53:3-53:15 (pass 771's package chain) | 10 | 10 |
| a user package (task_func listing) | 9 | 0 |
| `ref_typespec (<pkg>::uvm_re_match::retval)` | 0 | 9 |
| `ref_typespec` packet_out / packet_in | 8 | 8 |
| `decompile:` | 3 | 3 |
| `package uvm_pkg` | 1 | 1 |

Each switch alone was run on four rows, one per head: 16.10 property,
uvm_ac_config_db, uvm_id_register and easyUVM/top.
- `R11U769_IMPSPECSPAN_OFF` and `R11U769_IMPSPECPAIR_OFF` each bring back
  the 53:3-53:32 head.
- `R11U769_IMPPKGPAIRNAME_OFF` and `R11U769_IMPPKGPAIRINST_OFF` each bring
  back the user-package head.
- `R11U769_OFF=1` reproduces base.bin's bytes on all four rows.

The unparented `uvm_resource` 53:3 key on the chain rows, as golden /
control (the pushed head) / first verified build / verified:

| Row | Golden | Control | First verified build | Verified |
|---|---|---|---|---|
| uvm_ac_config_db | 132 | 120 | 104 | 108 |
| uvm_param_vif_config_db | 148 | 120 | 104 | 116 |
| uvm_id_register | 172 | 156 | 140 | 148 |

- Golden holds more copies than even the unshared control: pass 771's
  package chain writes copies inside the importing packages that we do not
  write.
- The instance-level shares follow the cells E/e13 to e18. The aggregate
  key stays below the control's until pass 771 writes golden's package-chain
  copies; this is a named residue.
- Every other key of these rows moved toward golden (156 to 178 keys nearer
  per row, read on five rows).

The UVM-style Surelog rows, base.bin against the build before the chain
rule (none of them has a package chain):
- SimpleUVM, SeqDriver, MiniAmiq and ApbSlave, in both modes, and
  Scoreboard in default mode: STRICT_EQUAL, with byte-identical databases.
- BuildUVMPkg, both modes: STRICT_EQUAL (767's conversion), byte-identical
  to base.bin.

## Slips

- A UVM-table run of mine (two jobs) was still running while one of my
  builds started. The binary it ran was frozen, so its numbers stand.
- I stopped that table run early (its PIDs were read from `ps` and
  recorded before the kill); the gate's databases gave the final table.
- The suite rows SimpleUVM, SeqDriver, ApbSlave and Scoreboard name their
  sources relative to the test directory. I ran them with that directory of
  the main checkout as working directory, read-only.
- The first gate ran before the chain rule existed, so a second gate was
  needed.

## Residues and upstream

- UHDM's ElaboratorListener::enterVariables calls propagateParamAssign
  (templates/ElaboratorListener.cpp). It recurses through class_typespec,
  class_defn, the variables and the class_var typespec with no visited set.
  - A class that reaches itself through a property overflows the stack.
  - Surelog dies the same way on D/d15, d16 and M/m07.
  - D/d16 (a module's own `q#(int) x` of a self-referential q) crashes in
    the base and in every build of this pass.
- Rows and cells this pass does not take:
  - the 10 UVM rows at 53:3-53:15: a chain of packages, pass 771's;
  - the 9 rows that stop at `uvm_re_match::retval`;
  - the 8 packet rows;
  - the 3 decompile rows;
  - the 1 uvm_pkg row.

## Predicted gate movers (committed baselines of 0ffcf95596)

- **probe.**
  - Fresh rows, all EQUAL: the cases of r11u767repro, v11u767repro and
    r11u768repro (the base's), and of r11u769repro and v11u769repro (this
    pass's).
  - One conversion, the base's: r11u403repro FD fd06 (767).
  - regressions=0.
- **surelog.**
  - BuildUVMPkg converts in both modes; it is the base's (767).
  - regressions=0.
- **uhdm2rtlil.** No mover. regressions=0.
- **svtests.**
  - The base's movers: apb_protocol_monitor and uvm_files convert to EQUAL
    (767), and 8 uvm_classes_2 rows go from DIFFERENT to STRICT_NOTEQUAL
    (768).
  - This pass's movers: 115 UVM rows go from DIFFERENT to STRICT_NOTEQUAL
    (`endline`, pass 770's ground).
  - regressions=0.

## Gates

The first gate ran on the build before the chain rule (md5
fa44866efd3c256cafd2d80bf4f4b24b) and exited 0. Every stage matched the
prediction:

| Stage | Result |
|---|---|
| probe | `regressions=0 conversions=1 changes=0 only-fresh=230` |
| surelog | `regressions=0 conversions=2 changes=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0` |
| svtests | `regressions=0 conversions=125 changes=1` |

- probe: the 230 fresh rows are all EQUAL (r11u767 27, v11u767 55, r11u768
  84, r11u769 25, v11u769 39).
- svtests: the one change is tnoc, from DIFFERENT to TIMEOUT. That is our
  binary's run time under the machine's load. Run alone, the build writes
  base.bin's bytes on the row (88 s against 81 s, 2 GB both), and no law of
  the pass fires there.

Its content scan against the control base762766 led to the chain rule above.
- 31 open rows moved, all of them UVM rows.
- t07 read RAW_STRICT_EQUAL, as it does in every scan.
- fd07 of r11u403repro moved. It belongs to the base, as the base's movers
  section of the brief says (767's fd06 neighbour).

The second gate ran on the verified build (md5
31573456088663b664c707b86916fa7b) and exited 0:

| Stage | Result | Against the prediction |
|---|---|---|
| probe | `regressions=0 conversions=1 changes=0 only-fresh=233` | as predicted. fd06 is the base's (767). The 233 fresh rows are all EQUAL; the three beyond the first gate are E/e14, e15 and e17. |
| surelog | `regressions=0 conversions=2 changes=0` | as predicted: BuildUVMPkg in both modes (767) |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0` | as predicted |
| svtests | `regressions=0 conversions=125 changes=0` | as predicted. The same 125 rows as in the first gate: 115 of this pass, 8 of 768 and 2 of 767. tnoc reads DIFFERENT as in the baseline. |

Content scan against base762766 (strictcmp.bin):
- 391 rows moved in content: 233 ONLY_SWEEP (the fresh cases), 154 NOT_EQUAL,
  4 STRICT_NOTEQUAL, 2 RAW_STRICT_EQUAL.
- Outside the gate movers:
  - t07 and tnoc read RAW_STRICT_EQUAL, as in every scan.
  - fd07 of r11u403repro is the base's: base.bin writes the same bytes on
    it.
  - 31 open UVM rows: the 10 at 53:15, 9 at retval, 8 packet, 3 decompile
    and 1 uvm_pkg.
- Read by keys against golden and the control on six of them, one per
  class:
  - 156 to 178 keys per row moved toward golden.
  - None moved away, except one key on the four chain rows read:
    `class_typespec 'uvm_resource' 53:3`, unparented. Golden / control /
    verified: 132/120/108 (uvm_ac_config_db), 148/120/116
    (uvm_param_vif_config_db), 172/156/148 (uvm_id_register), 92/80/76
    (uvm_vif_config_db).
  - On uvm_vif_config_db the four shares are hvl_top's. hvl_top imports
    uvm_pkg and sfr_test_pkg, which imports uvm_pkg and sfr_agent_pkg: the
    shape of E/e13, where golden shares exactly that copy and the verified
    count equals golden's.
  - Golden's surplus over the control is pass 771's package-chain copies, a
    named residue.

## Landing check (master, land-change 1a)

The verified patch was moved onto the head that holds passes 768
(as verified) and 770, both landed after the verifier's base was
made. One conflict, in `src/law/LawState.h`: pass 768's verifier and
this pass's verifier each appended a state accessor at the end of
the file; both are kept, one after the other. The line counts of
the four sources equal the patch's and each source's change equals
the verifier's tree line for line. On the landing binary, against
the landing binary of the head, both modes, every run of our binary
exits 0 and no Surelog log of a cell holds an error:

- The 67 equal cases of this pass (implementer's 25, verifier's
  42): the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`. z01
  (hoisted locals of five specializations in a constructor and a
  method, copied into a module, an interface and a program) stays
  not equal and moves nearer golden (order-free distance 615 to 143
  in the parse view, 670 to 150 elaborated; golden's objects
  missing 81 to 9). z02 (package variables of three
  specializations and two hoisted locals, an importing package and
  two modules) moves nearer (777 to 127, 919 to 185; missing 125 to
  25). No key above golden's and the control's count, no golden
  object lost.
- 69 further held-out cells of passes 745 to 770 and seven pair
  cells of pass 750: one converts (hoisted constructor locals of
  specializations and two importers: uhdm-cmp failed on the head,
  STRICT_EQUAL in both modes now), one moves nearer golden (generic
  class handles in a package copied by importers, 220 to 86 and 290
  to 190), nothing above, nothing lost; the others give the
  control's bytes in both modes.

### The landing gate

The full gate on the landing binary exits 0 with no regression in
any stage: probe (the 67 cases of this pass as fresh rows, all
EQUAL), surelog, uhdm2rtlil, downstream, svtests. In the sv-tests
stage 117 UVM rows move from DIFFERENT to STRICT_NOTEQUAL (they
pass `uhdm-cmp`; 26 of chapter-16, 63 of chapter-18, 24 generated,
4 testbenches); the `tnoc` row read TIMEOUT beside builds (machine
noise; its baseline row stays). Content scan against the head's
sweep: beside the 67 fresh cases, content moved in the 146 open
UVM rows of sv-tests and nowhere else (117 of them are the rows
above; the other 29 stay DIFFERENT at heads of later passes, read
by the verifier on six rows by keys: toward golden, with the one
named key of the chain rows); seven sv-tests rows read
STRICT_EQUAL without being byte-identical, as in every scan (the
path byte of the sweep's work directory).
