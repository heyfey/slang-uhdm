# Pass 734 (implementer): ibex rows, package typedefs and package bounds

Base: 0a857e299.  Targets, in the brief's order: ibex_dummy_instr (u),
ibex_cs_registers (u), ibex_if_stage (u).  No independent verifier has run on
this pass yet.

**Result: ibex_dummy_instr and ibex_if_stage read STRICT_EQUAL in both modes**
(dummy_instr default 15643 objects, testflags 15553; if_stage default 43783,
testflags 43693; both NOT_EQUAL stage1 on the base).  ibex_cs_registers stays
NOT_EQUAL stage1 in both modes: three of its causes are taken, the fourth is
named below.

## Table by cause

Direction: golden (Surelog) first, ours second.

| Row | Mode | What differs (first divergence first) | Cause | Taken |
|---|---|---|---|---|
| ibex_dummy_instr | both | 1. header parameter `RndCnstLfsrSeed` typed `lfsr_seed_t` (ibex_pkg `typedef logic [LfsrWidth-1:0]`): the module listing's typedef clone, range left bound golden INT:31 size 64, ours the operation `LfsrWidth-1` | a module parameter typed by a PACKAGE typedef folds the clone's bounds in every listing but the package's own definition one | § modParamPkgTdCloneFold734 |
| | both | 2. instance `lfsr_i`: the continuous assignment's read of `StatePerm` (overridden `.StatePerm(RndCnstLfsrPerm)`, a header parameter defaulted to the ibex_pkg concatenation `RndCnstLfsrPermDefault`): golden BIN 160 bits, ours HEX | the relayed actual's elaborated value is the kept reference of pass 534 (mdimRefConcatKeepsRef534) when the instance is emitted, so pass 722's unreduced test (ovCatParamFoldsBin722) missed it | § ovCatRelayChainBin734 |
| | | after: STRICT_EQUAL both modes | | |
| ibex_if_stage | both | 1. the same `RndCnstLfsrSeed` bound (cause 1 above) | as above | § modParamPkgTdCloneFold734 |
| | both | 2. `gen_prefetch_buffer.simutil_get_scramble_key` (an `export "DPI-C"` automatic function in a generate block): golden vpiAutomatic:1, ours unmarked | an exported function keeps its own `automatic` keyword | § dpiExportOwnAutomatic734 |
| | | after: STRICT_EQUAL both modes | | |
| ibex_cs_registers | both | 1. header parameter `logic [PMP_ADDR_MSB:0] PMPRstAddr[PMP_MAX_REGIONS]`: element range left bound golden UINT:33 size 32 with an unnamed reference to an int_typespec copy, ours size 64 and no typespec | the element bound of an unpacked-array MODULE parameter that is the bare name of a package parameter is that parameter's value constant (the package twin is pkgParamUnpackedElemFoldConst) | § modArrElemBarePkgBound734 |
| | both | 2. `mcounteren_we = mcounteren_writable_i == IbexMuBiOn` (always_comb): golden's folded `IbexMuBiOn` carries a reference named `work@ibex_cs_registers` onto a copy of `ibex_mubi_t`, ours none | pass 471's typedef clone (impTdParamCaFoldTs471), for an operand inside a module process | § procOpTdImpFoldTs734 |
| | both | 3. `.ResetValue({MSTATUS_RST_VAL})` of `u_mstatus_csr`: the struct member `mpp: PRIV_LVL_U` golden BIN `2'b00`, ours UINT 0 | an enum-constant setter in the substituted struct pattern is the enum member's literal form | § ovCatStructEnumLiteral734 |
| | both | 4. `gen_cntrs[0].gen_imp.mcounters_variable_i` `.ProvideValUpd(Cnt == 10)` (generate loop): golden BIN `1'b0` with the formal's reference, ours UINT 0 `0` | an override that is a comparison folds to BIN at the formal's width | not taken (next pass) |

Distances, object keys golden and ours do not share (idlist; the same in both
modes), base -> final: ibex_dummy_instr 610 -> 584, ibex_if_stage 2416 ->
2378, ibex_cs_registers 1541 -> 1529 (the equal rows keep keys only in objects
neither comparator reads).  Plain dump diff lines, final: dummy_instr 15151 /
15157, if_stage 45178 / 46102, cs_registers 21218 / 21188.

Shared causes: cause 1 of dummy_instr and if_stage is one cause.

Overlap note for the master: § modParamPkgTdCloneFold734 decides the bound of a
PACKAGE typedef's clone in a MODULE parameter's listing; the package's own
listings are pass 732's ground and are not touched (the law reuses pass 18's
pkgTdOwnDefView answer for the module copy).

## § modParamPkgTdCloneFold734 (src/ParamEmit.cpp, makeParamTs typedef-clone arm; switch R11U734_MODPARAMTDFOLD_OFF)

