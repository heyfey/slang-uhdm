# Pass 826, verifier (v11u826repro): ACCEPT-WITH-FIX

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`, `+` = ours.

Base: the pushed head 0d3ab10b81 (passes 820 and 822 as verified, 823, 821,
824). The implementer's patch moved onto it by the master (`git apply -3`,
no conflict to repair); the tree's build of that state is the "rebased"
binary, the base's build the "base" binary. The verified binary adds two
abstentions to law A (below). No independent build of another kind ran
(no sanitizer build in this pass).

Verdicts, per law:

| law | verdict | mechanism or site |
|---|---|---|
| § impCopyPatSubstOpTs826 | ACCEPT-WITH-FIX (two abstentions) | a SITE: one listing (the module's import copy) of golden's substitution mechanism; golden writes the same typed operation in the package's own listing (`ref_typespec (r_pkg)`), where the base keeps a `ref_obj`; so no cell of the law can read EQUAL |
| § arrElemBoundReduceEnc826 | ACCEPT | the last SITE of a mechanism the base already holds: the same bounds read golden at 9 other sites on the base (one function, boundReduceEnc33, gives the encoding; the law calls it) |
| § impCopyMemberTdBareCopy826 | ACCEPT | a SITE: the third place in the struct and union builders that writes golden's bare per-reference copy of a package vector typedef (with the parameter-bound twin copy and § opCloneMemberPkgTdCopy737); `bit` typedefs and packed arrays of the typedef are left (residues) |

## 1. The merge (item 1)

The implementer's 10 gate cases and 16 evidence cells, base and rebased
binaries, both views, with and without `--single-unit`:

- every exit status 0 (binary, uhdm-dump, both comparators);
- B b01-b05 and C c01-c04: CMP_FAIL / STRICT_NOTEQUAL on the base,
  STRICT_EQUAL on the rebased binary, both views (b06 equal on both);
  the A cells, b07, b09, b16, b20, c05, c08, c10 CMP_FAIL on both;
- `R11U826_OFF=1`: 26 of 26 cells the base's bytes, in each of the three
  modes (default, `--elabuhdm`, `--single-unit`); the three switches
  together: 26 of 26;
- each switch alone moves only the other two laws' cells: with
  IMPSUBSTOPTS off the 13 B and C cells differ from the base, with
  ARRELEMBOUNDENC off the 12 A and C cells, with IMPMEMBERTDCOPY off the 13
  A and B cells (each mode).

## 2. Generality (item 2): the held-out grids

Generated grids (scratch generators genA.py, genB.py, genC.py), each cell
run on golden, base, rebased and verified, both views:

| grid | cells | equal on base | equal on verified | moved | equal -> not |
|---|---|---|---|---|---|
| A: 13 readers x importers | 36 | 0 | 0 | 20 | 0 |
| B: 11 sites x 6 bound forms | 66 | 43 | 43 | 5 | 0 |
| B2: the law's site, 12 forms and importers | 12 | 0 | 10 | 12 | 0 |
| C: 17 holders | 17 | 2 | 10 | 11 | 0 |

### Law B (the bound `W-1`, `2*W-1`, `W+1`, `W/2`, `(W-1)`, `$clog2(W)`)

| site | golden shows the reduceExpr encoding (INT for - * /, UINT for +, left operand's span) | base | law |
|---|---|---|---|
| package unpacked-array parameter's element (the law's site) | yes, 5 of 6 forms (`$clog2` reads UINT at the whole call, as the base already writes) | UINT over the whole bound | reaches all 5, both views |
| scalar package parameter | yes | equal (4 of 6; `(W-1)` and `$clog2` another cause in the package listing) | - |
| package typedef's range, struct member's range, module parameter's range, port's range, variable's range, generate block's declaration, a variable's unpacked dimension | yes | equal on every form (gB td, mem, mpar, port, var, gen, vudim: 42 cells STRICT_EQUAL) | - |
| unpacked dimension of a package array parameter | the bound equal on base; the cells fail at `'{default: ...}` (another cause) | - | - |
| package function's return range | cells fail at another cause (a ref_typespec on the returned constant) | - | - |
| the package typespec the design holds weakly (`\_weaklyReferenced`) when a module reads the array | golden folds it (INT:3 at `W`) | keeps the operation | left: residue `cases/B/b01_module_reads` |

