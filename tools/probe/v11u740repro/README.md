# Pass 740, verifier round two (v11u740repro)

Base 7e30561d5 (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer: tools/probe/r11u740repro (round two).  Verdict:
**ACCEPT-WITH-FIX** (six fixes; every law kept).

| Law | Verdict |
|---|---|
| § elabPatMemberCastFolds740 | ACCEPT (a05/a23 abstentions read the base's bytes in the elaborated mode; in the default mode both move only through § uarSelSharesCell740, toward golden) |
| § uarSelSharesCell740 | ACCEPT, clause (2) restated by listing (cells S s01-s08; W/w01 gives the base's bytes for this law) |
| § genVarBindsListedVecTd740 | ACCEPT (the seven chain cases convert through it alone) |
| § impElabArrMemberParamTs740 | ACCEPT-WITH-FIX: § impElabArrNestedGenCond740v (golden's empty full name for an element evaluated by a nested generate condition) |
| § genVarVecTdCopy740 | ACCEPT-WITH-FIX: § genVarPkgTdCopyBoundSpan740v, § defGenQualPkgTdListing740v (the x05 BREAK), § genVarSignedTdCopy740v (signed abstention refuted), § genVarBareBlockAbstain740v (a bare named block) |
| § defGenConnNestedSelGroup740 | ACCEPT-WITH-FIX: § defGenConnNestedSelShape740v (new malformed ref_obj names on three bracket shapes) |

struct_array_param_pattern and genscope_packed3d_indexed_partsel read
CMP_EQUAL / strict equal in both modes (default and test flags) on the
verified binary (verify_golden, uhdm2rtlil corpus).
genvar_param_slice_by_struct_array_member, struct_param_compare_genif and
the surelog row StructPatternCompare stay CMP_NOTEQUAL (as on the base).

No independent second verifier ran; the gate below is this verifier's.

## Item 2: the x05 BREAK (master's cell)

Implementer's binary: tot (golden / base / patched) 785/657/781 default,
927/789/913 elaborated; three keys above both golden and the base.

- Cause A, the definition view's local `work@leaf.g.pv` of `p::pv_t`:
  golden binds the package's listing (parented at the package).  The base
  bound LAW S's alias object, which the elaborated locals shared and
  re-spanned; once the copy law gives those their own copies, the alias
  keeps the listing's span 3:11, a key neither golden nor the base has.
  Fix § defGenQualPkgTdListing740v (ModuleEmit emitDefGenStmts,
  R11V740_DEFQUALPKGTD_OFF): the qualified use of a ranged package
  typedef binds the listing; the reference is registered with LAW S's skip
  (noteQualTdRt196) so the bare-alias rebind leaves it.  Pairs X/x02
  (qualified) against x04 (imported), G/g15 (false branch).
- Cause B, the copy's computed bound: golden folds `PW-1` in a PACKAGE
  typedef's copy at the left operand's span (3:18-3:20) under the copy's
  range; the copy law folded it bare (module typedef form).  Fix
  § genVarPkgTdCopyBoundSpan740v (R11V740_PKGCOPYBOUND_OFF).  Pairs X/x01
  against x09 (module localparam bound), x08 (module typedef with
  `p::PW-1`), x10/x11 (2-D), G/g18 (shift), g19 (right bound).
- Verified binary on x05: tot 785/657/777 and 927/789/909; golden-only
  objects 151 -> 18 (default), 165 -> 32 (elaborated); objects beyond
  golden 23 -> 10 and 27 -> 14; new keys 0 in both modes.  What remains is
  the base's (pb scalar typedef bit_var, `x[p::PW-1:0]` fold, unparented
  bit_select indices, int_typespecs under ref_typespecs).
- X/x03, x04 (imported form): one key above both, the module's typedef
  object 'p::pv_t' 3:11 ^module_inst; the base wrote it at 7:5 (damaged),
  ours at golden's span with the base's parent.  STRICT_EQUAL both modes.

## Item 3: the signed abstention, chains, axes

- Signed: refuted.  Golden t22 (`typedef logic signed [3:0] box_t;`, a
  loop of two) writes two copies `logic_typespec (box_t) 2:11` with
  vpiSigned:1 in both modes.  § genVarSignedTdCopy740v
  (R11V740_SIGNEDCOPY_OFF) copies it: G/g12 diff lines 60 -> 2, g13
  (package) 82 -> 6; the two left are the variable's own vpiSigned
  (golden none on a copy-typed local; the base writes it too: residue).
- Typedef-of-typedef (r11u590 O m_al, pe_al, pw_al, q_al; v11u284 VA va06,
  va14, va32): STRICT_EQUAL in both modes; R11U740_GENVARTD_OFF alone gives
  the base's bytes, every other switch leaves them moved.
- Axes (G): if (g01), case (g02), initialised local (g05), true if (g16),
  module scope and gen (g17) convert; unpacked array (g06), typedef in the
  block (g08), enum (g09), struct (g10) are not this law (unchanged);
  always named block (g04), net (g07), interface (g11), bit package
  typedef (g20, bit_var residue) keep base residues; bare named block
  inside the loop (g03) was a BREAK (objects beyond golden 5 -> 12, four new
  keys: a copy where golden leaves the typedef unresolved, logic_net +
  unsupported_typespec): § genVarBareBlockAbstain740v
  (R11V740_BAREGENBLK_OFF) gives the base's bytes there.

## Item 4: § impElabArrMemberParamTs740's empty full name

Golden's rule from the N pairs (both modes alike): the element-0 member
reference reads '' (empty full name) when the element is read whole by an
if- or case-generate condition NESTED in another generate construct, and
only if that condition is evaluated (the element shared with the
condition's operation).  Empty: n04 (for+if), n10 (if in if), n13
(for+case), n15 (one iteration), n16 (no local), n12/n20 element 1
(constant / computed index), n21 (descending range), n11 (genvar index:
both), n22 (partial loop: the iterations' only).  Named: n01 (top-level
if), n02/n09 (member select), n03/n14 (assign), n05 (override), n06 (two
instances), n07 (localparam), n08, n17 (generate region), n18 (top
else-if), n23 (an else-if after a true branch), n19 (qualified: golden adds
an empty-named copy, the element stays named).
The law wrote the instance name everywhere.  Fix: the abstention
§ impElabArrNestedGenCond740v (ParamEmit, R11V740_NESTGENCOND_OFF) gives
the base's bytes for a parameter so read (n04, n10-n13, n15, n16, n20-n23
pn=SAME).  Named cells convert: n01, n03, n05, n06, n08, n17, n18 (both
modes), n14 (elaborated).  struct_param_compare_genif and
StructPatternCompare return to the base's bytes for that parameter; in w02
the law's references at u2, u3, u5, u6 match golden's exactly, u0/u1 (the
nested condition) are the base's.

## Item 5: § uarSelSharesCell740 by listing

Default mode: s02, s03, s05, s06 (variable index, module/package, one/two
instances) convert STRICT_NOTEQUAL -> STRICT_EQUAL; s01, s04 (top) equal
before and after.  Elaborated mode: every cell the base's bytes and equal
(UHDM's elaborator listing clones each cell).  s07, s08 (clause 1, pattern
constant) convert in both modes.  W/w01 (select left side): with every law
but this one off, the base's bytes (it moves through the member reference
law only).

## Item 6: § defGenConnNestedSelGroup740, bracket attacks

x07 (master's): the law fires on all four connections, bytes equal the
base's.  B cells, no crash: b03 (part-select inside the index) converts in
both modes; b02 (`mem[k][Idx[k]]`), b05 (escaped name with a bracket), b10
(two groups) got new ref_obj names (`Idx[k]`, `Idx[k]*8 +: 16`,
`Info[k].offset*8 +: 16`) golden (bit_select) and the base (`Idx[k`) never
write.  Fix § defGenConnNestedSelShape740v (R11V740_NESTSELSHAPE_OFF): the
group stands only as the actual's one indexed part-select group closing
it; b02, b05, b10 back to the base's bytes.  b01, b04, b06-b09 unchanged.

## Item 7: a05, a23

Elaborated mode: the base's bytes.  Default: moved by
§ uarSelSharesCell740 at `A[i]` (not the cast law), toward golden (objects
beyond golden 15 -> 11, no new key).

## Item 8: merge places with 739 and 741 (landed after the base)

- 739: TypeEmit LAW S (bareScalarTypedefVarTs, its per-declaration copy)
  and copyNamedVecTs; this pass's § defGenQualPkgTdListing740v relies on
  LAW S's noteQualTdRt196 skip.  739's tools/probe residues td_genfor and
  td_genif read STRICT_EQUAL in both modes on the verified binary
  (implementer's binary: two new keys each).  739's lawSCopyRespannedKept739v
  keys on the base's generate-local respan, which the copy law removes.
- 741: ParamEmit emitParameters (interface class type parameters, far from
  this pass's hunk) and UhdmExporter exportDesign ($unit typedefs); no
  textual overlap with this pass's hunks (UhdmExporter sharedAliasTs, LawState
  after pkgElabArrValue736).
- 742 (landed): the clone of a package vector typedef folds its range bound
  at ports and nets; the same fold question as § genVarPkgTdCopyBoundSpan740v
  in another place: the master reads both at the merge.

## Switch identity

On 205 cells (implementer's 114, the seven chains, a05/a23, this
verifier's, the master's cells and rows), both modes:
`R11U740_OFF=1 R11V740_OFF=1` gives the base binary's bytes; `R11V740_OFF=1`
gives the implementer's binary's bytes (one cell, x06, rejected by slang,
no database).  Every R11V740 switch moves at least one cell.

## Gate prediction (written before the gate)

- probe: regressions=0; conversions 40 (the implementer's) and the change
  v11u242 Y/y07_vec; only-fresh 95 (60 r11u740repro, 35 v11u740repro).
- uhdm2rtlil: conversions 4 (struct_array_param_pattern,
  genscope_packed3d_indexed_partsel, both modes); regressions 0.
- surelog: regressions 0, conversions 0.
- svtests: regressions 0, conversions 0.
- content scan: the implementer's movers less struct_param_compare_genif
  and StructPatternCompare (back to the base's bytes), plus this pass's new
  cases.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, exit 0:
- probe regressions=0 conversions=40 changes=1 only-fresh=95
  only-committed=0 (as predicted; the change is v11u242 Y/y07_vec, fullname
  to type; the 95 fresh cases read EQUAL);
- surelog regressions=0 conversions=0 changes=0 (Earlgrey_0_1 read
  CMP_NOTEQUAL in both modes, no TIMEOUT; the one testflags TIMEOUT is the
  baseline's);
- uhdm2rtlil regressions=0 conversions=4 changes=0
  (struct_array_param_pattern, genscope_packed3d_indexed_partsel, both
  modes);
- svtests regressions=0 conversions=0 changes=0.

Content scan against the base's control sweep: 142 moved = 95 this pass's
cases (only in the sweep), 41 probe cases (the 40 conversions and
y07_vec), and the three target rows in both modes.
struct_param_compare_genif and StructPatternCompare no longer move (the
nested generate condition abstention gives the base's bytes there), as
predicted.

## Landing check (master, land-change 1a)

The verified patch on the head four landings later (passes 739, 741
and 742, and pass 743 of the same landing gate beneath it; the
three-way apply merged every file without a conflict). The master's
seven held-out cells (`landing/w01` to `w04`, `x05` to `x07`), the
four rows of the uhdm2rtlil suite this pass and its neighbour read,
and the 24 cells of the first pairs, in the default mode and with
`-elabuhdm`, the landing binary of pass 743 against the landing
binary of both passes:

- Every run exits 0; every cell is legal for both tools in both
  modes. No cell holds fewer of golden's objects; no object golden
  lacks.
- genscope_packed3d_indexed_partsel goes to STRICT_EQUAL in both
  modes, struct_array_param_pattern in the default mode (with plain
  `-elabuhdm`, which is not the row's gate mode, one `fullname`
  field is left); genvar_param_slice_by_struct_array_member is
  nearer and open; struct_param_compare_genif keeps its bytes (the
  abstention of item 4).
- x05, the cell that broke on the implementer's binary: golden's
  objects ours lacks 142 to 18 in the default mode and 156 to 32
  with `-elabuhdm`, no key above golden. w01, w03, w04 and x06 are
  nearer; x07 keeps its bytes.
- Keys above golden's and the control's count, all named: in w02
  the typed references under a constant (golden 143, control 144,
  landing 152: the new ones stand where golden has them, the
  surplus is the control's, item 4); in three pair cells one object
  golden holds too, under another parent (a `constant` at 12:36
  golden writes without a parent and ours under the
  indexed_part_select; the package typedef's listing copy golden
  parents at a module_inst without a name and ours at `work@dut`).
  Neither comparator reads parents.
- The pass's own 187 cases (both directories, tests and tools) on
  the landing binary against the verifier's binary: the same bytes
  in 186 per mode; T/t11_gen_var_unit_vec_td differs in bytes and
  reads STRICT_EQUAL on both.

### The landing gate

One `tests/sweep.sh` (all five stages) for pass 743 and this pass, on
the landing binary of both: exit 0, regressions=0 on every stage. The
movers of this pass are the verifier's and no other:
struct_array_param_pattern and genscope_packed3d_indexed_partsel
CMP_NOTEQUAL to CMP_EQUAL (strictly equal) in both modes; 40 probe
cases to EQUAL; v11u242repro Y/y07_vec stays STRICT_NOTEQUAL (fullname
to type); the 95 new probe cases read EQUAL. Downstream:
struct_array_param_pattern EQUIVALENT to IDENTICAL. Content scan
against the control sweep of the head: those rows and
genvar_param_slice_by_struct_array_member in both modes (open before
and after, toward golden); struct_param_compare_genif and
StructPatternCompare keep their bytes.
