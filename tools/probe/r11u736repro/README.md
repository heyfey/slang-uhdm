# Pass 736 (r11u736repro): package pattern reads, both package listings

Implementer: pass 736, base e634db5dd (Surelog and UHDM v1.96), three rounds.
No independent verifier has run on this pass yet (the verifier follows).

Verdict: five switched laws. They remove the package-listing layer of the two
target rows (struct_param_compare_genif, StructPatternCompare): the
concatenation folds of the elaborated listing and of the importing module's
copy, the per-read typespec copy of the definition listing (C1), and the
struct an array parameter's element binds in the elaborated listing (C7, round
three). Round three also widened § pkgElabCatImportCopy736 to a module with a
parameter port list (C8). Neither target row converts. The next head, in both
modes and both rows, is a generate-scope localparam's range bound that names
an imported package parameter (C9 below); the stop rule ended the round there.

Distances (object keys golden and ours do not share: multiset of kind, name,
line and parent kind) and verdicts, base against the delivered binary:

| row | mode | base | patched | verdict base / patched |
|---|---|---|---|---|
| struct_param_compare_genif (u) | default | 1204 | 1130 | CMP_FAIL / CMP_FAIL |
| struct_param_compare_genif (u) | elab | 1252 | 1174 | CMP_FAIL / CMP_FAIL |
| StructPatternCompare (s) | default | 1315 | 1255 | CMP_FAIL / CMP_FAIL |
| StructPatternCompare (s) | elab | 1371 | 1307 | CMP_FAIL / CMP_FAIL |
| struct_param_indexed_member_read (u) | both | 750 / 785 | unchanged | CMP_FAIL (not worked) |
| FuncStructVal (s) | both | 861 | unchanged | CMP_FAIL (not worked) |

(The uhdm2rtlil row's test flags are the default mode; the Surelog row's test
flags are the elaborated mode.)

## The chain of genif and spc

Direction: golden (Surelog) first, ours second.

| cause | where | what differs | removed by |
|---|---|---|---|
| C0a | package, elaborated listing | a concatenation member of an element of an unpacked array of struct patterns, and of a struct whose member width names package parameters: golden one BIN constant, ours the concatenation | § pkgElabPatCatFold736 |
| C0b | package, elaborated listing | `sel: SeedInfoSel` in an array element: golden the clone of the parameter's elaborated value (typespec reference, parented at its param_assign), ours a bare constant | § pkgElabArrMemberParamClone736 |
| C0c | importing module, definition listing | the package value's copy: the same concatenation folded, parented at the tagged_pattern | § pkgElabCatImportCopy736 |
| C1 | package, definition listing | a parameter read in a pattern (`sel: SeedInfoSel`, the concatenation's leaves) references a COPY of the parameter's typespec with its range as written (`BankW - 1`, ref_obj `p::BankW` without actual); ours referenced the parameter's own typespec, whose ref_obj is bound | § pkgDefPatReadTsCopy736 |
| C7 | package, elaborated listing | the element of SeedInfoPageSel's array typespec: golden binds the struct the elaborated listing holds as its typedef (member range folded, `INT:3`), ours bound the definition listing's struct (member range the `BankW+PageW-1` operation). uhdm-cmp's first divergence after C1 | § pkgElabArrElemOwnTypedef736 |
| C8 | importing module with a parameter port list, definition listing | IsolatedPageSel's copy: golden folds the concatenation as in a module without parameters; ours kept it, because that copy is emitted in the elaborated shape (the base's flip for a module with a port list) and the round-two predicate read the flipped view | § pkgElabCatImportCopy736, widened to the physical view (G/r4 against G/r1) |
| C9 (next head, not taken) | importing module, definition listing, generate block | `localparam logic [PageW-1:0] CurPage = k` in a generate-for: the localparam's typespec range keeps `ref_obj PageW` (no actual) in golden; ours folds PageW to its value constant (UINT:3 with an int typespec). uhdm-cmp's first divergence after C8, both modes, both rows | not taken: range bounds of a typespec, pass 734's ground (header range bounds; its law "a bare package parameter as a range bound is its value constant" landed after this base). Minimal source below |
| C2 | importing module, definition listing, generate block | a generate localparam typed by an imported struct typedef: golden `unsupported_typespec (pa_t)`, ours the struct_typespec (cases/I i2 and i5 against i1, module body) | not reached |
| C3 | elaborated generate scopes | the generate localparam CurAddr keeps its pattern operation in golden, ours one 6-bit constant | not reached |
| C4 | elaborated generate-if comparisons | golden shares and reparents the operands, typespec references on element operations, empty ref_typespec names | not reached |
| base, s18 | elaborated module's flattened copy | a folded member constant carries `ref_typespec (work@top)` in ours, none in golden (already in the base, cases/L s18, s19) | not reached |

