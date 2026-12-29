# Pass 855 (implementer): one function for the literal at a target

A merge, not a fix. Base: the master's scratch commit 410c7b335e (the pushed
head 6d65b4ec8a plus passes 846, 843, 851 as verified, task 853 as verified,
pass 850 as delivered). No law is added, removed or renamed, no switch is
added; the measure is that no byte of any database and no exit status
changes. Direction everywhere: LHS, `-`, golden = Surelog v2.3; RHS, `+` =
ours.

## 0. Step 0: the inventory (written before any source edit)

### 0.1 Where the decision is written

`inventory_before.tsv` (this directory) lists every write of `VpiSize`,
`VpiConstType`, `VpiValue` or `VpiDecompile` through a pointer in the three
emitters that hold the target sites (`emitInstance`, which emits a module
variable's initializer; `emitGenScopes`; `emitContAssigns`), 673 writes:
emitContAssigns 330 (49 with no law tag within 60 lines above), emitGenScopes
199 (55), emitInstance 144 (71). Its tag column is the nearest `§` tag above
the write (a heuristic: a write under an untagged rule that follows a tagged
one carries the earlier tag). Most of those writes are not a literal at a
target (range bounds, parameter values, folds of operations, typespec
constants). The writes that decide WHAT A LITERAL LOOKS LIKE WHEN IT STANDS
AT AN ASSIGNMENT'S TARGET are these (lines of the base, ModuleEmit.cpp unless
named):

