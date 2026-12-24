# Pass 820 (implementer): the reduction of Earlgrey_f49474bc

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

## Step 0 (written before any edit of a source)

Target: the Surelog-suite row `Earlgrey_f49474bc` (611 files, new with
Surelog v2.3: no older golden exists, so neither pin "moved" it; the
question is which law of the exporter is nearest to each difference).
Base binary: the build of 9936a58b58 (scratch pristine.bin).

Default mode (the master's run of the base, earl/summary): the exporter
exits 0 after about ten minutes, 7 GB; uhdm-cmp NOT EQUAL; golden 9182177
objects, ours 8614034; golden-only keys 752866 (22985 distinct), ours-only
184723 (21032 distinct). Testflags mode: see the run table below (run t0).

First difference (uhdm-cmp, default mode): hw/ip/prim/rtl/prim_util_pkg.sv
line 44, `return (value == 1) ? 1 : $clog2(value);` in
`function automatic integer vbits(integer value)`: the constant `1` of the
true arm (44:27) in the DEFINITION-view package listing (allPackages).
Golden: size 64, UINT:1, no typespec. Ours: a ref_typespec
`prim_util_pkg::vbits` to the function's integer return typespec (and size
32).

The shape that makes it differ from the master's minimal sources m1-m3
(STRICT_EQUAL): an IMPORT of the package into a module (wildcard
`import prim_util_pkg::*;` or explicit `import prim_util_pkg::vbits;`)
together with a continuous assignment of that module whose tree reaches
the callee. Reduced (cells/B, the package as in the test):

    package prim_util_pkg;
      function automatic integer vbits(integer value);
        return (value == 1) ? 1 : $clog2(value);
      endfunction
    endpackage
    module top (output logic [31:0] o);
      import prim_util_pkg::*;
      assign o = vbits(1);
    endmodule

B/b04 (and b09 at 8 bits, b11 an explicit import, b13 an import with a
scoped call): CMP_FAIL, the same first difference (the allPackages body
constant typed). B/b10 (the same without the import): the body constant
bare as in golden. Golden in both stamps the ELABORATED package listing's
constant only (topPackages), as § evalFuncLocalLitTs497 says it does.

The law that writes it (all-pass trace of b04 against b10): the
definition-listing walk of § evalFuncPatElemTs537 (TaskFuncEmit.cpp, the
`C537` listener over each module definition's continuous assignments,
"a pattern ACTUAL of a module's continuous assignment"). The ternary arm
literal is in that law's key set (`mark537` is set for an arm literal a
run stored, § evalFuncTernArmCallsTs537), and the listener, started at a
cont_assign, follows the func_call's function binding into the callee's
body (the allPackages function): there it finds the key and types the
body's literal with the return typespec of the module listing's imported
function. Without an import the module listing holds no `vbits` and the
walk stamps nothing (b10). The walk was written for a literal that stands
in the continuous assignment itself (r11u537 D/d02 `assign o =
get_a1('{0, 1})`); the callee body is never golden's place for it.

Testflags mode (run t0 of the base, `--top top_earlgrey`): exit 0, 9:37,
7.3 GB; uhdm-cmp NOT EQUAL at the same first difference (44:27); golden
9109977 objects, ours 8552068; golden-only keys 741004, ours-only 183095.

## Verdict

The row stays CMP_NOTEQUAL (as predicted: the pass reduces it). Three laws;
the first difference moved twice, and is now at a third cause
(`top_racl_pkg::racl_policy_vec_t` under `prim_racl_error_arb`, below).
Measured by object keys the row did not move: the keys do not carry the
file, so the objects the laws changed (one typespec reference removed, one
constant moved, two located) match golden's keys of the same kind elsewhere.

## The laws

1. **§ patActualStaysInAssign820** (R11U820_PATACTWALK_OFF, TaskFuncEmit.cpp,
   in stampEvalFuncLocals497 at § evalFuncPatElemTs537's definition-listing
   walk). The walk over a module definition's continuous assignments
   stamps a constant only when no function or task is on the listener's
   call stack: a constant it reaches through a func_call's function binding
   (the callee's body) is not the pattern actual the law was written for.
   Golden types a run's body literal in the ELABORATED package listing only
   (§ evalFuncLocalLitTs497). Fixes the first difference of the row.
2. **§ ternArmFoldLocated820** (R11U820_TERNARMLOC_OFF, ModuleEmit.cpp,
   constCallFold's `resolve`). A returned `?:` (or `f = c ? a : b`) whose
   condition reads only the call's formals (not written by the body) and
   literals is decided with the actuals' values (slang's evaluator, the
   frame § condArmExecutedRet795 builds), and the fold is the taken arm's
   unsized decimal literal: the elaborated cont_assign's RHS then carries
   the arm's span, as golden's copy does (the base wrote it unlocated).
   Only where § condArmExecutedRet795's replay runs (every actual a
   literal, not a package callee).