C7 is read with an objwalk tool built against the pinned UHDM (scratch, not
committed; tools/probe/v11u619repro/bin/objwalk.cpp is the source) and a
reference walker that prints, for every ref_typespec, its parent and its
actual with the actual's parent. Round two's reading of C7 was "golden writes
a copy of the struct per read, ours binds the package's definition struct".
The pairs of round three divide that in two:

- The per-read copies (golden genif: 6 under the array parameter's typespec
  copies, 2 per generate-if comparison of the definition listing, 16 under the
  elaborated CurAddr operations, 3 at the param_assign of IsolatedPageSel's
  copies; grid S: s11 one per importing module's copy and instance and one per
  read at the param_assign, s15 three for two instances) each hold the
  elaborated typedef's content: members with folded ranges. Ours already binds
  a struct of that content in every one of those places (the importing
  module's typedef or a copy parented at the parameter). The comparators read
  the bound object's content, not its parent or identity: T/t4 (golden 4
  per-read copies, ours the module's shared struct) reads STRICT_EQUAL. Those
  copies are not written.
- The one place ours bound different CONTENT is the element of an unpacked
  array parameter's typespec in the package's ELABORATED listing: ours bound
  the definition listing's struct (unfolded member range). That is the
  uhdm-cmp head, and it is § pkgElabArrElemOwnTypedef736.

The grid's answers, per question (cases/T, cases/S in scratch, cases/G):
- Which reads: the array parameter's element (t1: the elaborated listing's
  own typedef; t2, t4: with an importing module, the struct that listing
  shares with the module); a struct parameter that is not an array already
  binds its listing's typedef in the base (t8); two unpacked dimensions as one
  (t9: the binding moves as in t1; the row holds another cause, the
  parameter's range); a literal member range reads the same content either way
  (t7, STRICT_EQUAL before and after).
- Nested struct: the outer struct's binding carries the inner (t13, the inner
  member's range folded in the elaborated listing's typedef: STRICT_EQUAL
  after).