Rules written twice: the encoding is one function (`boundReduceEnc33`,
TypeEmit.cpp) at every site; what is repeated is the constant mint around
it (MakeConstant, decompile, size, value, const type, `dimFoldSpan79`
span): the law's block is the seventh copy (TypeEmit.cpp 7670, 8356, 8423,
44778, 48313, UhdmExporter.cpp 26643, ParamEmit.cpp 70631). One helper
`mintReducedBound(expr, scope, value, parent)` could hold all of them; not
a defect of this pass.

UHDM's evaluator, measured (a scratch program linking the tree's libuhdm,
not in the patch: `ExprEval::reduceExpr` on golden's unfolded bound, the
operation of the package's own listing, inst = the package): `W-1` INT:3,
`2*W-1` INT:7, `W+1` UINT:5, `W/2` INT:2, `(W-1)` INT:3, `$clog2(W)` UINT:2,
size 64 each, const type 7 / 9: golden's constants in every importer
listing, kind, value text and size. It gives NO span (0:0): the span (the
left operand's, `2*W` for `2*W-1`, `W` inside the parentheses) is the
caller's. So the law's table could be a call of the evaluator on the
emitted operation plus the span rule; the law's output equals it on all
cells.

### Law C (a package typedef with literal bounds in an import copy of a package struct parameter)

| holder | golden's bare copy | base | law |
|---|---|---|---|
| struct member (logic, signed, unsized default, localparam, explicit import, interface importer, importer in a generate loop, module parameter defaulted to it) | yes | qualified shared object | reaches: 8 held-out cells STRICT_EQUAL |
| member typed by an enum typedef; parameter typed by the typedef itself | (equal on base) | equal | - |
| port, variable, function argument of the typedef beside such a parameter | the member's copy | moved toward golden, not equal (other causes) | reaches the member |
| `bit` vector typedef | yes | qualified | LEFT (copyNamedVecTs copies logic only): residue `cases/C/c01_bit_td` |
| member typed by a packed array of the typedef (`c_t [1:0]`) | yes | qualified | LEFT: residue `cases/C/c02_packed_arr_member` |
| nested struct's member, typedef of a typedef | yes | qualified | LEFT (implementer's c08, c10) |

Rules written twice: the bare copy is written three times in buildStructTs
(the parameter-bound twin's copy under paramCloneImportedCopy, § opCloneMemberPkgTdCopy737,
this law) and the same three in buildUnionTs; one function "the
per-reference bare copy of a package vector typedef" could hold all six.

### Law A (a bare read of a package struct parameter in another package parameter's pattern)