A parameter of a module or an interface typed by a typedef declared in a
package: the clone of the typedef's typespec in the parameter's listing is
built with the package's own fold rule (pkgTdRangeViewFold18: only the home
package's definition listing keeps the symbolic bound), not the module
parameter's (which kept it).  Pairs: F/f01 (package typedef) against B/b01 (a
module typedef: golden keeps the operation); A/a01 against A/a14.  Grid:
header and body parameters, localparams, an override (b04), three instances
(b10), a generate-for of three (b11), `$clog2` and other bound operations (b05,
b06, b12 to b14), an explicit import (b09), a package importing a package
(f05), a 1-D relay (C/c04, c05, c06).  Residues (tools/probe): A/a02 (the type
qualified `p::t`), a04 (a `[W:0]` typedef), a06 and a11 to a13 (a body variable
and other parameter kinds: another cause in front), B/b02 (an interface), b03
(a generate localparam: golden unsupported_typespec), b07 (a 2-D typedef),
F/f02 (a module typedef over a package parameter), f03, f04.

## § dpiExportOwnAutomatic734 (src/TaskFuncEmit.cpp, the dpiExport branch; switch R11U734_DPIEXPAUTO_OFF)

A function or task named by an `export "DPI-C"` declaration and declared
`automatic` carries vpiAutomatic in golden; ours dropped it on the export
path.  Pairs: D/d01 against d04 (exported, no keyword: unmarked), d01 against
d02 (not exported: the base marks it), d03 against d09 (`static`).  Module
level d03, a task d06, a package d08.  A class method abstains (an export
never names one).

## § pkgBareBoundFoldConst734 (src/TypeEmit.cpp, emitBound keep site; switch R11U734_BAREPKGBOUND_OFF)

The whole range bound of a module parameter's type is the bare name of a
package parameter reached through an import (`parameter logic [W:0] P`):
golden holds the substituted value constant pass 9 writes for such a leaf
inside an operation (the value at the parameter's width, a reference to a
copy of its typespec, at the name's span), ours kept the ref_obj (pass 602's
residue PT p26).  Pairs: E/e01 against E/e02 (the bound a module parameter),
e01 against e07 (qualified: already substituted by the base).  Grid: header and
body parameters, a localparam, an explicit import, three instances with an
override (e08), a generate-for of three (e09), an untyped and a `logic [7:0]`
package parameter, `[31:W]`, A/a08.  Abstains in a generate block (E/e12:
golden keeps the reference in one listing and folds it in the other; the
first build wrote two objects golden does not have there, caught by the
object list); an interface (e14) moves nearer but stays open on another cause.

## § modArrElemBarePkgBound734 (src/ParamEmit.cpp, makeUnpackedArrayParamTs; switch R11U734_ARRELEMPKGBOUND_OFF)

The element bound of an unpacked-array parameter of a module or an interface
that is the bare name of a package parameter takes the substitution
pkgParamUnpackedElemFoldConst gives a package's own parameter.  The
reference is named by the reference that holds the array (empty where the
parameter holds it: golden E/e19's three listings ``, `work@top`,
`work@top.P`).  Pairs: E/e19 against E/e15 (the bound a module parameter, kept
as written by pass 680).  Grid: a localparam (e18), three instances with an
override (e17), E/e03, A/a09.  The qualified form `p::W` (E/e16) abstains.

## § ovCatRelayChainBin734 (src/ParamEmit.cpp, the admission of pass 722's override fold; switch R11U734_OVCATCHAIN_OFF)

An override actual naming a parameter whose elaborated param_assign pass 534
keeps as the reference to a concatenation-valued parameter (recorded in its
drain list) is admitted to pass 722's BIN fold; a chain that does not end at a
foldable concatenation leaves the base's answer.  Pairs: C/c01 (the relayed
value a concatenation: BIN) against C/c13 (a plain literal: HEX in golden
too); c01 against c03 (the actual names the package parameter directly).
Grid: c07 (a middle module with an override, two instances), c08 (a second
relay), c09 (two operands), c11 (generate x3), c14 (two instances and one in a
generate block).  Residues: c02 and c13 (the full name of another object), c10
(qualified), c12 (a replication).

## § procOpTdImpFoldTs734 (src/ExprEmit.cpp, the fold stamp; switch R11U734_PROCOPTDFOLD_OFF)

Pass 471's per-reference typedef clone for a fold of an imported package
parameter typed by a package typedef that is an operand inside a module
process or a generate block's process: golden `logic_typespec (t)` with its
alias, the reference named after the module (or the generate block), the
constant left at its operation.  Pairs: G/g01 against g02 (a written vector
type: the base stamps the definition object), g01 against g03 (a continuous
assignment: pass 471), g01 against g05 (qualified: golden no reference), g08
(generate block) against g09 (a function body: golden no reference).  Grid: a
case item (g06), three instances (g07), always_ff (g10), `&` (g11), an
explicit import (g12), two parameters (g13), a typedef with literal bounds
(g04).

