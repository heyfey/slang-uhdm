# Pass 747, verifier (v11u747repro)

Base ec2a938724 (Surelog and UHDM v1.96).  The implementer's round-two patch
was applied in the same worktree; its binary had the md5 of the tree's build
(dad81a575fb284630f8849244e0a6d5a).  The verified binary is the tree's build
with the three fixes below (8b4b938a95cdfefcb7885fbd58f746be).  Equality is
judged with the collection on.  Every cell ran in both modes (default and
`--elabuhdm`) and was also read with the strict comparator's `--parent 3`.
Direction everywhere: golden (Surelog) first, ours second.

## Verdict per law

| Law | Verdict |
|---|---|
| § argLedPasteRun747 | ACCEPT. 20 attack cells (include-file macro, keyword- and number-led pastes, start of line, two pastes of one argument, both arguments, default actual, a macro redefined between uses, two uses on one line, a call over lines, port, parameter, generate, always_comb, function): 18 equal in both modes. Residue: a stringification of a formal in the same body moves the later columns by one (a19, a22); the base has the same shift (a22 reached distance 20 -> 20, a19 26 -> 4) |
| § clsTdUnpackedNoClaim747 | ACCEPT (implementer's cells reproduced) |
| § clsTdUnpackedElemAssocVar747 | ACCEPT (implementer's cells reproduced) |
| § clsTdUnpackedNoDimLocalFlat747 | ACCEPT. Note: the implementer's CLAUSES names r11u747 C/c20 as an abstention of this law; c20 is STRICT_EQUAL now, taken by § scopedClassArrTdLocalIsClassVar747 |
| § pkgParamDefaultIsRef747 | ACCEPT-WITH-FIX: the reference had no parent where golden's parent is the io_decl; fixed by § pkgDefaultRefParentIsIoDecl747v. This was also the master's elab STRICT_NOTEQUAL on lc747 u01 |
| § oobRetPlaceholderHomePkg747 | ACCEPT |
| § retNameCopyKeepsPlaceholder747 | ACCEPT. Residue: the class's OWN name-keyed typedef returned out of body with the return name read (K/k19) still re-parents the listing under a ref_typespec, exactly as the base does (the law's A clause k06/k03 shape) |
| § externProtoBareTdRet747 | ACCEPT |
| § oobLocalClassArrTdIsRefVar747 | ACCEPT. 16 attack cells; 10 equal in both modes, the others read as at base or closer |
| § scopedClassArrTdLocalIsClassVar747 | ACCEPT-WITH-FIX: in body the class_var was written whatever the class order; golden writes it only while the owner is not compiled yet (law 10's ORDER); fixed by § scopedLocalInBodyOrder747v |
| § clsTdAssocNameKeyIsSize747 | ACCEPT-WITH-FIX: the `1` of `name - 1` had the operation as parent in the listing, where golden leaves it without a parent for a built-in element; fixed by § assocNameKeyOneUnparented747v. Silent where golden writes the associative dimension (string, int, `*`, a bit vector, a parameterized class) |

Key distance (parent-free idlist keys, golden-only + ours-only, default
mode, with `scratch/B/p747/dist.sh`):

| Row | Base | final2.bin | Verified |
|---|---|---|---|
| uvm_files | 891 (360 + 531) | 582 (278 + 304) | 582 (278 + 304) |
| BuildUVMPkg | 596 (223 + 373) | 450 (212 + 238) | 450 (212 + 238) |

The same keys with the parent: uvm_files 5571 -> 5102 -> 5092, BuildUVMPkg
5212 -> 4970 -> 4960 (the ten objects are the default references of
§ pkgDefaultRefParentIsIoDecl747v).

## Fixes (all in the verified patch, each switched)

1. § pkgDefaultRefParentIsIoDecl747v (src/TaskFuncEmit.cpp, at the formal
   default and at the pure prototype's default; switch
   R11V747_DVPARENT_OFF).  Golden's reference of a formal default that names a
   package parameter has the io_decl as parent (`--parent 3`: `ref_obj SO ...
   io_decl(file)`); ours had none.  In elaboration this is what made lc747
   u01 STRICT_NOTEQUAL: UHDM's ElaboratorListener clones the module listing's
   package function, and a parentless reference kept the definition's stored
   full name instead of `work@top.pf.a.WIDTH`, so the clone bound a different
   object.  With the parent the module listing binds `parameter p::WIDTH` as
   golden does (u01 default STRICT_EQUAL 531 objects, reached distance 66 ->
   18; elaborated STRICT_EQUAL 528, 81 -> 16).  A constant default keeps its
   parent; an operation holding the reference keeps its own and the
   reference sits under it.  Pairs: D/d05 (in body) and D/d03 (out of
   body), D/d18 and D/d15, D/d04 and D/d16, D/d20 and D/d02.
2. § assocNameKeyOneUnparented747v (src/UhdmExporter.cpp, at the LISTING
   call of buildDynContainerTypedefTs; switch R11V747_ASSOCONEPARENT_OFF).
   In the typedef's own listing golden leaves the `1` of `name - 1` without
   a parent when the element is a built-in type (K/k22 `bit`, K/k24
   `logic [3:0]`, K/k10 `int`) and parents it at the operation when the
   element is named (K/k23 a class typedef, K/k25 a package typedef, K/k11 a
   class).  A clone of the listing (a member's type, the return twin) has
   it parented at the operation (K/k21 and lc747 u03 ids 181 186 199), so
   the function that builds both stays as it was and only the listing is
   changed.
3. § scopedLocalInBodyOrder747v (src/StmtEmit.cpp, the block local, and
   src/TaskFuncEmit.cpp, the subroutine-body local; switch
   R11V747_SCOPEDORDER_OFF).  In body, `ph::q_t loc;` in class `o` (sorting
   before `ph`) is golden's class_var (L/l22), the same in class `q`
   (sorting after) golden's array_var (L/l27), and the order of the
   declarations does not matter (L/l29 class `a` declared after `ph`:
   class_var).  The in-body arm now asks law 10's
   classTdLocalVarKind10, which answers this ORDER question; out of body is
   unchanged (nothing is compiled there).  Static and non-static methods,
   with and without a use, a block local: L/l21 to l26.

## Switch-off identity

249 cells (the implementer's 146 and the verifier's 103 with outputs; two
cells slang rejects), both modes: R11U747_OFF=1 R11V747_OFF=1 gives the
base's bytes on every one; every individual switch set (the implementer's
twelve and the verifier's three) gives the base's bytes on every one;
R11V747_OFF=1 alone gives final2.bin's bytes on every one.

## Residues (no worse than the base)

- argLedPasteRun747: a stringification of a formal in a body that also
  pastes (A/a19, a22) moves the later columns by one, as at base; a21 (the
  stringification without the paste) is equal.
- retNameCopyKeepsPlaceholder747: K/k19 (own name-keyed typedef, out of
  body, return name read) re-parents the listing, as at base (reached
  distance 46 -> 22).
- The parent differences that remain on the implementer's equal cells are
  base objects: the parentless default reference of an enum member or a class
  parameter (r11u747 D/h25 h26 h27 h31, not this pass's object), the
  module's import_typespec (D/h28, O/o07), the `1` of a FIXED dimension of a
  class typedef with an int element (O/n04 s02 s06: golden bare, base and
  here at the operation), R/k02's listing parent, and a generate reference
  parented by the hier_path where golden's is the bit_select (P/p11 p16;
  the written twin A/a23 without a macro shows the same on base).
- L/l07 l08 l09 l17 l01 l04: as at base (reached distances equal).
- K/k01 (an enum key: the enum's listing is missing, as at base) and K/k25
  (golden's parentless copy of the package typedef).

## Surelog behaviour kept (internal record only)

A class typedef whose associative index is a type NAME (`typedef bit
m_t[ph];` in class `ph`) is written as a fixed range `[0 : ph - 1]`
(`range 4:21-4:23`, left `constant UINT:0`, right `operation vpiSubOp
(ref_obj p::ph::m_t::ph, constant INT:1)`) where IEEE 1800-2017 7.8 makes
it an associative array indexed by the type.  A key of string, int, `*`, a
bit vector or a parameterized class is written as the associative
dimension.  Minimal source: tests/probe/v11u747repro/cases/K/k22_bit_elem_pair.
The exporter keeps golden's form.

## UVM listings by object id

In uvm_files, `uvm_cache::optional_keys` (76:11) is `^ref_typespec` on the
base and `^class_defn 'uvm_cache'` on final2.bin and on the verified
binary, as in golden; `uvm_phase::edges_t` (443:11) has its class_defn
listing and its three array_var copies in all three.  Golden's five
parentless copies of edges_t (501:45 to 553:37) are still not written (the
chain goes on there).

## Overlaps with the neighbouring passes

- 749 (its law pureProtoFormalTdCopy749): TaskFuncEmit's pure virtual formal loop,
  beside this pass's `pkgDv747p` hunk; also TaskFuncEmit ~6669 and ~8433 and
  UhdmExporter ~34276.  Cell M/m01 (a pure virtual formal typed by its own
  class's typedef with a default naming a package parameter) must be equal
  after the merge; M/m02 (the same with a body) is equal now.
- 746 (its law compoundLitKept746): exportDesign ~18970, ModuleEmit ~86014, not the
  same code as this pass's listing hunk (~17800) and buildDynContainerTypedefTs.
- 740: UhdmExporter ~13160 and ExprEmit ~71306 (this pass: ExprEmit ~35761).
- 743: ParamEmit and StmtEmit ~12198 (this pass: StmtEmit ~3939).
- Every pass appends to the tail of src/law/LawState.h.

## Gate prediction (written before the gate)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` with the
verified binary: probe regressions=0 conversions=38 changes=3 (as the
implementer's gate; 27 and 2 of them pass 744's) and only-fresh 233 + 75
(the verifier's new cases); surelog regressions=0 conversions=7 (pass
744's); uhdm2rtlil regressions=0, no row moved; svtests regressions=0
conversions=0.

## Landing check (master, land-change 1a)

The verified patch on the head (passes 743, 740 and 746 landed since
the pass's base; 744 was in the base; the state header merged by
keeping every section, the other sources without a conflict), built,
against the control binary of the head. Seven held-out cells of the
master (`landing/z01` to `z07`) and two pair cells of every law, in
both modes; every run of ours, of `uhdm-dump` and of both comparators
exits 0.

| cell | default | `-elabuhdm` | distance to golden, control to landing (default; elaborated) |
|---|---|---|---|
| z01 formal defaults naming package parameters | STRICT_EQUAL | STRICT_EQUAL | 348 to 102; 506 to 102 |
| z02 out-of-body returns of class typedefs | not equal | not equal | 52 to 12; 66 to 20 |
| z03 typedefs keyed by a class, out-of-body and scoped locals | not equal | not equal | 1550 to 182; 2634 to 283 |
| z04 paste led by an actual, class and module | STRICT_EQUAL | STRICT_EQUAL | 279 to 0; 551 to 15 |
| z05 paste positions and nested macros | STRICT_NOTEQUAL endcol | STRICT_NOTEQUAL endcol | 105 to 32; 273 to 80 |
| z06 class typedefs with an unpacked dimension | not equal | not equal | 187 to 34; 266 to 47 |
| z07 typedef over a specialization, two packages | STRICT_EQUAL | STRICT_EQUAL | 255 to 0; 378 to 0 |

The distance counts keys with their parents, so a cell the comparators
read equal can keep a distance: in z01 it is golden's further copies of
an enum typespec and the home of an import and a typedef in the module,
which the control writes the same way.

No cell holds fewer of golden's objects than the control. Two keys
stand above golden's and the control's count, both named: in z03 one
`constant` without a parent (golden 4, control 2, landing 5): the `1`
of a sized dimension in a copy where golden writes a clone with the
parent at the operation (the verifier's residue: golden's three clones
of the sized listing are not written); in z06 one `constant` under a
range (7, 7, 8): the copy of the typedef under the class member, which
the control writes under another key (the implementer's and the
verifier's answer, by object id).

Found by the cells and left open, for the next pass on these rows:
golden ends the listing of a typedef with TWO class-keyed dimensions
(`typedef bit edges_t[phase][phase];`, z03 line 3) at the end of the
first dimension (3:13 to 3:31), ours at the end of the second (3:38);
the control wrote another listing there. z05 line 16 keeps the named
residue (an actual with blanks inside the run).

The pass's own cases against the verifier's binary: 250 of 254 give
the same bytes in both modes; the other four have no run on either
side (one needs its include file beside it, Surelog rejects one,
slang rejects two: residue cells under `tools/`).

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. Probe: eleven older cases of the paste
law convert (STRICT_NOTEQUAL by a column or a line to EQUAL), one
stays STRICT_NOTEQUAL with another first difference (r11u182verify
I/i01, nearer by the verifier's reading), the 187 new cases read
EQUAL. No Surelog, uhdm2rtlil, downstream or sv-tests verdict moved.
Content scan against the control sweep of the head: those twelve
probe cases, BuildUVMPkg in both modes and the 156 open UVM rows of
the sv-tests stage (all open before and after; the pass moves their
first divergence along the chain, as the implementer's and the
verifier's tables by first divergence state). The verifier's scan
against the control of its base counted most of those rows with pass
744, which that control did not hold.