| reader | golden types the substituted operation | base | law (verified) |
|---|---|---|---|
| key `u: U`, positional, `default: U`, `parameter` (not localparam), a parameter of a typedef'd struct, nested (H0 read in G) | yes, in every importer: module header import, body import, explicit import, interface, generate importer, a package importer's importer | untyped | reaches all (rtops: every added reference stands at golden's place, with golden's name and actual) |
| a read under `SEL ? U : U2` | golden folds to the picked arm and types it | both arms kept untyped | abstains (§ impSubstCondArmAbstain826v); it typed the unpicked arm before |
| a read under a cast `u_t'(U)` (whole parameter or a member's cast target) | yes (a03_cast; Earlgrey_f49474bc's `cap_t'(ROOT_DECODED_CAP_TX)`, ibex_cheriot_pkg.sv:167) | untyped | reaches (the cast inside a pattern element, `u: u_t'(U)`, is not reached: another cause) |
| parameter typed `typedef u_t uu_t` | yes, actual a clone named bare `uu_t` | untyped | abstains (§ impSubstAliasAbstain826v); it bound `r_pkg::uu_t` before |
| type key `u_t: U` | yes | ours does not substitute at all (another cause) | not reached |
| qualified `r_pkg::U`, whole parameter `H = U`, concatenation, function argument, member select `U.x` | golden reduces or substitutes otherwise | untyped / other | not reached (implementer's a03, a10) |
| the package's OWN listing of the same pattern | yes: `ref_typespec (r_pkg)` on the substituted operation | `ref_obj` (no substitution) | not reached: why no A cell is equal |

The binding (item 3c), read by object identity (scratch refprobe): golden's
actual is a CLONE of the read parameter's struct typespec, parented at a
ref_typespec, held by that one reference; ours binds the package's own
typespec (parented at the package, three holders). Content (name, span,
members) is equal, so neither comparator separates them; it is a residue
of identity. A local parameter of the importer with the read's name
(shadow cells) does not move the binding (the package's parameter, as
golden). Two packages of one name cannot exist (packages are global).

## 3. Fixes (verifier laws, ExprEmit.cpp at the record of law A)

- § impSubstCondArmAbstain826v (`R11V826_CONDARM_OFF`): abstain when the
  read is an arm of a conditional (its syntax parent a conditional
  expression). Cells: `cases/A/a01_tern` (abstains, the base's bytes) /
  `a01_plain` (typed); `a03_cast` (typed). My first form of this fix
  (only a pattern element: parent an assignment pattern item or a simple
  assignment pattern) was gated (binary v1) and cut one of the row's 179
  golden references (work@ibex_tracer at ibex_cheriot_pkg.sv:167:40, a
  read under a cast): measured by refprobe on the gate's database of the
  row against the rebased one, then narrowed to the conditional's arm and
  gated again (section 8).
- § impSubstAliasAbstain826v (`R11V826_ALIASTYPE_OFF`): abstain when the
  read parameter's declared type is an alias of an alias. Cells:
  `cases/A/a02_alias` (abstains) / `a02_direct` (typed).

Switch identity: with `R11V826_OFF=1` the verified binary gives the
rebased binary's bytes; with every switch off, the base's (all grids,
both views). Without my switches the verified binary differs from the
rebased one on exactly 6 cells (a01_tern, a02_alias, gA tern x2,
tdstruct x2), each now the base's bytes.

## 4. The master's held-out cells (item 6)

y01 and y02, both views, exit 0 everywhere, CMP_FAIL on base and patched:

- law B on y01's six bounds: every constant the law writes is golden's
  kind, value, size and span (`W-1` INT:3 at 26:20-21, `2*W-1` INT:7 at
  27:20-23, `W+1` UINT:5 at 28:20-21, `W/2` INT:2 at 29:20-21, `(W-1)`
  INT:3 at 30:21-22; `$clog2(W)` UINT:2 at 31:20-29 unchanged, right on the
  base); no constant right on the base moved.
- law A: 6 references on y01 (work@bus_if, work@leaf, work@top at 22:8 and
  23:8, actual `k_pkg::in_t`), 1 on y02 (work@top at 23:8, `a_pkg::hdr_t`):
  each at golden's place with golden's name and actual (y02's scoped read
  `a_pkg::HDR_DEFAULT` abstains, as golden reduces there).
- law C: six bare copies `two_t` / `sfour_t` (golden holds 76 such
  copies, the base 2, ours 8); the enum member equal before and after.
- key distance (multiset of object keys, golden against ours): y01 1625
  -> 1557 default, 1621 -> 1553 elaborated; y02 1761 -> 1724, 1759 -> 1722.
  Nothing that was right on the base differs from golden on the pass.

## 5. Objects the pass writes that golden lacks

idlist23 keys of the verified database above both golden's and the base's
count: 0 on all 183 cells, both views. By place (the parent operation's
span, the reference's name, the actual): 0 on every cell after the fixes
(4 before: the two tern cells and the two alias cells). Four law-A cells
(a01_plain, a02_direct, a12, gA key_gen / pos_gen) rise by one in the key
`ref_typespec '' 0:0 ^operation` because the base already writes a surplus
of that key at other places; by place each is golden's.

## 6. The row (item 4): Earlgrey_f49474bc

Exports one at a time through the campaign's export lock, census of pass
822 (defcensus5) on each.

| run | binary | mode | time | memory | objects ours | first difference | equal defs (of 727) | equal inst | items equal on the base and not here |
|---|---|---|---|---|---|---|---|---|---|
| base | base | default | 12:54 | 6.84 GB | 8617995 | `top_racl_pkg::racl_policy_vec_t` 55:11 under work@prim_racl_error_arb | 385 | 26980 of 32991 | - |
| reb | rebased | default | 14:05 | 7.27 GB | 8618966 | the same | 385 | 26979 | 1 instance (below) |
| rebt | rebased | testflags | 13:58 | 6.98 GB | 8556976 | the same | 385 | 26804 of 32752 | the same instance (against the implementer's t0) |

Census times 7:25, 8:58, 6:53 (5.2 GB). Groups A, B, C are gone in both
modes; A's 23 definitions now fail deeper (17 at tlul_pkg.sv:47:12, 6 at
98:12: the bound folded in golden's clone, residue a16). Every item of a
new or grown group was already not equal on the base (the verdict counts
moved by the one instance only): `parameter/int_typespec/ref_obj` 2 -> 3
definitions (ibex_lockstep, its first difference moved past C).

Keys (idlist23, default mode): golden-only keys 748495 -> 747703 (792
gone, 0 new); ours-only keys 184313 -> 184492 (0 gone, 179 new, all
`ref_typespec '' 0:0 ^operation`).

The 179 references by place (scratch refprobe over all three databases:
every ref_typespec named after a design scope, parented at an operation,
with a struct actual; key = the reference's name, the operation's file,
line, column and end, the actual's name and span): the rebased database
adds exactly 179 such references to the base's and removes none; 179 of
179 stand at a place where golden holds the same reference with the same
actual name and span; 0 elsewhere. Golden's places of this kind that ours
lacks: 421 on the base, 242 on the pass. By file of the operation: 128
rram_ctrl_pkg.sv, 50 tlul_pkg.sv, 1 ibex_cheriot_pkg.sv. (Golden's actual
is a per-reference clone, ours the shared package typespec: see 2.)

The instance that left equal,
`...u_ibex_lockstep.gen_shadow_regfile_ff.register_file_shadow_i`: the
census run with the BASE database in golden's place against the rebased
one reads that instance EQUAL (4537 records): its content is identical
between base and pass, strict fields included. The move is the census's,
not the pass's: a seventh repair beside the six of
tools/probe/v11u822repro/README.md (the golden chain a failure marks as
compared, gSkip, hides a later item's own difference on the base; once
the parent's earlier difference is fixed, the child reaches the base's
stray `ref_obj(TagSizeECC)` under ibex_pkg's int typespec). The same
base-against-pass census reads 30 more instances not equal (the
prim_fifo_sync instances under the tlul adapters): their reached content
gained law A's reference in a module listing; against golden they read
EQUAL on the base and on the pass.

The verified binary differs from the rebased one only where a read
stands under a conditional or the read parameter's type is an alias of
an alias; the gate's database of the row is compared below.

## 7. Other rows (item 5)

By token over the Surelog suite, the uhdm2rtlil tests and sv-tests (no
black-parrot source read): a package unpacked-array parameter with an
expression bound stands in Earlgrey_f49474bc only among the gate's rows
(Earlgrey_nexysvideo is DEFERRED, IncompTitan SLANG_REJECT; rp32's
tcb_lite_lib_decoder and tcb_lite_dev_gpio and bsg_nonsynth_dpi_rom are
module parameters, which the law leaves); a package struct parameter read
by bare name in another package parameter's pattern: tlul_pkg in
Earlgrey_f49474bc, and in uhdm2rtlil's opentitan_equiv and
pavona_tlul_equiv directories, which are not rows of the gate. No row
was run beside the gate: the content scan is the measure.

## 8. Gate and scan

Prediction for the gate (written before it ran): probe `regressions=0
conversions=0 changes=0 only-fresh=26` (the implementer's 10 and my 16,
all STRICT_EQUAL); surelog, uhdm2rtlil, svtests `regressions=0`, no
CONVERSION, no CHANGE; Earlgrey_f49474bc CMP_NOTEQUAL in both modes. The
content scan: the 26 fresh cases and Earlgrey_f49474bc (both modes); no
other row (by token, no other suite row holds a package unpacked-array
parameter with an expression bound: Earlgrey_nexysvideo is DEFERRED and
IncompTitan SLANG_REJECT; the rp32 and bsg hits are module parameters;
tlul_pkg's pattern reads stand only in Earlgrey_f49474bc among the gate's
rows).

### First gate (binary v1: the first form of the conditional-arm fix)

Exit 0. probe `regressions=0 conversions=0 changes=0 only-fresh=26
only-committed=0`; surelog, uhdm2rtlil `regressions=0 conversions=0
changes=0 only-fresh=0`; svtests `regressions=0 conversions=0 changes=0`
(the TIMEOUT row uvm_tb_build_ss_tb is TIMEOUT in the baseline).
Earlgrey_f49474bc CMP_NOTEQUAL in both modes. No SLANG_CRASH row.

Content scan against the base's control sweep: 26 ONLY_SWEEP (the fresh
cases), 5 NOT_EQUAL: Earlgrey_f49474bc (both modes, predicted) and THREE
rows I did not predict: uhdm2rtlil testflags rp32_r5p_degu_soc_top,
rp32_r5p_mouse_soc_top, rp32_soc_vfriendly. My token search missed
them: tcb_lite_pkg reads its struct parameters TCB_LITE_HSK_DEF and
TCB_LITE_BUS_DEF by bare name in other parameters' patterns (law A; the
trace records them in 13 importing definitions). Read against each row's
own golden (refprobe places and idlist23 keys, control against gate):

| row (testflags) | references added | at golden's place, name and actual | removed | other keys moved | key distance to golden, base -> pass |
|---|---|---|---|---|---|
| rp32_r5p_degu_soc_top | 4 | 4 | 0 | 0 | 26023 -> 26027 |
| rp32_r5p_mouse_soc_top | 4 | 4 | 0 | 0 | 7036 -> 7040 |
| rp32_soc_vfriendly | 26 | 26 | 0 | 0 | 25240 -> 25214 |

In degu and mouse the base already writes more of the key
`ref_typespec '' 0:0 ^operation` than golden at other places, so the
count by key rises while every added object stands where golden holds
it (as on Earlgrey_f49474bc). All three are open rows (testflags
CMP_NOTEQUAL before and after; default is SLANG_REJECT); none of them
changes its gate verdict. The second gate's databases of the three give
the same references as the first's.

The gate's database of Earlgrey_f49474bc (default) against my rebased
export, by refprobe: one reference fewer, work@ibex_tracer at
ibex_cheriot_pkg.sv:167:40-59 (`cap_t'(ROOT_DECODED_CAP_TX)`, a read
under a cast, golden's). The first form of my fix cut it: narrowed to
the conditional's arm (section 3), cells a03_cast and gA3 measured (the
cast reads golden's reference on the rebased and on the new binary),
the whole battery rerun (189 cells, both views: the verified binary
differs from the rebased one only on the six conditional and alias
cells; switch identity 378 of 378), and gated again.

### Second gate (the verified binary)

Exit 0. probe `regressions=0 conversions=0 changes=0 only-fresh=26
only-committed=0` (probe EQUAL=70191 NOT_EQUAL=327 SLANG_FAIL=3
STRICT_NOTEQUAL=2046); surelog `regressions=0 conversions=0 changes=0
only-fresh=0 only-committed=0`; uhdm2rtlil the same; svtests
`regressions=0 conversions=0 changes=0` (BOTH_REJECT=330 DIFFERENT=7
EQUAL=1952 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1, the
TIMEOUT row as in the baseline). No SLANG_CRASH row in any stage.
Earlgrey_f49474bc CMP_NOTEQUAL in both modes; its databases are
byte-identical to my rebased exports (default and testflags): on the
row the verified binary is the rebased one, and section 6 holds for it.

Movers against the prediction: the 26 fresh cases as predicted; no
suite verdict moved; content moved in Earlgrey_f49474bc (predicted) and
in the three rp32 testflags rows (not predicted: read above).

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 825 landed (the merged
sources hold exactly the verifier's change; every other file equal to the
verifier's tree); the tree's build is the landing binary. Base binary:
that head's build.

- The pass's own 50 single-file cells (26 gate cases and 24 residue
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases, every view: 24 were not equal on the base
  and one was judge-equal with a strict difference; all read STRICT_EQUAL
  on the landing binary, and the one that was equal stays so. Residue
  cells: 14 move and stay not equal, 10 keep the base's bytes. No run of
  the landing binary dies.
- 190 held-out cells of earlier landings and of this one: 188 keep the
  base's bytes in the parse view and all 186 that have a golden in the
  elaborated view keep them there. `landing/z01` (struct defaults read by
  bare name in a second struct's pattern, six array parameters with
  expression bounds, members typed by typedefs, three importers) and
  `landing/z02` (a package that imports a package and reads its struct
  default by bare and by scoped name, a typedef of a typedef, an array of
  structs, a struct-typed parameter port in two instances) stay not equal
  and move toward golden in both views: golden's objects ours lacks fall
  from 1487 to 1426 and from 1663 to 1626, ours beyond golden from 138 to
  131 on the first and stay 98 on the second. Both cells are far from
  golden on the base (golden 3545 and 2743 objects, ours 2196 and 1178):
  the pattern of a struct parameter and its copies are most of that gap.
- By object keys: five cell-views of the first law's cells hold the key
  of an unnamed typespec reference under an operation above golden's
  count and the base's, six objects in all. The key holds no place, and
  the base already writes more of it than golden elsewhere in those
  cells. By the place of the parent operation, on those cells and on the
  two held-out ones: 22 typed operations are new against the base, and
  none stands where golden has no typed operation. No key golden holds is
  lost.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=26 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 26 fresh cases are the pass's own (10 of the implementer, 16 of the
verifier) and read EQUAL.

The content scan against the sweep of the head before the pass: the 26
fresh cases, Earlgrey_f49474bc in both modes and the three rp32 rows of
uhdm2rtlil in the testflags mode. The five rows are open rows, read
CMP_NOTEQUAL as before, and gain only references that stand where golden
holds one (the verifier's tables). No other row of a suite and no other
probe case moved.