| site (function) | lines | law tag | literal | target | written |
|---|---|---|---|---|---|
| S1 module `assign` (emitContAssigns) | 80011-80027 | litAdjustAtTarget843 | sized based or string (`sizedLitRhs843`) | `caLhsAdjustBind106`: a plain name of a module body with a typespec; `logicTargetType843` | HEX/OCT/STRING size := target; BIN wider than a logic target: low digits, bare decompile |
| S2 generate-scope `assign`, elaborated (emitGenScopes) | 55625-55641 | litAdjustAtTarget843 | the same | the same | the same |
| S3 generate-scope `assign` of a bare string (emitGenScopes) | 53468-53496 | untagged (wave 62, 26168bc8f6) + litAdjustAtTarget843 | a string literal (`!rhs`: nothing folded it) | the Lhs's slang type; 843: only when `caLhsAdjustBind106` binds and the string is valued | size := the Lhs width |
| S4 module net declaration assignment (emitContAssigns) | 68361-68399 | untagged (bare decimal) + varInitUintMask414 + ndaRealConstKeepsSize585 + ndaParamReadMask592 (call) + ndaTimeLitDecompile585 (call) | a constant of size 64 (a bare decimal), or an INT/UINT whole parameter read | the net's declared type | size := net width; UINT masked to it, decompile the decimal (414, below 64 bits, a bare decimal or a parameter read); a real constant keeps 64 (585) |
| S4 | 68400-68430 | untagged (unbased unsized) | `'0`, `'1` (size -1) | the net's type | size := net width; `'1` UINT all ones, BIN ones above 64 bits; `'x`/`'z` kept |
| S4 | 68431-68524 | ndaUnsizedBasedLitNetWidth529, unszBinXzPrefixMask533 (+ R11V529_UNSZVALID_OFF) | an unsized based literal `'h`, `'o`, `'sb`, `'b` (valued) | the net's type, top view only | size := net width in place; `'b1z`-style prefix worth 1: a FRESH UINT all-ones cell (BIN above 64) |
| S4 | 68525-68611 | untagged (signed re-encode, SignedBinConst) + litAdjustAtTarget843 (hexOct843) + signExtValueKept843v | a signed negative sized literal (`'s`) | the net's type | INT:<value>, decompile the value; signed BIN: re-sized to the net with the widening quirk; 843: signed HEX/OCT not re-encoded unless 843v (narrower than the net) |
| S4 | 68612-68633 | litAdjustAtTarget843 | the cell's own constant: sized based, string, or a string parameter read | the net's type (`logicTargetType843`) | as S1 |
| S5 generate-scope net declaration assignment (emitGenScopes) | 50028-50066 | untagged (bare decimal) + ndaRealConstKeepsSize585 + ndaTimeLitDecompile585 (call) + untagged (unbased unsized) + litAdjustAtTarget843 | size 64; size -1; the cell's own sized/string constant | the net's type | size := net width (no 414 mask); size -1: slang's value as UINT at the net width; else as S1 |
| S6 module variable initializer (emitInstance) | 32606-32621 | litAdjustAtTarget843 | a string literal | an integral variable | size := the variable's width (valued strings) |
| S6 | 32622-32700 | untagged (bare decimal) + tpVarInitSizedByDefault424 + varInitUintMask414 | a literal with no tick | the variable's type (a type parameter's DEFAULT type, 424) | size := width; UINT masked below 64 bits |
| S6 | 32701-32752 | constAdjustAtTarget835 + initSharedByWholeRead835v | a sized or unsized based unsigned literal | a module body's variable not typed by a type parameter | `adjustConstAtTarget835` (ParamEmit.cpp:18570, through `srlgAdjustSize`) |
| S6 | 32753-32774 | untagged (signed re-encode) | a signed negative literal | none (the literal's own width) | INT:<value>, decompile the value |
| S7 instance view's share of a literal Rhs (emitContAssigns) | 78341-78489 | untagged (signExt9 clone through `slAdjustBinConst`, which holds xzLitWidens503 and unszBinXzPrefixMask533) + realFillKeepsDef853v + caDlyParamLitRhsFresh301 + litAdjustAtTarget843 (string share) + caUnsizedBasedLitLhsWidth529 | a BIN constant of the definition; any based literal; a string | the Lhs's slang type | a fresh BIN/INT/UINT clone (`slAdjustBinConst`); the definition's object shared and, for an unsized based literal, re-sized and re-parented |
| S7 | 77925-77940 | litAdjustAtTarget843 | a string literal | | not folded (shared) |
| S8 module `assign` of a parameter read, elaborated (emitContAssigns) | 74543-74606 | elabCaConstLhsSized191 | the definition's folded constant of a parameter read | a plain name Lhs | BIN wider: low digits; other non-DEC: size := Lhs width |
| S8 | 74675-74693 | constAdjustAtTarget835 (read half) | the fold of a never-written variable's unsized decimal initializer | `caLhsAdjustBind106` | `adjustConstAtTarget835` |
| S9 generate-scope cast fold (emitGenScopes, applyCaCastAdjust106) | 55769-55880, 44945-45160 | genCaCastFoldAdjustSize106 | a cast's folded constant | `caLhsAdjustBind106` | design-final re-encode (UINT, masked, decimal decompile) |
| S10 operands of a variable initializer (emitInstance) | 32400-32490, 32498-32604 | varInitOpCastKept404, varInitConcatOperandAdjustSize (r10oth5) | top-level constant operands of a binary op / concatenation | the variable's type | BIN wider: low digits; UINT masked; else size := target |
| S11 a default fill's leaf (emitContAssigns) | 79960-80009 | fillLeafReadResizes729v | a pattern default's leaf constant | the Lhs width | BIN wider: low digits; else size := target |

The models of `CompileHelper::adjustSize` the sites call: `litAdjustAtTarget843`
(EmitHelpers.h:1929, on a UHDM constant: S1, S2, S4, S5), `slAdjustBinConst`
(EmitHelpers.h:1729, on BIN digits: xzLitWidens503, unszBinXzPrefixMask533;
S7 and the instance-share callers), `srlgAdjustSize` (ParamEmit.cpp:18184, on
a parameter's encoding: xzLitWidens503, litOwnSign503; S6 via
`adjustConstAtTarget835`, the parameter-read halves of ParamEmit).

### 0.2 The table as the union of the pieces' clauses

Rows: the literal's form. Columns: the site. `=` the constant as emitted
(unchanged), `T` size := the target's width, digits kept.

| literal | S1 module assign | S2 gen assign | S3 gen string assign | S4 module net decl | S5 gen net decl | S6 variable init |
|---|---|---|---|---|---|---|
| sized HEX/OCT, no x/z | T (843) | T (843) | | T (843) | T (843) | T (835 via srlgAdjustSize) |
| sized HEX/OCT with x/z | = (843 abstains, 503's arm) | = | | = | = | 835: srlgAdjInvalid835v decides |
| sized BIN wider than a logic target | low digits (843) | low digits (843) | | low digits (843) | low digits (843) | low digits (835) |
| sized BIN at a bit/int target | = (843) | = | | = | = | srlgAdjustSize: bit =, int min(own, w) |
| sized BIN with x/z, wider | = (843 abstains: n14) | = | | = | = | x/z widened (503 via 835) |
| sized DEC | = | = | | = | = | = (835 abstains on DEC) |
| signed negative HEX/OCT (`4'shA`) | T unless wider (843v) | T unless wider (843v) | | T, or INT re-encode at the literal width when narrower (843v) | T unless wider (843v) | INT re-encode, own width |
| signed negative BIN (`2'sb10`) | 843 BIN arm | 843 BIN arm | | INT re-encode at the net width, widening quirk | 843 BIN arm | INT re-encode, own width |
| string (<= 32 chars) | T (843) | T (843) | T when bound (843), else = | T (843; also a string parameter read) | T (843; also a string parameter read) | T (843, integral variable) |
| string (> 32 chars) | = | = | = (843 abstains) | = | = | = |
| bare decimal (UINT, 64) | (folded elsewhere) | (folded elsewhere) | | T + UINT mask (414) | T, NO mask | T + UINT mask (414); 424 type-parameter default width |
| real constant | | | | = (585) | = (585) | |
| time literal | | | | T + decimal decompile (585) | T + decimal decompile (585) | |
| unbased unsized `'0` / `'1` | | | | `'0` BIN:0 T; `'1` UINT ones (BIN above 64) | slang's value as UINT at T (`'0` UINT:0) | |
| unsized based `'h`/`'o`/`'sb`/`'b` (valued) | S7 (529, top view) | | | T in place (529, top view only); `'b1z` fresh UINT ones (533) | = (no arm) | 835 HEX/OCT only |

Overlaps: S1 and S2 are one clause (843) with the same predicates; S4 and S5
share 843's call and the string-parameter clause; the 414 mask is written
twice (S4, S6) with the same body; the signed re-encode twice (S4, S6) with
different widths (S6's own width is golden's boundary, the SignedBinConst
top2 measurement the S6 comment records).

Disagreements marked for measurement (step 3): D1 a bare decimal wider than
its net is masked at S4 and not at S5; D2 `'0` is BIN:0 at S4 and UINT:0 at
S5; D3 an unsized based literal takes the net width at S4 and keeps size -1
at S5; D4 a signed negative BIN literal is INT re-encoded at the net width at
S4, goes through 843's BIN arm at S5; D5 a signed negative HEX literal no
wider than its net is INT re-encoded at S4 only when narrower (843v) and the
variable initializer always re-encodes (S6).

### 0.3 The plan

The function is a member `UhdmExporter::litAtTarget` (declared in
include/UhdmExporter.h). The clauses it takes call ModuleEmit.cpp's own
file-static predicates (`caLhsAdjustBind106`, `ndaRealConstKeepsSize585`,
`ndaParamReadSize592v`, `ndaParamReadMask592`, `ndaTimeLitDecompile585`,
`unszLitHasValue529`) and the exporter's members (`rawText`, `setLoc`, the
serializer, `adjustConstAtTarget835`, `comp`), so it is defined in
ModuleEmit.cpp beside them (a definition in EmitHelpers.h would have to move
those six predicates as well; that is a second diff, left for the next merge).
Moves, one at a time with a build and a byte comparison after each: S1 with
S2 (one clause), S3, S5, S4, S6; then S8, which the plan had left out (its
two clauses are self-contained). Not moved in this pass (section 4): S7, S9,
S10, S11 and the three models (`litAdjustAtTarget843`, `slAdjustBinConst`,
`srlgAdjustSize`), which the function and the sites call as they are.

## 1. The function

    enum class LitSite { ModuleCa, GenCa, GenCaString, ModuleNda, GenNda, VarInit,
                         ModuleCaParamFold, ModuleCaParamClone, ModuleCaVarRead };
    struct LitAtTarget {
        LitSite site;          // which site asks: the parameter that carries the site
        bool topView;          // the view (the elaborated cell)
        UHDM::any* rhs;        // in/out: the constant at the target; a clause may hand back a fresh cell
        const Expression* lhs; // an assign's Lhs (ModuleCa, GenCa, GenCaString): bindVariable's target
        const Expression* lit; // the literal as written (an assign's Rhs; VarInit: the initializer)
        const DeclaredType* dt;// a declaration's target type and initializer (ModuleNda, GenNda, VarInit)
        const Symbol* sym;     // the declared symbol (VarInit: its scope for 835)
        const UHDM::any* cell; // the cont_assign the constant belongs to
        std::string where, name;  // the names the traces print
    };
    bool UhdmExporter::litAtTarget(LitAtTarget& q);   // true when a clause changed the constant

What goes in: the constant as emitted (its form is read off the constant and
off `lit`, its written source), the target (an assign's Lhs, which the
function binds through `caLhsAdjustBind106`, or a declaration's
`DeclaredType`), the site and the view. What comes out: `q.rhs`, the
constant as it is written at the target (the same object re-sized or
re-encoded in place, or the fresh cell a clause mints), and whether a clause
changed it. The site kind is the `switch` of the function: each site's arms
in the order they ran at the site, every clause's condition as it was
written, every law's `§` comment, switch and trace string with it.

### 1.1 The moves

After each move: a build, then the md5 of the database, the exit status and
the md5 of stderr of every `dut.sv` / `dut.v` under tests/probe and
tools/probe of passes 843, 414, 529, 533, 585, 592, 424, 835, 503, 853 and
106 (r and v directories; 2305 cells, both views, 4610 runs; the list is
the scratch `fast.lst`) against pristine.bin's.

| move | site | law tags moved | runs | differ |
|---|---|---|---|---|
| m1 | S1 module assign, S2 gen assign (one clause) | litAdjustAtTarget843 | 4610 | 0 |
| m2 | S3 gen string assign | litAdjustAtTarget843, the wave-62 gen-scope string rule | 4610 | 0 |
| m3 | S5 gen net declaration | the untagged bare-decimal and unbased-unsized rules, ndaRealConstKeepsSize585 (call), ndaTimeLitDecompile585 (call), litAdjustAtTarget843 | 4610 | 0 |
| m4 | S4 module net declaration | ndaRealConstKeepsSize585 (call), ndaParamReadMask592 (calls), varInitUintMask414, ndaTimeLitDecompile585 (call), the untagged unbased-unsized rule, ndaUnsizedBasedLitNetWidth529 (+ R11V529_UNSZVALID_OFF), unszBinXzPrefixMask533 (the fresh-cell arm: the function hands the cell back in `q.rhs`), the untagged signed re-encode, litAdjustAtTarget843 (hexOct843 and the cell's adjust), signExtValueKept843v | 4610 | 0 |
| m5 | S6 variable initializer | litAdjustAtTarget843 (string), the untagged bare-decimal rule, tpVarInitSizedByDefault424, varInitUintMask414, constAdjustAtTarget835 (call) with initSharedByWholeRead835v, the untagged signed re-encode | 4610 | 0 |
| m6 | S8 module assign of a parameter read (sites ModuleCaParamFold, ModuleCaParamClone) and of a constant-driven variable (ModuleCaVarRead) | elabCaConstLhsSized191 (its target width with its switch, both arms), constAdjustAtTarget835 (the read half) | 5042 (the list plus the 216 cells of the r10/r11 183 and 191 directories) | 0 |

Two conditions stay at a call site, named: the `assign.kind ==
Assignment` guard of S1 (a property of the statement, true at that point)
and S8's "a negative value abstains" of constAdjustAtTarget835 (`!neg`: the
site minted the constant from the sign; carried over as written, as the
call's guard).

### 1.2 The laws moved

| law | switch(es) | from |
|---|---|---|
| litAdjustAtTarget843 | R11U843_LITADJ_OFF | S1, S2, S3, S4 (two clauses), S5, S6 |
| signExtValueKept843v | R11V843_SIGNEXT_OFF | S4 |
| varInitUintMask414 | R11U414_VARINITMASK_OFF | S4, S6 |
| ndaUnsizedBasedLitNetWidth529 | R11U529_UNSZLHSW_OFF, R11V529_UNSZVALID_OFF | S4 |
| unszBinXzPrefixMask533 (the net-declaration half) | R11U533_UNSZBINXZ_OFF | S4 |
| ndaRealConstKeepsSize585, ndaTimeLitDecompile585 (their calls) | R11U585_NDAREAL_OFF, R11U585_NDATIMELIT_OFF | S4, S5 |
| ndaParamReadMask592 (its calls) | R11U592_NDAMASK_OFF, R11V592_NDAWIDTH_OFF, R11V592_NDABASED_OFF | S4 |
| tpVarInitSizedByDefault424 | R11U424_TPVARINIT_OFF | S6 |
| constAdjustAtTarget835, initSharedByWholeRead835v | R11U835_ADJUSTTARGET_OFF, R11V835_INITREAD_OFF | S6, S8 |
| elabCaConstLhsSized191 | R11U191_UNSIZEDPKG_OFF | S8 |
| untagged: the gen-scope string rule (wave 62), the bare-decimal rule (S4, S5, S6), the unbased-unsized rule (S4, S5), the signed re-encode (S4, S6) | | S3, S4, S5, S6 |

The predicates the clauses call stay where they are (`caLhsAdjustBind106`,
`ndaRealConstKeepsSize585`, `ndaParamReadSize592v`, `ndaParamReadMask592`,
`ndaTimeLitDecompile585`, `unszLitHasValue529`, `caReadsWhole835v`,
`adjustConstAtTarget835`, `litAdjustAtTarget843`, `litValued843`).

## 2. The measure (every count: databases compared / databases that differ)

(a) The probe stage: every tests/probe case's database (check_probe keeps
one per case), pristine.bin's probe-stage sweep against final.bin's (the
probe stage of the gate): 74624 files (databases and `.rc` files), the
statuses of probe.csv equal on every case (both: regressions=0
conversions=12 changes=2 only-fresh=448). The md5 differs on 7 databases,
all cases of pass 730 (r11u730repro C/c01; v11u730repro A/a03, A/a13,
A/a16, R/pc3, R/pc4, R/pc7), and the difference is not this pass's: the
bytes of those cases depend on the LENGTH of the `-o` path (the two sweep
directories have names of different lengths), for both binaries alike.
Each of the 7 re-run at the other sweep's output path: pristine.bin at the
gate's path gives final.bin's sweep bytes, final.bin at the base sweep's
path gives pristine.bin's sweep bytes, 7 of 7. On c01, 12 runs at one path
give one md5 (not random); at a path of 97 characters both binaries write
087bf792..., at 95 or 62 characters both write 2528b13a...; the 6 bytes
that move are a permutation of object ids (3, 5, 7 and 20, 21, 25), the
dump is the same. A layout dependence of the base (an order taken from
addresses, the heap shaped by the path string), reported for the next pass
on 730; measures (b) and (d) ran both binaries at paths of equal length.
So (a): 74624 compared, 0 differ once the path is the same.

(b) The evidence census (`scripts/evidence_census.py --md5`, every `dut.sv`
and `dut.v` under tools/probe, 33240 cells, both views): 66480 runs per
binary; the md5 of the database, the md5 of stderr and the exit status are
equal on 66480 of 66480 (65414 runs write a database; 1062 are sources slang
rejects, exit 3; 4 are the known deaths below, the base's). Exit statuses:
65180 exit 0, 234 exit 4, 1062 exit 3, 4 exit 5, the same in both.

(c) The gate and the content scan. Predicted before the gate: the
gate's mover lines are the base's alone (the committed baselines are
6d65b4ec8a's: surelog 61 CONVERSION lines, uhdm2rtlil 16, probe about 15
CONVERSION and CHANGE lines and about 760 fresh cases, sv-tests whatever
passes 846, 843, 851, 850 and task 853 moved), every one of them read the
same by pristine.bin; this pass moves no row and adds no tests/probe case
(its cells are under tools/probe); 0 regressions.

Measured: the gate (stages probe, surelog, uhdm2rtlil, svtests; final.bin)
exit 0, its `regressions=` lines:

    probe      regressions=0 conversions=12 changes=2 only-fresh=448 only-committed=0
    surelog    regressions=0 conversions=61 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=16 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

the base's movers alone, as predicted (the probe stage of pristine.bin's own
sweep reads the same line). The content scan against the control sweep of
the head 851 (`control/base851`): 74627 pairs, 74558 STRICT_EQUAL and 2
RAW_STRICT_EQUAL (tests/probe r11u123canon t07_nested_struct_dag16; sv-tests
tnoc), content moved on 67, every one of them the base's work after 851:
the 56 cases of task 853 and pass 850 that the control does not have
(ONLY_SWEEP: 28 r11u853repro, 28 r11u850repro); the three probe
conversions of pass 850 (v11u276repro VC/vc03_class_static, v11u410repro
VP/vp03, v11u479repro VC/vc19); its four uhdm2rtlil rows in both modes
(yosys_issues issue_3773 v2, sv_elab_issues issue_78 v0, issue_191 r35,
issue_289). pristine.bin gives final.bin's bytes on all of them: the 59
probe databases by (a), the 8 uhdm2rtlil databases re-run with
pristine.bin at an output path of the gate's length, 8 of 8 equal md5. (The
control's bytes differ from this sweep's on nearly every pair because its
binary is the head 851's, which lacks 850 and 853: ids move; the scan reads
content, and no other row's content moved.)

(d) Every switch still does what it did: with the switch set, pristine.bin
and final.bin on the law's own cells (tests/probe and tools/probe, r and v
directories of its pass), both views. The last column counts the runs in
which the switch moves the bytes against the default (each switch is live
on its cells).