3. **§ pkgParamSharesBodyLit820** (R11U820_PKGPARAMLIT_OFF, TaskFuncEmit.cpp,
   recorded at § typedParamRetLitSize646's package abstention, applied after
   the package listings are stamped). A typed PACKAGE parameter whose call's
   run returned a body literal (emu.retLit646) holds that very object:
   golden's param_assign RHS is the literal of the callee's own ELABORATED
   package listing, parented at the param_assign, sized to the parameter
   (UINT masked) and typed by a reference named after the parameter's
   package to the parameter's typespec. The base's minted constant gives
   its value and reference to the literal and is left unreferenced (the
   collection erases it). Earlgrey: `top_racl_pkg::RaclPolicySelLen =
   prim_util_pkg::vbits(NrRaclPolicies)`, NrRaclPolicies = 1.

The clause table with its pairs is `CLAUSES`. Equal cases (both modes,
STRICT_EQUAL) are under tests/probe/r11u820repro/cases; residues and the
abstention cells under tools/probe/r11u820repro/cases.

### Grid (cell runner, both modes; base -> patched)

| cell | base | patched | note |
|---|---|---|---|
| W/w01 wildcard import, `assign o = vbits(1)` | CMP_FAIL | STRICT_NOTEQUAL file | law 1; the rest is law 2's package abstention (fold unlocated) |
| W/w02 explicit import | CMP_FAIL | STRICT_NOTEQUAL file | law 1, same |
| W/w03 pattern actual + import (tests/probe) | STRICT_EQUAL | STRICT_EQUAL, same bytes | law 1's other side: the actual stays typed |
| W/w04 import + scoped call | CMP_FAIL | STRICT_NOTEQUAL file | law 1 |
| W/w05 no import | STRICT_NOTEQUAL file | same bytes | golden bare like w04 |
| W/w06 module function (tests/probe) | STRICT_NOTEQUAL file | STRICT_EQUAL | law 2 |
| T/t01 true arm, t02 false arm, t05 `f = c ? 1 : 2`, t11 two calls, t13 two instances, t14 an 8-bit left side (tests/probe) | STRICT_NOTEQUAL file | STRICT_EQUAL | law 2 |
| T/t06 `$clog2`-free expression arm, t10 condition reads a parameter (tests/probe) | STRICT_EQUAL | same bytes | law 2 boundary |
| T/t03 package callee, t16 package callee with an unpacked element left side, t17 two package calls, t18 package callee imported | not equal | same as base (t18: law 1 only) | law 2 abstains (golden a located copy in t03/t17, the body object itself in t16) |
| T/t04 nested `?:` | CMP_FAIL | CMP_FAIL, the span now golden's (11 -> 7 diff lines) | the def-listing stamp of the inner arm is a separate gap |
| T/t07 sized arm, t15 based unsized arm | not equal | same bytes | golden hands back the body object |
| T/t08 parameter actual | STRICT_NOTEQUAL file | same bytes | abstention |
| T/t09 generate-for, t12 two instances with different actuals | not equal | same bytes | other causes |
| P/p01 `?:` arm through a parameter actual, p10 a literal actual, p13 a module that imports the package (tests/probe) | CMP_FAIL | STRICT_EQUAL | law 3 |
| P/p04 the `$clog2` arm (tests/probe) | STRICT_EQUAL | same bytes | law 3 boundary |
| P/p08 `logic [7:0]` parameter | CMP_FAIL | CMP_FAIL, 75 -> 50 diff lines | law 3 (size 8 as golden); a cont_assign that reads the parameter shares it in golden: other cause |
| P/p12 another package imports the callee | CMP_FAIL | CMP_FAIL, 90 -> 65 | law 3; the importing package's clone differs otherwise |
| P/p02 `return 1;`, p03 an `if` arm | CMP_FAIL | same bytes | abstention: the replay records no returned literal |
| P/p05 the callee in the parameter's own package | STRICT_NOTEQUAL line | same bytes | not recorded either |
| P/p06 two parameters, p07 untyped, p09 import into the parameter's package, p11 a module localparam | CMP_FAIL | same bytes | abstentions / other law (646) |