## § elabOvCatOpFormalTs734 and § ovCatStructEnumLiteral734 (src/ParamEmit.cpp, the `.P({S})` struct-concatenation override arm)

§ elabOvCatOpFormalTs734 (R11U734_OVCATOPTS_OFF): the kept concatenation of
an override `.RV({R})`, R a struct parameter, carries the reference a folded
override's constant carries (named by the instance, onto the object the
formal's own elaborated reference binds) only where a continuous assignment of
the child's body reads the formal whole.  Pairs: H/h05 against h13 (folded:
the base), h20 (always_comb reader: no reference in golden), h23 (always_ff:
the ibex_csr shape, no reference; this is why ibex_cs_registers' override gets
none), h21 (not read), h25 (a select read).  Grid: h09 (three instances), h10
(a `logic` formal), h11 (an untyped formal), h15 (a middle module overridden
or not).  Abstentions: h24 (a reader in a generate block of the child), h22
(`~RV`: the reference is written, golden also keeps the negation over a
ref_obj), h12 (the instance in a generate block of the parent: another
cause), h07 and h08 (a negation or two operands: golden keeps the operation
where the base folds).  The first version bound the definition's typespec
(testflags H/h05: the ref_obj inside it was then bound by the elaboration);
it binds the elaborated parameter's object through pass 618's drain.

§ ovCatStructEnumLiteral734 (R11U734_OVCATENUM_OFF): an enum-constant setter of
that substituted pattern is the enum member's literal form at the member's
width: golden BIN `2'b00` (h01, h04), `2'b11` (h03), HEX `2'h1` (h16), INT `1`
for an implicit member (h17), INT `2` for `2'd2` (h18); a plain decimal member
is the base's decimal fold in golden too (h19).  An enum with no written base
abstains (not measured).

## Coverage

Grid: 113 cells under cases/ (A to H), both modes.  89 read STRICT_EQUAL in
both modes on the final binary (tests/probe/r11u734repro/cases, 64 of them not
equal on the base); 24 stay open (tools/probe/r11u734repro/cases), none of them
further from golden than on the base by the dump distance; no cell equal on the
base leaves STRICT_EQUAL.  Object lists (lcobjects): idnew 0 on every cell but
H/h12 and E/e12, one key each: h12 one more ref_typespec under an operation
than golden and the base (golden's outer reference is written, the base's inner
one is the other cause named above); e12 one more ref_typespec under a
constant (the law's two bound constants match golden's line for line; the
extra reference is in the generate block's fold, the base's cause).

Switch-off identity: with the eight R11U734_*_OFF switches set, the final
binary writes the base's bytes on all 113 cells in both modes and on the three
target rows in both modes.

Neighbouring probe cases (passes 152, 471, 496, 534, 602, 618 and its
verifier, 680, 722 and its verifier, 726, 728, 731; 654 cases, both modes) on
the final binary: none leaves STRICT_EQUAL; one case's bytes move
(v11u618repro TP/tp03, STRICT_EQUAL before and after: a module parameter typed
by a qualified package typedef, § modParamPkgTdCloneFold734).

## Surelog bugs

None found by this pass.

## Predicted movers

uhdm2rtlil stage: ibex_dummy_instr and ibex_if_stage, default and testflags,
CMP_NOTEQUAL -> equal (4 rows).  ibex_cs_registers, ibex_top and
ibex_top_tracing stay open (cs_registers' fourth cause; ibex_top contains the
other ibex causes).  Probe stage: the 89 new cases, equal.  Surelog stage: no
row predicted to move.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary,
exit 0.  probe: regressions=0 conversions=0 changes=0 only-fresh=89 (the 89
cases of this pass, all EQUAL); surelog: regressions=0 conversions=0
changes=0; uhdm2rtlil: regressions=0 conversions=4 changes=0 (ibex_dummy_instr
and ibex_if_stage, default and testflags, CMP_NOTEQUAL -> CMP_EQUAL, strict
equal), exactly the predicted movers.

Content scan against the base's control sweep: 100 databases moved content
(89 new cases; the ten ibex databases of ibex_dummy_instr, ibex_if_stage,
ibex_cs_registers, ibex_top and ibex_top_tracing, both modes; one probe case
of another pass), plus one RAW_STRICT_EQUAL (r11u123canon t07, same content).
The probe case is a slip: r11u284repro F/f15_sv_header (`parameter
q2::row_t UT`, row_t a typedef over a typedef) stays STRICT_NOTEQUAL name in
both modes, but § modParamPkgTdCloneFold734 gives the module's clone of
row_t an element typespec and a range, and golden has no clone there (the
qualified type binds the package's own typedef object), so the dump distance
grows (187 -> 214 default, 213 -> 240 testflags).  The fix is the
abstention CLAUSES already names for a qualified type (A/a02): the law skips a
parameter whose declared type is a NamedType over a ScopedName.  It was written
and reverted after the gate so that the delivered patch is the gated binary.
It belongs to the verifier or the next pass.
