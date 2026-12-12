# Pass 683 (r11u683repro) — implementer

Base 54e847917. Grids: `cases/GC` (a struct parameter's member read in a
nested generate-if condition), `cases/BI` (the select index of a path's base
in a generate block's definition-view continuous assignment), `cases/PF`
(residue grid: assignment-pattern member values in elaborated generate
scopes). The strictly EQUAL cells are under `tests/probe/r11u683repro/cases/`
(each with a `LAW` file); the residues stay here. Clauses: `CLAUSES`.
LHS / golden = Surelog v1.96; RHS = ours. No independent verifier has run on
this pass yet.

## Table by cause

Key distance = object keys golden and ours do not share (idlist,
`near671b/rank.txt`); verdicts with collection on, both modes read on the
base (pristine), on the verified patches of passes 678 and 679 (neither moves
any of the twelve rows: byte-identical databases) and on this pass.

| test | what differs (golden vs ours) | cause | rule provable on pairs? | taken |
|---|---|---|---|---|
| cond_pattern_packed_struct_array_elem (u, 51) | STRICT fullname(2), both modes: the in-place ref_typespec of `TargetCfg`'s two positional constants (`tck_idx`, `trst_idx`) carries no vpiFullName in golden, `work@dut` in ours. Everything else differs only in parents of unreached / weakly referenced objects (import_typespec, the `'{..}` operands) | the member read `TargetCfg.tck_idx` is the operand of `==` in a generate-if nested in a generate-for: Surelog re-parents the constant to the condition's reduced operation (parentless), and UHDM computes the ref's name from that chain: none | yes (grid GC) | **§ genCondBinaryReadUnnamed683** -> STRICT_EQUAL d/t |
| struct_array_elem_pattern_assign (u, 54) | (1) def view of `g_pick`: `pick[2*n+1].h ? ..` — the base select's index operation hangs at the hier_path in golden (its `n` reads `work@dut.g_pick.pick[2 * n + 1].h.n`), at the bit_select in ours; (2) elaborated `g_leaf[k]`: the pattern member `2'(k)` is a constant (size 2, UINT:k, no decompile, no parent) in golden, the cast operation in ours | (1) the syntax-built path's base-select index; (2) Surelog reduces an assignment pattern's member value in an elaborated generate scope | (1) yes (grid BI); (2) seen on grid PF, the folded forms differ by operand kind (cast of a genvar or literal: UINT no decompile; a bare genvar: 64-bit with decompile; `2'(P)` of an int parameter: INT with a logic_typespec; a select `k[1:0]`: BIN) and the rule's home (writeCont_assign's pattern path, UhdmWriter.cpp:2190-2230) was not decoded | (1) **§ defGenBaseSelIdxAtPath683**; (2) not taken: the row keeps cause (2) only (4 constants of `g_leaf[0..3]`, CMP_NOTEQUAL both modes) |
| param_dyn_elem_select (u, 49) | the elaborated parameter `UT`'s typespec: packed_array_typespec `pdes_pkg::fmt_ut_t` over the enum (golden) vs a logic_typespec (ours); the enum_typespec copies under it | a package typedef of a packed array of an enum, used as a module localparam's type | not reached | no |
| func_struct_array_member_cond_write (u, 54) | the package function's packed_array_var `acc` and return variable: golden's element is a struct_var with the struct's ref, its range a `NumPart-1` operation with a ref_obj; ours logic_var elements, a folded constant range and a 0:0 packed_array_typespec | packed array of a packed struct as a function local and return type | not reached | no |
| block_local_packed_struct_array_dyn_write (u, 56) | a packed_array_var `slots` under a begin block (golden) with struct_var element; `slots[i].key[j][..+:32]` written as var_select in golden, hier_path chain in ours | packed struct array local of a procedural block; a dynamic element write | not reached | no |
| struct_unpacked_array_member_genvar (u, 60) | an array_typespec (unpacked member `x [N]`) under a struct_typespec that golden has and ours lacks | unpacked array member of a struct | not reached | no |
| relayed_typeparam_dependent_default (u, 37) | `rule_t [NoRules-1:0] map_i` with `rule_t` a type parameter: packed_array_typespec with a `NoRules-1` range in golden, logic_typespec in ours; the default struct's typespec parents | packed dimension over a type parameter whose default is a struct | not reached | no |
| foreach_typeparam_packed_array_elems (u, 66) | first difference: the top module_inst under the design (a second top instance golden writes) | type parameter + foreach over packed elements | not reached | no |
| ClassAliasScopeType (s, 33) | the struct_typespec `narrowTsum` / `alias_t` (class-scoped typedef and nettype) parented at the design, located at the class typedef; ours a struct_net where golden has struct_var | pass 672's ground (class-scoped typedef alias renaming) | not reached | no |
| TypeParamMemberAccess (s, 57) | `entry_t [3:0] sbe` member: logic_typespec with an elem typespec in golden, packed_array_typespec in ours; the order of the members' typespecs | packed dimension over a type parameter in a struct member | not reached | no |
| BitsSelectedPrimaryGenvar (s, 62) | first difference: the top module_inst (golden writes the elaborated top differently, testflags 1199 dump lines) | not read further | — | no |
| StructParamFuncBodyFieldCompare (s, 64) | a function's return logic_typespec (golden) where ours writes a void_typespec, its parent the instance's ref | function return typespec in a struct-parameter module | not reached | no |

No cause above is shared by two of the twelve rows except the packed array
over a type parameter or a typedef of a non-logic element
(relayed_typeparam_dependent_default, TypeParamMemberAccess,
param_dyn_elem_select read alike at their first difference; each has a long
tail of its own). The two causes taken are each one row's; the first converts
it.

## The laws

**§ genCondBinaryReadUnnamed683** (ModuleEmit.cpp, the scan and the stamp of
`stampInPlace498`; switch `R11U683_GENCONDBINUNNAMED_OFF`). The boundary of
§ patMemberReadGenCondTs530 (pass 530), which types the instance's positional
operand for `P.m` in place when a generate-if nested in a generate block reads
it, the ref named after the instance. Golden: when the read is the DIRECT
operand of a binary operator (parentheses skipped), Surelog's reduction of
the condition builds a new parentless operation (the operator's span and
type) whose operands are the instance's operand itself and the other side
reduced (a genvar's value in the last iteration, an unsized literal: a 64-bit
UINT constant), and the shared constant's vpiParent becomes that operation
(golden lists it among the weakly referenced objects). UHDM's
`BaseClass::ComputeFullName` (templates/BaseClass.cpp:100) names a
ref_typespec lazily from its parent chain (scripts/classes.py:76); the chain
ends at a nameless operation, so the ref has no name. A unary operator, a
select, a concatenation or a `?:` arm between the read and the binary
operator, and a bare read, leave the parent and the instance's name (b1, c06,
c08, c14, c13 golden). The law writes the operation (unreached, held by the
operand's parent as golden's is) and leaves the ref's name unstored. One
binary read anywhere decides: a later bare read or a parameter initializer's
read (pass 498) re-parents nothing (m1, m2, m3 golden). It abstains (the
base's named ref kept) when the other side is neither a genvar, an unsized
decimal literal nor a member read of the instance's own struct parameter
(c15 `5'd1`, c16 `'d1`, c19 `'1`: golden reduces those to constants of their
own forms).