| law (pass) | switch | runs | differ | moved by the switch |
|---|---|---|---|---|
| 843 | R11U843_LITADJ_OFF | 398 | 0 | 136 |
| 843 | R11V843_SIGNEXT_OFF | 398 | 0 | 50 |
| 843 | R11U843_OFF | 398 | 0 | 226 |
| 843 | R11V843_OFF | 398 | 0 | 104 |
| 414 | R11U414_VARINITMASK_OFF | 494 | 0 | 42 |
| 414 | R11U414_OFF | 494 | 0 | 386 |
| 529 | R11U529_UNSZLHSW_OFF | 176 | 0 | 52 |
| 529 | R11V529_UNSZVALID_OFF | 176 | 0 | 10 |
| 529 | R11U529_OFF | 176 | 0 | 140 |
| 529 | R11V529_OFF | 176 | 0 | 16 |
| 533 | R11U533_UNSZBINXZ_OFF | 702 | 0 | 134 |
| 533 | R11U533_OFF | 702 | 0 | 532 |
| 585 | R11U585_NDAREAL_OFF | 750 | 0 | 66 |
| 585 | R11U585_NDATIMELIT_OFF | 750 | 0 | 66 |
| 585 | R11U585_OFF | 750 | 0 | 285 |
| 592 | R11U592_NDAMASK_OFF | 378 | 0 | 34 |
| 592 | R11V592_NDAWIDTH_OFF | 378 | 0 | 36 |
| 592 | R11V592_NDABASED_OFF | 378 | 0 | 2 |
| 592 | R11U592_OFF | 378 | 0 | 114 |
| 592 | R11V592_OFF | 378 | 0 | 56 |
| 424 | R11U424_TPVARINIT_OFF | 422 | 0 | 22 |
| 424 | R11U424_OFF | 422 | 0 | 302 |
| 835 | R11U835_ADJUSTTARGET_OFF | 418 | 0 | 92 |
| 835 | R11V835_INITREAD_OFF | 418 | 0 | 14 |
| 835 | R11V835_INVALID_OFF | 418 | 0 | 12 |
| 835 | R11U835_OFF | 418 | 0 | 248 |
| 835 | R11V835_OFF | 418 | 0 | 46 |
| 191 | R11U191_UNSIZEDPKG_OFF | 138 | 0 | 32 |
| 191 | R11U191_OFF | 138 | 0 | 108 |