- Alias: golden binds an `unsupported_typespec` in one listing (t12): not
  modelled; the law abstains (the element is not a struct_typespec of the
  definition listing's typedefs in that shape).
- Enum and union elements: golden binds each listing's own typespec, as the
  base does (t10 STRICT_EQUAL; t11 holds another cause); the law reads struct
  elements only.
- A range naming a parameter of another package: not measured in this round.

C1 and C7 share no code. Both run at the end of export in the finish241
lambda of src/UhdmExporter.cpp, one after the other. Their predicates divide by
listing and by kind: C1 acts in the package's DEFINITION listing on a scalar
(bit, logic or int) parameter read inside a pattern and writes a per-read COPY
whose content differs from the original (the range as written, an unbound
ref_obj). C7 acts in the package's ELABORATED listing on the struct element of
an array parameter's typespec and writes no object: it rebinds the reference
to the struct that listing already holds. The same Surelog mechanism stands
behind both (getValue's component arm clones the parameter's Rhs and its
typespec reference, CompileExpression.cpp:1341-1372); only C1's copies differ
from what ours already binds.

Minimal source of C9 (tools/probe/r11u736repro/cases/H/h2; h3 the same
under generate-if; h1, at module level, STRICT_EQUAL on the base; h4, the
qualified `p::PW`, golden folds to a constant):

    package p;
      parameter int PW = 3;
    endpackage
    module m import p::*; (output logic [1:0] q);
      for (genvar k = 0; k < 2; k++) begin : g
        localparam logic [PW-1:0] C = k;
        assign q[k] = C[0];
      end
    endmodule

Golden: the definition listing's typespec of C keeps `PW - 1` with `ref_obj
PW` (no full name, no actual). Ours: `constant UINT:3` size 32 with an
int_typespec reference. h2 also holds a second cause (the elaborated `C[0]`
folds to a constant in golden).

## Named open cause: FuncStructVal (not worked in this round, another pass)

Minimal source tools/probe/r11u736repro/cases/F/f1:

    typedef struct packed { logic [1023:0] base; logic [1:0] n; } cfg_t;
    localparam cfg_t C = '{ base: 1024'({64'h8000_0000}), n: 2'd1 };

Golden (both package listings): `constant @3:33-3:55 vpiSize:1024
UINT:2147483648`. Ours: `vpiSize:1024 UINT:0`. Golden holds the LRM's value
(a size cast of a 64-bit concatenation to 1024 bits zero-extends,
IEEE 1800-2017 6.24.1); ours is wrong. A size cast in a struct parameter
pattern: pass 735's ground.

## The laws

### § pkgElabPatCatFold736 (R11U736_PKGELABCATFOLD_OFF), src/ParamEmit.cpp

In the package's ELABORATED listing a concatenation written as a keyed member
value of a struct pattern (at any nesting of struct and array patterns) is one
constant: the concatenation's value at its own width, BIN, no decompile, no
parent. Surelog's package compile reduces every element
(CompileExpression.cpp:3709-3713), and the parameter leaves of the elaborated
listing are the Rhs constants sized at the declared width, so ExprEval's
vpiConcatOp arm completes (templates/ExprEval.cpp:3993-4183); in the
definition listing the 64-bit leaves stop it. Golden folds in every road of
that listing (grid cases/L: the fixed-width struct f*, which the base already
folded; the struct with a parameter-dependent member width s*; the wide struct
w1; the unpacked array a*, w3, a16, s20). The value is slang's evaluation,
equal to golden's in every cell (35 bits for an int or untyped leaf: s3, s4,
a3, a4).

Leaves admitted (catLeaf736): a literal without unknown digits; a parameter
or an enum value of the package; a simple part select of such a parameter by
literals; concatenations and replications of those. Abstentions (residues,
golden folds there): cast, logical-and and equality leaves (a12, a13, a14), x
digits (a15), a positional pattern (s16), a parameter of another package
(s17). A bitwise operator leaf (a11, s11) keeps the concatenation in golden,
as in ours.

### § pkgElabCatImportCopy736 (R11U736_IMPCOPYCATFOLD_OFF), same site

The importing module's DEFINITION listing copies the package's elaborated
value (getComplexValue, CompileExpression.cpp:1075): the same fold, with the
constant parented at the tagged_pattern (s18; s20 with two importing modules,
three instances in a generate-for and two plain ones). It runs before pass
114's literal fold at the same site, so it takes over 114's literal cells
there; the only change in them is the parent (golden parents at the
tagged_pattern, s19; 114 left it unparented). It traces under its own name.

Round three: the view the law reads is the physical one (`defViewOrig9`), not
`topView`. A module with a parameter port list has its definition listing's
import copies emitted in the elaborated shape (the base flips `topView` there),
and golden folds that copy as it folds the copy of a module without
parameters (G/r4, `#(parameter logic [BankW-1:0] Bank = 0)`, against G/r1).
Its switch is now independent of R11U736_PKGELABCATFOLD_OFF (round two
nested it under that switch).

### § pkgElabArrElemOwnTypedef736 (R11U736_ARRELEMTD_OFF), src/UhdmExporter.cpp (finish241, after the C1 drain)

In the package's ELABORATED listing, the element reference of an unpacked
array parameter's typespec (through any number of unpacked dimensions) binds
the struct_typespec that listing holds as its typedef of the same name, when
ours bound the DEFINITION listing's typedef. Golden: T/t1 (the elaborated
listing's own struct), T/t4 (with an importing module: the struct the listing
shares with the module), T/t13 (nested struct). The definition listing keeps
its own struct (both golden and ours). Pairs and abstentions as listed under
C7 above: a struct parameter that is not an array already binds its listing's
typedef (t8); an enum or union element is not touched (t10, t11); an alias
(t12) abstains.

