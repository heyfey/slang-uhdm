# Pass 655 (r11u655repro): a constant whose text or value differs from golden's

Base 07cff54e4 (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer pass; an independent verifier follows (v11u655repro).

## 1. Table by cause

The census head (golden `constant`, ours `constant`, first field
`vpiDecompile`) covers 5 tests / 10 rows. Each was read golden against ours
in both modes (dump both, strip ids, diff; the strict comparator for the
object every reference binds).

| test (rows) | what differs, where, view | cause | taken |
|---|---|---|---|
| iface_member_packed_elem_select (u, /d /t) | (1) the packed range bound `pt.ICCM_BANK_INDEX_LO` of a port (line 60), of an interface variable (line 21), of a body variable: golden a copy of the pattern's member constant `9'h004` HEX size 9 with a reference to the member's logic_typespec; ours `4` UINT at 64 bits, no reference (elaborated view); (2) the import copy of the package parameter `DEF` in the interface instance `work@dut.iccm.iccm_mem_export`: golden's ref_typespec of the pattern operation is named after the instance, ours unnamed | (1) § patMemberBoundCopy655; (2) a package parameter's import copy in an interface instance reached through an interface port: the import-copy ground of pass 649 (landed) and of the typespec of a parameter copy (pass 651, in flight) | (1) yes: the row goes from CMP_NOTEQUAL to STRICT_NOTEQUAL with ONE field left, (2); (2) no |
| iface_actual_child_port_name_outer_genscope (u, /d /t) | (a) a generate-scope localparam folded from a function call whose return is a comparison: golden `1'b0` BIN size 1 const 3 (and the parameter BIN:0), ours UINT; the module-scope typed path already writes golden's form; (b) in the generate scope's definition view the func_call's span ends at its name and its parent is the param_assign; (c) a nested interface port `types` whose ref_obj binds `g_in[0].types` in golden, `u_mid.types` in ours | (a) the call-fold encoding of a comparison-returning call in a generate scope (grid FG: cmp, cmpint, lt wrong in genT/genU; add, sub, tern, sel right; lnot genU a size quirk, cat genU an odd golden; also cmp_modU, an untyped module parameter with a `bit` return); (b) a span/parent cause; (c) interface-port binding, not a constant cause | no: three causes, the row does not convert from any one; (a) left with grid FG as its start (pass 651's call-fold typespec is next to it) |
| MacroPasteName (s, /d /t) | the strings of `$display` and an attribute value | preprocessor: (i) an undefined macro used as a macro ARGUMENT inside a stringification: Surelog writes `SURELOG_MACRO_NOT_DEFINED:NAME!!!` (MP s3, s4); an undefined macro in the macro body's own stringification stays `` `NAME `` (s13), a plain string too (s9); (ii) a pasted name followed by a ``` `` ``` paste: slang leaves `` `PREFIX_ `` unexpanded, Surelog expands it (s10, s12); (iii) an attribute value from a stringified macro: golden `\"test\"`, ours the body's raw text (s7, s8); end columns follow the string length | no: Surelog's preprocessor text for undefined and pasted macros, not decidable from slang's expanded tokens without re-preprocessing; left with grid MP |
| BlackParrotComplex (s, /d /t) | Surelog folds `parameter int A3[0:2] = {1,2,3}; A = A3[2]` as a bit-select of the concatenation (`1'b0`); the generate `if (A != 3)` then instantiates the undefined module BAD in golden only, which slang never elaborates; plus a parent difference at operation 51:211 | a Surelog mis-fold whose consequence is an instance slang cannot build | no: not convertible |
| Rggen (s, /d /t) | first: a `list_index += 1` constant reads 0 in ours, 1 in golden in the definition view of `rggen_or_reducer` (not reproduced in minimal cells, N = 1, 2, 5, 9); then about 598 hunks of interface-instance parameter constant parents (golden param_assign, ours interface_inst); a `get_sub_n_list` call kept vs folded | a long tail of several causes | no |
| CastStructMemberSize (s, /d /t; not a census target) | the bound `pt.LO` of a port and its net: golden the copy of the pattern's member constant `4` UINT size 32 with a reference to the member's int_typespec, ours size 64 with none | § patMemberBoundCopy655 | yes (predicted to convert, both modes) |

Passes in flight named and left: 651 (the typespec of a parameter copy
folded from a call; next to cause (a) of the genscope row), 649 (landed;
the import copy of cause (2)).

## 2. Law (switch `R11U655_PATMEMBOUND_OFF`)

§ patMemberBoundCopy655 (src/TypeEmit.cpp makeTypespec, the bare-bound arm
of `emitBound`; state memberBoundCopy655 in src/law/LawState.h).

Golden's rule, a property of the source: a packed range bound written as a
bare member select `P.m` of a packed-struct parameter whose value is an
assignment pattern is a COPY of the pattern's member constant
(CompileHelper::reduceExpr's hier_path arm through UHDM
templates/ExprEval.cpp ExprEval::hierarchicalSelector): the member value's
span in the pattern, its written text and kind (`5'h04` HEX, `5'd4` DEC, an
unsized `4` UINT at the member's width, an expression's fold), and a
reference to the member's typespec. One copy serves every typespec of the
declaration (an ANSI port's and its net's, each declarator of
`logic [7:pt.B] x, y`) and belongs to the declaration's own typespec; its
reference is named after the LAST declarator of a variable declaration and
unnamed for a port and a typedef (a typedef's copy hangs under the pattern
operation).

Where ours reads the value: the parameter's elaborated param_assign
(elabParamRhsObj6); before the instance's own parameters are listed (an
elaborated port's typespec is built first) the parameter its default names,
up to the package's own listing (pkgOwnElabRhs302), whose operands are
tagged patterns (matched by member name). The struct typespec: the
pattern's, else the parameter's, else the typedef's listing (typedefTs).

Clauses and their pairs: CLAUSES.

## 3. Grid

tests/probe/r11u655repro/cases/MS (25 cases, STRICT_EQUAL in both modes)
and tools/probe/r11u655repro/cases/MS (12 cells: abstentions and
residues), plus the two target files themselves. Measured on the final
binary in both modes (default and --elabuhdm), golden against the base
(P) and ours (N), every cell through idnew.py (an object neither golden
nor the base has):

| | default | --elabuhdm |
|---|---|---|
| cells | 42 | 42 |
| golden differs from the base | 39 | 39 |
| converted (base not equal, ours STRICT_EQUAL) | 26 | 26 |
| equal on the base, untouched (pn=SAME) | 3 | 3 |
| touched, not equal (m05 depth, m20 fullname, m18 m24 m33, the iface_member row's cause 2) | 6 | 6 |
| untouched, not equal (abstentions) | 7 | 7 |
| objects neither golden nor the base has (idnew) | 0 | 0 |

Switch-off identity: final binary with R11U655_PATMEMBOUND_OFF=1 against
the pristine binary, 42 cells x 2 modes: 84 of 84 byte-identical.

Other grids, kept as residues: FG (the call-fold forms of cause (a), 40
cells), MP (the macro strings of MacroPasteName, 14 cells).

## 4. Predicted movers (written before the gate)

- Surelog suite: CastStructMemberSize default and testflags convert
  (CMP_NOTEQUAL to EQUAL).
- uhdm2rtlil: iface_member_packed_elem_select default and testflags stay
  not equal (cause (2) left), moving from CMP_NOTEQUAL to STRICT_NOTEQUAL.
- probe: the 25 new cases read STRICT_EQUAL; no baseline row moves.
- No other row moves: the open rows of both suites hold no other bound
  written as a bare member select of a struct parameter (scan of the open
  rows' sources).

## 5. Gate, content scan, residues

Gate: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen
final binary, exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=25 (the 25
  cases of this pass, all EQUAL).
- surelog: regressions=0 conversions=2: CastStructMemberSize default and
  testflags, CMP_NOTEQUAL to CMP_EQUAL (predicted).
- uhdm2rtlil: regressions=0 conversions=0 changes=2:
  iface_member_packed_elem_select default and testflags, CMP_NOTEQUAL to
  STRICT_NOTEQUAL fullname(1) (predicted; the one field left is cause (2)).
  Its database bytes moved with the verdict not equal: the one row whose
  downstream verdict can move.

Every mover is as predicted; no other row moved.

Content scan against the control sweep of the base: 74 pairs moved in
content: 25 ONLY_SWEEP (the new cases), the 4 gate movers above, and 45
open or equal rows (the ibex and prim rows of uhdm2rtlil in both modes,
SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave). Each of the 45 was
rerun with the PRISTINE binary on its own command line in this worktree:
45 of 45 read STRICT_EQUAL (`--canon-fullname 2`) to this gate's database,
so the difference is the checkout path in `__FILE__` strings and
ApbSlave's column, not content this pass moved.

Residues of the law (no object the base lacks, closer to golden than the
base): m05 (a package parameter read directly, golden one more
ref_typespec), m18 (a variable in a generate block, the reference's name),
m20 (a typedef's range, the reference's derived name), m24 (an override by
a literal pattern: ours lists a folded constant, the law abstains in that
instance), m33 (a non-ANSI port, the reference's name). Other causes left:
section 1.

No independent verifier has run on this pass yet (the verifier pass
v11u655repro follows).