**§ defGenBaseSelIdxAtPath683** (TypeEmit.cpp, emitSyntaxExpr's SYMBOLIC
base-index arm; ExprEmit.cpp `noteDefGenBaseSelIdx683`; switch
`R11U683_DEFGENBASEIDX_OFF`). § hierPathSelIdxAtPath178 (pass 178) hangs a
non-trailing select's non-constant index at the hier_path in the
expression-built path; a generate block's definition-view continuous
assignment is built from syntax, where the base select kept an operation
index at its bit_select. Golden hangs it at the path there too: an
operation (`s+1`, `2*n+1`, `-s`), a concatenation; the references inside then
read their chain name through the path (`work@dut.gb.pick[s + 1].h.s`), set
design-final by pass 178's drain (`drainHierPathSelIdx178`). A reference
index (x04, already at the path) and a constant index (x05, at its
bit_select) are unchanged; a member select's index (x06) was already
golden's.

## Grid coverage (both modes: default and `-elabuhdm` / `--elabuhdm`)

| grid | cells | golden differs from the base | right with this pass | an object neither golden nor the base has (reached) |
|---|---|---|---|---|
| GC (44 cells) | 44 x 2 | 30 x 2 | 22 x 2 STRICT_EQUAL (of the 26 where golden unnames the ref: 22 equal, d3 the default instance fixed, c15 c16 c19 abstained); c07 c13 m4 other causes, law silent; m3 moved toward golden | 0 |
| BI (30 cells; h6 Surelog rejects) | 30 x 2 | 19 x 2 | 15 x 2 STRICT_EQUAL; x02 x09 y01 h10 moved toward golden at the index, other causes remain | 0 |
| PF (scratch g3, 21 cells, residue grid) | — | — | not acted on (pn=SAME) | 0 |