It writes no object. In uhdm2rtlil struct_array_param_pattern it rebinds
PartInfo's element reference in the package's elaborated listing (trace
`PartInfo`), as golden binds it there.

### § pkgElabArrMemberParamClone736 (R11U736_ARRMEMBERCLONE_OFF), src/ExprEmit.cpp

The package's elaborated listing of an unpacked-array parameter whose elements
are struct patterns writes a member that reads a parameter of the same package
as the clone pass 684 writes on the struct road: the parameter's elaborated
Rhs constant (size, encoding, decompile, typespec reference), parented at its
param_assign, at the member's span. Pairs: c01/c02 (a parameter against a
literal) and c01/c04 (another package's parameter, where golden writes the
bare value: abstains). Int and untyped parameters behave alike (c03, c05). An
enum-typed parameter abstains (C/a4: golden writes no typespec reference
there).

What it writes in uhdm2rtlil struct_array_param_pattern (pass 735's target;
checked on pristine against final2 in the default mode, trace
`DecLcStDev 5'd3` x3 and `DecLcStRaw 5'd0` x1): the four `lc_phase:` member
values of PartInfo's elements in the package's elaborated listing (lines 33,
35, 37 and 39, column 116). Each was a constant parented at the element's
operation; it becomes a constant parented at the param_assign of DecLcStDev or
DecLcStRaw (lines 10 and 11), with a ref_typespec whose actual is that
parameter's typespec. The same row gains the four definition-listing copies of
§ pkgDefPatReadTsCopy736: a logic_typespec 10:13 or 11:13 parented at the
member constant's ref_typespec, whose range `DecLcStateWidth-1` keeps an
operation with an unbound ref_obj `DecLcStateWidth`. Distance to golden
398 → 362, idnew clean, first divergence elsewhere (a range at line 14).

### § pkgDefPatReadTsCopy736 (R11U736_DEFREADTSCOPY_OFF), src/ExprEmit.cpp (records) and src/UhdmExporter.cpp (finish241 drain)

In the package's DEFINITION listing, the constant that stands for a parameter
of the same package read inside an assignment pattern references a COPY of
the parameter's typespec, one copy per read, parented at the constant's
ref_typespec. The copy is the declaration's typespec as written: a range bound
that names a parameter keeps its operation and a ref_obj `<pkg>::<name>`
without an actual. The base bound the read to the parameter's own typespec,
whose ref_obj is bound (uhdm-cmp: golden `<null>` against our BW constant).

Grid cases/C (six parameter types by eight read contexts, plus module reads):
- Golden writes the copy for a member (m), a positional element (p), an array
  element (a, v), and two reads (d: two copies).
- It writes none for a concatenation or an operation as a whole right side
  (c, o) or for a bare right side (w).

The law copies a read that is the member or element value itself, and an
operand of the member's top-level concatenation when one operand is a
parameter of unsized (64-bit) value. That operand stops Surelog's fold, so
golden keeps the concatenation; f1 and L/a1 against L/a6, where all operands
are sized and golden folds with no copy.