Every cell: exit status 0 for our binary, uhdm-dump and both comparators;
no `ERR:` / `SNT:` in Surelog's logs. Cells with an object (kind, name,
parent kind) that neither golden nor the base has (idlist23, 79 cell runs
of grids T, W, P in both modes): 0. With R11U820_OFF=1 the binary writes
the base's bytes on all 36 cells of the pass. The probe directories of
the laws at the sites (r11u/v11u 497, 515, 516, 519, 521, 533, 537, 646,
691, 709, 712, 718, 729, 776, 795: 1169 cases) are byte-identical to the
base in both modes.

## Earlgrey_f49474bc runs (earl/run.sh, default mode)

| run | binary | time / peak | first difference | golden-only keys | ours-only keys |
|---|---|---|---|---|---|
| base (master) | pristine | ~10 min / 7.0 GB | prim_util_pkg.sv 44:27, the arm constant typed (law 1's cause) | 752866 | 184723 |
| t0 testflags | pristine | 9:37 / 7.3 GB | the same | 741004 | 183095 |
| r1 | law 1 | 13:39 / 7.1 GB | top_racl_pkg.sv 17:13: golden's param_assign value is the shared body literal of vbits (law 3's cause) | 752868 | 184723 |
| r2 | laws 1, 2 | 15:14 / 7.1 GB | the same (law 2 does not fire in the design) | 752868 | 184723 |
| r3 | laws 1-3 (first form) | killed by the kernel at 5.2 GB (machine memory) | - | - | - |
| r4 | laws 1-3 (first form) | 20:33 / 7.0 GB | the same as r1: law 3 abstained (lc_ctrl_state_pkg imports vbits, so the literal was found twice) | 752868 | 184723 |
| r5 | final (law 3 reads the callee's own package listing) | 11:03 / 6.9 GB | top_racl_pkg.sv 55:11 (below) | 752868 | 184721 |

The +2 golden-only keys of r1 are two `ref_typespec '' 0:0 ^constant`
objects law 1 removed: the key has no file, so those two had stood as the
partners of golden ref_typespecs of the same key elsewhere; uhdm-cmp's
first difference moved past them.

First difference after r5: golden lists under module_inst
`work@prim_racl_error_arb` (hw/ip/prim/rtl/prim_racl_error_arb.sv) a
`packed_array_typespec top_racl_pkg::racl_policy_vec_t` (top_racl_pkg.sv
55:11, `typedef racl_policy_t [NrRaclPolicies-1:0] racl_policy_vec_t;`,
range `[0:0]`, element `racl_policy_t`) where ours has the int_typespec of
`top_racl_pkg::RACL_POLICY_VEC_DEFAULT` (58:13): a vector of typespecs in
which ours lacks golden's copy of the package typedef (a parameter of type
`racl_policy_vec_t`, `parameter racl_policy_vec_t RACL_POLICY_VEC_DEFAULT
= '0;`, read by the module). Not reduced in this pass (three laws).

## What is left: every group of more than 1000 keys (r5)

Golden-only (`<`) and ours-only (`>`), by key (kind, name, line:col,
parent kind and name).