Total (d): 12038 runs per binary, 0 differ.

Deaths: the base and this pass alike, both known (results/known_deaths.txt,
slang's): tools/probe/r11u853repro/cases/TU/tu03_packed_fn and
tools/probe/v11u511repro/slfail/CQ/cq04_param, both views, exit 5 `std::get:
wrong index for variant (in slang's compilation, before the export)`. No
death only the new binary has.

## 3. The disagreements, read against golden

Minimal pairs under `cases/` (this directory), both views; uhdm-cmp, then the
strict comparator; Surelog's logs free of `ERR:` and `SNT:`; pristine.bin and
final.bin write the same bytes on every cell (pn=SAME). In every pair the
module-body side is STRICT_EQUAL and the other side differs from golden only
at the constant (D4 also at an int_typespec's place, which its module-body
twin has too: not this table).

| row | pair | golden | ours | reading |
|---|---|---|---|---|
| D1 a bare decimal wider than its net | cases/D1/m `wire [1:0] w = 5` / cases/D1/g the same in `if (1) begin : g` | UINT:1 at both sites (masked) | S4 UINT:1; S5 UINT:5 | GAP of S5: the 414 mask is missing at the generate scope's net declaration |
| D2 `'0` at a net | cases/D2/m / cases/D2/g `wire [3:0] w = '0` | `BIN:0`, decompile `'0`, const type 3 at both | S4 the same; S5 `UINT:0` const type 9, decompile `0` | GAP of S5: its size -1 arm folds through slang's value; golden keeps the literal as S4 does |
| D3 an unsized based literal at a net | cases/D3/m / cases/D3/g `wire [39:0] w = 'h5` | `HEX:5`, decompile `'h5`, size 40 at both | S4 the same (529); S5 `UINT:5` decompile `5` | GAP of S5 (the same size -1 arm; step 0 read it as "kept at -1": it is folded to UINT) |
| D4 a signed negative BIN literal at a net | cases/D4/m / cases/D4/g `wire [7:0] w = 2'sb10` | `INT:191` size 8 (the widening quirk) at both | S4 the same; S5 `BIN:10` size 2 | GAP of S5: the signed re-encode is missing at the generate scope's net declaration |
| D5 a signed HEX literal no wider than its target | cases/D5/n `wire signed [3:0] w = 4'shA` / cases/D5/v `logic signed [3:0] w = 4'shA` | `HEX:A`, decompile `4'shA` at both | S4 the same (843); S6 `INT:-6` | GAP of S6: the variable initializer's signed re-encode lacks the HEX/OCT clause (hexOct843) the net declaration has |

No disagreement measured is golden's own boundary: S1 and S2 were already
one clause; S4 and S5 are one rule in golden on every row measured, and S6
agrees with S4 on the signed HEX literal (the S6 own-width re-encode stays
the boundary its comment records for a signed BIN literal, SignedBinConst
top2). So the next pass on constants has one clause to write per gap, at the
one function: D1-D4 make the GenNda arm the ModuleNda arm (the only
remaining difference of the two arms is the top-view guard of 529 and the
cell test of 843), D5 adds hexOct843 to the VarInit arm.

## 4. What is left

### 4.1 Sites that decide the arm, before and after

Before: 11 sites (S1 to S11) holding the 20 pieces of the decision that are
the rows of table 0.1, 15 of them at the seven sites S1 to S6 and S8. After: those seven sites call
`litAtTarget` (nine calls: ModuleCa, GenCa, GenCaString, ModuleNda, GenNda,
VarInit, ModuleCaParamFold, ModuleCaParamClone, ModuleCaVarRead); four sites
still decide outside it:

| site | why it did not move in this pass |
|---|---|
| S7 the instance view's share (`signExt9` clone, caUnsizedBasedLitLhsWidth529, the string share, caDlyParamLitRhsFresh301, realFillKeepsDef853v) | the encoding is decided together with the object identity (which constant the elaborated cell holds: the definition's object, a fresh clone, a clone of the definition's); the identity has to be split from the encoding before the encoding can move, a change of structure, not a move |
| S9 genCaCastFoldAdjustSize106 | the fold of a cast (the folded value, not a literal) with a design-final consumer (applyCaCastAdjust106): the fold decision of section 4.2 |
| S10 varInitOpCastKept404, varInitConcatOperandAdjustSize | operands of an operation at a target, not the literal at the target; the same adjustSize arms (BIN low digits, UINT mask, else the width) written a third and fourth time: the first candidates once S7 is split |
| S11 fillLeafReadResizes729v | a pattern default's leaf, the same arms again |

The three models stay as they are and are called: `litAdjustAtTarget843`
(EmitHelpers.h), `slAdjustBinConst` (EmitHelpers.h), `srlgAdjustSize`
(ParamEmit.cpp, reached through `adjustConstAtTarget835`). They are three
transcriptions of one Surelog function on three representations (a UHDM
constant, BIN digits, a parameter's encoding); merging them is the
representation decision the next merge has to make first.

### 4.2 The three decisions not in this pass (inventory for the next merge)

| decision | functions | sites (calls) | law tags at them |
|---|---|---|---|
| the fold of an expression to a constant | `tryFoldConst` (ExprEmit.cpp:19673; 7 calls: ModuleEmit 5, ExprEmit 1, ParamEmit 1), `foldSigned9` (ParamEmit, 4), `srlgArithFoldSigned` (ParamEmit.cpp:3583, 3), `caFoldEnc27` / `caLeafEnc27` (ModuleEmit.cpp:44314 / 44247; 16 / 5), `resolveConstExpr` / `constCallFold` (ModuleEmit.cpp:81425 / 81654; 4 / 5) | about 50 | caFoldEnc27's family, unaryFoldOperandSize843, unaryOpndTree843v, unaryFoldScope843v, sizedFoldOverflowKeeps807, genCaCastFoldAdjustSize106, constCallFoldAdjustSize63 |
| INT or UINT of a folded value | `isIntEncoded` (ExprEmit.cpp:20587; 10 calls: ExprEmit 7, ParamEmit 2, TypeEmit 1), the `paramIntEnc` flag of ParamEmit (14 uses), `pkgSubstIntEnc50` (5) | about 30 | ownPkgReadFoldIsInt712, qualReadFoldTakesStoreTs712, uintUnsizedOperand793v, ovUintAbove63Keeps64_793 |
| which typespec object a declaration binds | the typespec emitters of TypeEmit.cpp and the pending-typespec drains of ModuleEmit (`drainElabPortTs`, `materializeDefNetTs`, `pendingParamCloneTs`, `pendingSysFuncTs`) | not counted in this pass | ndaSysCallNetTs212, caAnySysCallLhsTs428, bitsLitUnsizedCloneTsCopy682v and the typespec laws of passes 845 and 847 |

No independent verifier has run on this pass yet.