Abstentions:
- a read under another operator (s11 xor, a12 cast);
- a concatenation holding a replication or a nested concatenation (f8, a9);
- a typedef-typed parameter (C/m3: golden copies the typedef and its alias);
- an enum (C/m4);
- module reads (C/M*, C/N1).

The elaborated listing's copies are content-identical to the original and are
not written (the comparators read the same content; distance only).

State (src/law/LawState.h): `pkgElabArrValue736()`, and `pkgDefPatReadTs736()`
holding the records (reference, package name, the object the read was emitted
under). Round one's two spare accessors are removed.

## Grid and coverage

Grids:
- cases/L: leaf forms in three roads, positional, another package, import
  copies, nesting, instances.
- cases/A: the first exploration.
- cases/C: C1, as above.
- cases/T: C7, array elements by element kind, nesting, alias, importers.
- cases/G: C8, the importing module with and without a parameter port list.
- cases/H: C9, the next head (generate-scope localparam range bounds).
- cases/I: the importing module's typedef and generate localparams, the C2
  evidence.
- cases/R: typed parameters with parameter-dependent ranges.
- cases/M: replication members.
- cases/F: the FuncStructVal open cause.

Cells that are STRICT_EQUAL in both modes on the delivered binary stand under
tests/probe/r11u736repro/cases (31 cells: round two's 28 and T/t1, t4, t13);
the rest stay here as residues.

On the delivered binary against pristine, 153 cells per mode:
- 79 cells are STRICT_EQUAL in each mode (final2: 76).
- Round three moves T/t1, t4, t13 to STRICT_EQUAL and T/t2 from CMP_FAIL to
  STRICT_NOTEQUAL (type, another cause); no cell left STRICT_EQUAL.
- idnew finds no object that neither golden nor the base has in any moved
  cell.
- Switch-off identity (scratch swid.sh): with R11U736_OFF the binary writes
  the pristine bytes on every run (every grid cell, the four targets,
  struct_array_param_pattern and the 44 moved neighbour cases, both modes).
  Each switch alone moves only cells where its own law traces. The one
  exception is the reverse direction of § pkgElabPatCatFold736 on L/s5, s6,
  s7 and s19: the law traces but writes the bytes pass 114's literal fold
  writes at the same site (enum and literal leaves), so switching it off
  moves nothing. Round two nested the import-copy switch under
  R11U736_PKGELABCATFOLD_OFF; round three's check found it and made the two
  independent (the delivered binary writes the same bytes as before on all
  202 checked files, both modes).

Neighbouring passes' probe cases (114, 684, 707, 723, 727, 728, 730, 731, 733;
732 has none on this base): 596 cases in both modes, pristine against the
delivered binary. 44 cases move bytes: round two's 41 (§ pkgDefPatReadTsCopy736's
copies, content-identical to the original typespec) and three through C8
(v11u114 set1/g25, v11u728 K/k03 and V/v43). In those three the importing
module has a parameter port list and the copy's concatenation was already one
constant (pass 114's literal fold), left unparented; the law now parents it at
the tagged_pattern, as golden does (the dump's parent line, which neither
comparator reads, now matches golden). All 44 stay STRICT_EQUAL in both modes;
idnew is clean. § pkgElabArrElemOwnTypedef736 moves no neighbour case.

## Predicted movers

Written before the gate on the delivered binary.
- No verdict is predicted to move in the probe, surelog or uhdm2rtlil stages
  other than the three new probe cases (only-fresh 31 in all): the target
  rows keep C9.
- Database bytes move in rows with a struct array parameter in a package
  (C7: genif, spc, struct_array_param_pattern and open rows of that shape),
  in rows whose importing module has a parameter port list and imports a
  package struct pattern with a concatenation member (C8), and in round two's
  rows.
- Equal rows that move do so in copies or parents only, and stay equal.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the delivered binary
(final3), through the campaign's sweep lock: exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=31 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 (both modes)
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 (both modes)

The verdict prediction holds: no verdict moved; the 31 fresh rows are this
pass's cases. Surelog's Earlgrey_0_1 read CMP_NOTEQUAL in both modes, as in
the baseline (no TIMEOUT); the one TIMEOUT of the stage is Google with the
test's flags, a Surelog timeout the baseline records.

Content scan against the control sweep of e634db5dd: 133 rows read otherwise
than STRICT_EQUAL.

| row | scan | reading |
|---|---|---|
| 31 probe cases tests/probe/r11u736repro/cases/* | ONLY_SWEEP | new cases, STRICT_EQUAL |
| surelog StructPatternCompare, default and testflags | NOT_EQUAL | target; 1315 to 1255 and 1371 to 1307 keys, CMP_NOTEQUAL |
| uhdm2rtlil struct_param_compare_genif, default and testflags | NOT_EQUAL | target; 1204 to 1130 keys in both, CMP_NOTEQUAL |
| uhdm2rtlil struct_array_param_pattern, default and testflags | NOT_EQUAL | pass 735's target; 398 to 362 keys in both, CMP_NOTEQUAL; objects listed under the laws above |
| 53 probe cases of passes 10, 133, 140, 151, 152, 159, 193, 242, 663, 694, 725 | STRICT_NOTEQUAL fullname | equal rows (the gate reads them STRICT_EQUAL against golden); only § pkgElabArrElemOwnTypedef736 traces in each. The elaborated package's array element now binds the elaborated listing's typedef, whose member references are named by the module that shares it (`work@dut.p::t.m`) where the definition struct's read `p::p::t::m`; golden holds both names |
| surelog LocalParamShadowsImport, both modes; uhdm2rtlil local_param_shadows_import, param_unpacked_struct_array, param_struct_field_bitsel, StructArrayParameterInitializedByPatternPassedAsPort, NestedStructArrayParameterInitializedByPatternPassedAsPort, prim_lfsr_perm, both modes | STRICT_NOTEQUAL fullname | equal rows, the same reading; in LocalParamShadowsImport the package listings' bindings now pair as golden's do (each listing its own struct) |
| uhdm2rtlil ibex_alu, ibex_branch_predict, ibex_compressed_decoder, ibex_decoder, ibex_dummy_instr, ibex_ex_block, ibex_icache, ibex_if_stage, ibex_multdiv_fast, ibex_multdiv_slow, ibex_tracer, ibex_wb_stage, ibex_top_tracing, both modes | STRICT_NOTEQUAL fullname | open rows (CMP_NOTEQUAL before and after); only § pkgElabArrElemOwnTypedef736 traces: the same rebinding |
| uhdm2rtlil ibex_top, both modes | STRICT_NOTEQUAL file | open row; the same law. ibex_pkg's PmpCfgRst element in the elaborated listing binds the listing's pmp_cfg_t (ours: ibex_core.sv 433:11 to 343:55) instead of the definition struct (ibex_pkg.sv 433:11 to 439:4); golden binds a struct of span 114:47 to 343:55 there. The end of the span now matches golden; the start was already ours, not written by this pass |
| probe r11u123canon arms t07_nested_struct_dag16 | RAW_STRICT_EQUAL | as in round two: no law of the pass traces and the pristine and delivered binaries write identical bytes in both modes |

Prediction against the scan: the verdicts held. The byte prediction named the
rows with a struct array parameter in a package, but said equal rows would
move "in copies or parents only"; the 95 STRICT_NOTEQUAL rows moved a
reference's bound object (same content, other member reference names), which
the prediction did not name.

Surelog bugs found: none. FuncStructVal's 1024-bit cast value is ours being
wrong (golden holds the LRM's value), on pass 735's ground.