| keys | group | file:line | reached | reduced source | reading |
|---|---|---|---|---|---|
| < 30552 | ref_typespec '' ^constant | everywhere | mixed | - | golden types more constants (folds, stamps); no single cause |
| < 13794 / 13744 / 13744 | int_typespec 79:18 / 80:18 / 81:18 ^ref_typespec | prim_onehot_check.sv 79-81 (`localparam int Pa/C0/C1` in a nested generate-for) | NOT reached | scratch cells/D/d01 (a 2-level tree, STRICT_EQUAL, 1281 dump lines in the weakly referenced tail) | golden's per-iteration parameter copies in the tail |
| < 7857 x3 ref_typespec ^parameter Pa/C0/C1; < 6922 x15 parameter / param_assign / int_typespec / constant 79-81 | the same | NOT reached | D/d01 | the same |
| < 9404 | enum_typespec prim_mubi_pkg::mubi4_t 124:46 ^ref_typespec | lc_ctrl_pkg.sv:124 (`function automatic lc_tx_t mubi4_to_lc_inv(prim_mubi_pkg::mubi4_t val)`) | unknown | cells/M m01-m03 (the package function with a module importing lc_ctrl_pkg, two instances): does NOT reproduce, STRICT_EQUAL | golden copies the enum at the formal's span per importer; depends on more of the design |
| < 6529 / 6524 / 6488 | constant 22:23 ^range, logic_typespec 22:16, range 22:22 | prim_mubi_pkg.sv:22 (`typedef enum logic [MuBi4Width-1:0]`) | unknown | not reduced | copies of the mubi4_t base type under references: the same family as the 124:46 group |
| < 5749 x4 | ref_typespec ^enum_typespec mubi4_t, enum_const MuBi4True / MuBi4False, constant 22:36 ^range | prim_mubi_pkg.sv:22-24 | unknown | not reduced | golden's enum copies (pairs with > 4127 enum_typespec mubi4_t 22:3 unparented: ours has fewer, unparented copies) |
| < 5589 | int_typespec '' 0:0 ^ref_typespec | everywhere | mixed | - | unlocated int clones under references (folds of parameters) |
| < 3486, < 3436 x11 | constant 92:25, 95-98:* ^bit_select or_tree / and_tree / err_tree | prim_onehot_check.sv 92-98 (`assign or_tree[Pa] = ...`) | NOT reached | D/d01 | golden's folded index constants under the bit_selects of the tail copies; ours (> 3771, > 3436 x11 ^param_assign) parents them at the param_assign: the same tail group |
| > 15932 | constant '' 0:0 ^- (no parent) | everywhere | unknown | not reduced | unparented unlocated constants of ours (the small cells B/b04 and T/t16 show such constants on both sides; not traced to a site) |
| > 4347 x2 | import_typespec prim_subreg_pkg 8:10 / prim_mubi_pkg 30:10 ^module_inst wr_en_data_arb | prim_subreg_arb.sv:8, :30 | reached (vpiTypedef), compared without the parent | cells/E e02, e03 (STRICT_EQUAL): golden one unparented import_typespec per definition, ours one per instance parented at it | golden shares the import_typespec among instances and leaves its parent empty; invisible to both comparators |
| > 4127 | enum_typespec prim_mubi_pkg::mubi4_t 22:3 ^- | prim_mubi_pkg.sv:22 | unknown | not reduced | see the mubi4_t groups |
| > 3195 | logic_typespec '' 36:5 ^- | not located (36:5 in many files) | unknown | not reduced | - |
| > 2441 | int_typespec '' 0:0 ^- | everywhere | unknown | - | unparented int typespecs of ours |
| > 2132 | ref_typespec '' 0:0 ^operation | everywhere | unknown | - | typed operations golden does not type (casts?) |
| > 1321 | struct_typespec tlul_pkg::tl_a_user_t 141:42 ^- | tlul_pkg.sv:141 | unknown | not reduced | an unparented struct copy of ours |

How far: uhdm-cmp's first difference is now the third cause; the key
census did not fall (937589 before, 937589 after), because the large groups
are either in the weakly referenced tail (prim_onehot_check, about 200000
keys), parent-only differences (import_typespec), or the mubi4_t copy family
that did not reproduce on a subset. The next pass should take the r5 first
difference (the typedef copy of `racl_policy_vec_t` in prim_racl_error_arb)
and the mubi4_t family with a larger subset (lc_ctrl_pkg with its readers).

## Gate prediction (written before the gate)

Stages probe, surelog, uhdm2rtlil, svtests on final.bin. Predicted:
`regressions=0` in every stage; the probe stage adds the 14 new cases of
tests/probe/r11u820repro (equal) and moves no other case; the surelog
stage moves the content of Earlgrey_f49474bc in both modes (still
CMP_NOTEQUAL) and no other row; uhdm2rtlil and sv-tests: no mover.

## Gate (measured)

Exit 0. probe `regressions=0 conversions=0 changes=0 only-fresh=14`;
surelog `regressions=0 conversions=0 changes=0` (Earlgrey_f49474bc
CMP_NOTEQUAL in both modes); uhdm2rtlil `regressions=0 conversions=0
changes=0`; sv-tests `regressions=0 conversions=0 changes=0`.
Content scan against the control of the base: 16 rows moved, the 14 new
probe cases (ONLY_SWEEP) and Earlgrey_f49474bc in both modes (NOT_EQUAL,
as before); no other row's bytes moved. As predicted.

No independent verifier has run on this pass yet.