lcobjects (both modes, all grids): go_n <= go_p and oo_n <= oo_p in every
cell but four, idnew 0 in all but those four: g1 d2 / d5 (`pt.Y == 1 ||
pt.Y == 2`, `i == pt.X || i == pt.Y`): the RIGHT operand's operation is
written without a parent where golden hangs it under the reduced `||`
operation (not written): an unreached object (the 2026-12-11 rule: not
deciding), named as an abstention in CLAUSES; g2 x02 / x09: the moved
`func_call f` / `part_select s` now hangs at the hier_path as golden's does,
whose name is the base's (`pick[fs].h` where golden writes `pick[].h`,
another cause).

Switch-off identity: `R11U683_OFF=1` gives the pristine bytes on all 95 grid
cells; each law's switch restores its own cells only.

## Predicted movers (written before the gate)

- uhdm2rtlil: cond_pattern_packed_struct_array_elem default and testflags
  -> EQUAL (CONVERSION). struct_array_elem_pattern_assign d/t: content moves
  toward golden, verdict stays (CMP_NOTEQUAL).
- Surelog suite: none predicted to convert; GenerateElseBlockNestedIf-like
  rows (pass 530's) could move in content if a nested condition reads a
  member under a binary operator.
- probe: the 57 new cases EQUAL; no other case moves (wrong: see Gate).
- svtests (not run by the implementer): a generate block's continuous
  assignment over `a[i+1].f` could move; predicted no verdict change.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

- probe: `regressions=0 conversions=12 changes=5 only-fresh=57 only-committed=0`
  (the 57 are this pass's cases, all EQUAL).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`
  (cond_pattern_packed_struct_array_elem default and testflags -> EQUAL).

Movers against the prediction: the uhdm2rtlil conversions are the predicted
ones. The probe moved more than predicted: twelve older cases convert
(STRICT fullname(1-2) -> EQUAL: r11u149verify c2_elab_and_pkgref and
n05_carry_chain_hp, r11u308repro EC ec40/ec41/ec42, r11u574repro
hb19_gen_nested_psel, r11v145repro x06_gen_scope, v11u137repro
k06_nested_genif_in_genfor, v11u144repro x3, v11u308repro va07 / vm09 /
vx12) and five move toward golden (r10vrgg17repro v8 fullname 4 -> 2;
r11u144repro hg/d, r11u173verify s01_genvar_expr_base, v11u164repro
s04_op_base, v11u257repro vg04_member_after: endcol 12 -> 10 or 3 -> 2): all
generate-block paths whose base select carries an operation index (the second
law); no case moved away from golden.

Content scan against the control of the base: 123 pairs moved. Probe 17 (the
twelve conversions and five changes above) and 57 only in this sweep (the new
cases); uhdm2rtlil cond_pattern_packed_struct_array_elem (converted) and
struct_array_elem_pattern_assign d/t (cause (1) gone, read against golden:
only the `g_leaf` pattern-value constants differ, CMP_NOTEQUAL as before). The
other 43 pairs (ibex_* rows, prim_lfsr_perm, five UVM rows of the Surelog
suite, ApbSlave's col) are the checkout's path: the control ran in another
checkout, and a `__FILE__` in an assertion or report message changes the
string's size and every span after it; the base binary run in this checkout
reads STRICT_EQUAL to this sweep's database on each of them (ibex_csr,
prim_lfsr_perm, ApbSlave, Scoreboard, SimpleUVM, MiniAmiq, SeqDriver
checked).

## Residues

- GC c15 / c16 / c19 (`pt.Y == 5'd1`, `'d1`, `'1`): abstained, the base's
  named ref kept (fullname differs as on the base).
- GC d3 (`gc_r4_override_two_inst`): the overridden instance's param_assign is
  a constant in golden, an operation in ours (another cause); the default
  instance's part is fixed.
- GC m3 (`gc_r5_param_init_and_bin`), c07 (`-pt.Y`), c13 (`1 ? pt.Y : 0`):
  other causes (a parameter initializer's decimal constant, a unary minus
  fold, a column), unchanged by the law where it does not act.
- BI x02 (`pick[f(s)].h`), x09 (`pick[s[1:0]].h`): the path is named
  `pick[].h` / `pick[[1:0]].h` in golden (call and select text dropped);
  BI y01 (an LHS path): the path's span and leaf name; h10 (an unpacked
  struct): other causes.
- PF (struct_array_elem_pattern_assign's remaining cause): an elaborated
  generate scope reduces an assignment pattern's member value; folded forms
  per operand kind listed in the table above; not decoded.
