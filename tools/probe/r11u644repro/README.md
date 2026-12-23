# r11u644: the return-name local of a function typed by a bare imported package typedef

Implementer pass on base cbd651f8a (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). One law. No independent verifier has run yet (the
campaign's verify pass follows).

Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## 1. The targets by cause

Census head 3 (`logic_typespec` / `logic_typespec`, `|vpiName`, golden-only):
four uhdm2rtlil tests, both modes. Each read golden against ours (uhdm-dump
with ids and paths stripped, uhdm-cmp's first difference, the strict
comparator's bound-object paths). The default and testflags modes of these
four rows run the same flags (`-parse` / `--single-unit`) and read alike.

| test | first difference (golden / ours) | what refers to it, how the type is written | view | cause | taken |
|---|---|---|---|---|---|
| func_nested_case_no_default | `logic_typespec (cause_t)` with a Typedef_alias to a `p::cause_t` twin / `logic_typespec (p::cause_t)`, no alias | the per-reference local `logic_var cause_f` that a `ref_obj cause_f` (the return name, LHS of `cause_f = C_UC` in a nested case) binds; the function's return type is the bare name `cause_t` of package `p`, visible through the module header's `import p::*` | the module's function listing (DEF) and the instance's | the drain of the return-name local (`drainFuncRet`, ModuleEmit) named every package logic typedef clone of a function OUTSIDE the package `p::T` with no alias; golden does that only for the qualified spelling | **yes**: § retNameBareImportTdAliasPair644; the row converts in both modes (STRICT_EQUAL 1913 objects) and the reachable dump has no other difference |
| stamped_gen_param | `logic_typespec (row_t)`, the bare clone that is the ELEMENT typespec of `q2::impl_t::UnitTypes` (`row_t [0:1]`) / `logic_typespec (q2::row_t)`, the package listing | the `ref_typespec` of `localparam q2::row_t UT = q2::IMPL.UnitTypes[grp];` in the generate loop `gen_grps[0]` (written qualified; golden binds the type of the VALUE expression, the member's element clone) | elaborated gen_scope | a typed localparam whose value is a member element select binds the value's typespec; and a long tail: the hier_path `q2::IMPL.UnitTypes[grp]` (golden ref_obj + bit_select spans, fullnames), a range parented by a packed_array_typespec | no: three causes, the reachable dump differs in 52 lines; not a return-name local |
| struct_param_indexed_member_read | `logic_typespec (p::grp_fmt_alias_t)`, the package's own listing (located at the member's use, 28:5) / a bare clone `grp_fmt_alias_t` with an alias, parented at the member | `typespec_member PipeRegs` of `p::impl2_t`, written `grp_fmt_alias_t PipeRegs;` where `typedef fmt_unsigned_t [0:NUM_G-1] grp_fmt_alias_t;` is a typedef of a typedef that ADDS a packed dimension | package listing | a struct member typed by a typedef of a typedef with an added packed dimension binds the shared listing (minimal pair below: sm01 plain alias equal, sm02 alias plus a dimension not equal); then a 1128-line tail (pattern constants' parents, the indexed member reads) | no: recorded as residue pair `cases/SM` for the next pass |
| struct_port_array_elem_member_partsel | `logic_typespec (reps_t)` / `logic_typespec (p::reps_t)` | inside the deep clone `p::nd_req_t.d_req.p::d_req_t.reps` of the struct that overrides `mid`'s TYPE parameter `nd_req_t` | elaborated instance `u_m` | a type parameter overridden by a struct: the deep-copied typespec clones (pass 637's subject); then a hier_path tail (`nd_req_i.d_req[d-2].reps[31:0]` decompile and element shape) | no: pass 637's |

## 2. The law

### § retNameBareImportTdAliasPair644 (R11U644_RETBAREIMPORT_OFF), src/ModuleEmit.cpp

Site: `drainFuncRet`, the arm that mints the per-reference return-name local
of a function whose return type is a PACKAGE logic typedef
(`sharedPkg && logic_typespec`), in the branch for a function that is not in
the typedef's package (neither the `$unit` arm nor the same-package arm).

Golden's rule, as a property of the source: when a function declared outside
package `p` (in a module, an interface, a generate block, or another
package) writes its return type as the BARE name of `p`'s logic typedef `T`
(visible through `import p::*`, `import p::T`, a header import or a `$unit`
import), every body reference to the return name binds a local whose
typespec is a clone named `T`, Instance'd at `p`, with a Typedef_alias
`ref_typespec` (fullname `<local>.T`; `<local>::T` when the function is in a
package) binding a second clone named `p::T`, Instance'd at `p` (at the
function's own package when the function is in a package). Written
`p::T`, the local keeps the one clone named `p::T` with no alias, as the
base wrote for both spellings. Surelog: `CompileType.cpp:912-957`
(`compileTypespec` resolves a bare name through the TypeDef and clones the
SimpleType's typespec with a Typedef_alias to it); the qualified name
resolves to the package's listing. The existing `$unit` arm of the same
drain builds the same pair; the law reuses its shape.

Under `--elabuhdm` golden holds no per-reference local for a function of a
module, an interface or a package (UHDM's ElaboratorListener binds the
reference to the function's vpiReturn); the base mints it anyway as an
unreachable leftover (every cell of the grid, both spellings, and the
`$unit` and module-typedef controls). The law writes its pair only where the
local stays reachable in that mode: a function in a generate block (rv08,
rv23, where golden keeps the local).

Clauses (tools/probe/r11u644repro/CLAUSES):

| clause | kind | evidence |
|---|---|---|
| the return type is written as a bare identifier (`writtenBare20`) | B | rv01 (bare, golden pair) / rv02 (`p::t_t`, golden one qualified clone, base already equal) |
| the typedef's type is a logic typespec (the arm's own test) | B | rv01 (`logic [3:0]`) / rv06 (`bit [3:0]`: golden binds the shared listing, base equal) |
| the typedef's target is not itself a typedef name (`tgtSyn0` not a NamedType) | A | rv07 (`typedef t_t t2_t`: golden names the clone `p::t2_t` with an alias to `t_t`, a different pair; untouched) |
| `--elabuhdm`: only a function whose parent scope is a generate block | B | rv08 under `-elabuhdm` (golden keeps the local, law writes) / rv01 under `-elabuhdm` (golden has no local, law abstains) |
| function in a package: `::` separator and the twin at the function's package | B | rv10 (`package q; import p::*; function t_t f`: golden `q::f::f::t_t`, twin Instance q) / rv01 (module: `.`, twin Instance p) |

rv10 and rv20 stay not equal for an earlier, unrelated difference (the
order of the two packages in the design's listing, base and law alike):
their return-name locals were read against golden on the dump (fullnames,
names, Instance names) and agree; rv09 likewise (an interface port net's
typespec, base and law alike).

## 3. The grid

Cases `tests/probe/r11u644repro/cases/RV/*` (equal on the final binary)
and residues `tools/probe/r11u644repro/cases/RV/*`. Each cell is one module
`top` with one function `f` (`f = {4{a}}`, a non-constant body: a constant
body is folded at the call by golden and hides the local), varied on one
axis: how the return type is written (rv01 header import, rv03 `$unit`
import, rv04 named import, rv02 qualified, rv13 module typedef, rv18 `$unit`
typedef), the typedef's type (rv06 bit, rv12 int, rv14 scalar logic, rv16
signed, rv17 two packed dimensions, rv07 typedef of typedef), where the
reference stands (rv05 in a case item, rv15 after a local of the same type),
where the function stands (rv08 generate block, rv23 generate loop, rv09
interface, rv10 / rv20 / rv19 another package, rv22 class method), rv11 a
child instantiated twice, rv21 a bare and a qualified function side by side.

| cell | default: base -> law | -elabuhdm: base -> law |
|---|---|---|
| rv01 import_hdr | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv02 qualified | equal, bytes same | equal, bytes same |
| rv03 unit_import | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv04 named_import | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv05 case_item | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv06 bit_td | equal, bytes same | equal, bytes same |
| rv07 td_of_td (residue) | CMP_FAIL, bytes same | equal, bytes same |
| rv08 genblk | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL |
| rv09 iface (residue) | CMP_FAIL -> CMP_FAIL (local right, earlier port-net difference) | equal, bytes same |
| rv10 pkg_fn (residue) | CMP_FAIL -> CMP_FAIL (local right, package order) | CMP_FAIL, bytes same |
| rv11 child_twice | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv12 int_td | equal, bytes same | equal, bytes same |
| rv13 local_td | equal, bytes same | equal, bytes same |
| rv14 scalar_td | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv15 task_local | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv16 signed_td | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv17 2d_td | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv18 unit_td | equal, bytes same | equal, bytes same |
| rv19 pkg_fn_qualified | equal, bytes same | equal, bytes same |
| rv20 pkg_fn_named_import (residue) | CMP_FAIL -> CMP_FAIL (local right, package order) | CMP_FAIL, bytes same |
| rv21 two_fns_shared | CMP_FAIL -> STRICT_EQUAL | equal, bytes same |
| rv22 class_method | equal, bytes same | equal, bytes same |
| rv23 genloop | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL |

Coverage: golden shows the pair (differs from the base at the local) in 15
default cells and 2 `-elabuhdm` cells; the law reproduces it in all 17
(12 + 2 convert to STRICT_EQUAL, rv09 / rv10 / rv20 agree at the local
behind an unrelated earlier difference); rv07 is the one cell of the
construct golden writes otherwise, an abstention. Cells with an object neither golden nor the base has
(`tools/probe/v11u608repro/bin/idnew.py`, both modes, all 23 cells): 0.
The parent-aware comparator (`--parent 3`) reads, in the converted cells,
only records the base also holds: the module's listing parents, the import
typespec, and the range of the function's own vpiReturn clone (the law does
not touch the vpiReturn; base and law dumps differ only at the local).

## 4. Residues

- rv07 (typedef of a typedef): golden's local typespec is `p::t2_t` with a
  Typedef_alias to a `t_t` clone; ours `p::t2_t` with no alias, located at
  the outer typedef. Not modelled.
- rv09, rv10, rv20: earlier unrelated first differences (interface port
  net typespec; package listing order).
- cases/SM (struct_param_indexed_member_read's first difference, not
  taken): sm01 `typedef v_t u_t` member equal; sm02 `typedef v_t [1:0] u_t`
  member: golden binds the package listing `p::u_t` (located at the member's
  type, 4:27), ours a bare clone with an alias.

## 5. Movers

Predicted (written before the gate):

- uhdm2rtlil: func_nested_case_no_default default and testflags CONVERT.
  Database bytes move, verdict stays, in open rows whose functions return a
  bare imported package logic typedef: the rp32 rows (r5p_csr's `cause_f`
  and its siblings), possibly the cva6 / hpdcache rows and the pavona /
  opentitan rows.
- surelog: no conversion; possibly bytes in ArianeElab / ArianeElab2.
- probe: the 19 new cases of this pass EQUAL; no existing case moves.
- sv-tests (not run by the implementer): no conversion expected; a
  function returning a bare imported package logic typedef with a return
  name reference is rare there.

Observed: exactly the target. func_nested_case_no_default CONVERTS in both
modes; no other row of any stage run changed verdict, and the content scan
found no open row whose database the law moved (below). The predicted
open-row byte movers (rp32, cva6, pavona, opentitan, ArianeElab) did not
move: their functions either return a type of their own package or a
qualified one, or no body reference reaches the drain arm. The sv-tests
stage was not run (predicted: no mover).

## 6. Gate

Stages `probe surelog uhdm2rtlil` on the frozen final binary (one run,
exit 0):

- probe: regressions=0 conversions=0 changes=0 only-fresh=19 (the 19 cases
  of this pass, all EQUAL / strict equal).
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2 changes=0
  (CONVERSION func_nested_case_no_default default and testflags,
  CMP_NOTEQUAL -> CMP_EQUAL).

Content scan of the gate against the control sweep of cbd651f8a: 50678
pairs differ in bytes; 50609 STRICT_EQUAL, 2 RAW_STRICT_EQUAL, 19
ONLY_SWEEP (this pass's new probe cases), and 48 that read otherwise: the
two conversions and 46 open rows (the ibex and prim rows of uhdm2rtlil in
both modes, the UVM rows MiniAmiq / Scoreboard / SeqDriver / SimpleUVM,
ApbSlave, and Tnoc's RAW_NO_VERDICT). Each of the 46 was rerun with the
PRISTINE binary on the row's own command line in this worktree: 45 read
STRICT_EQUAL (`--canon-fullname 2`) against the gate's database and Tnoc's
is byte-identical, so every one is the checkout path held in a `__FILE__`
string or a column, not the law. The law moved no open row.

Switch-off identity: `R11U644_RETBAREIMPORT_OFF=1` and `R11U644_OFF=1`
give the pristine binary's bytes (rv01, rv08, rv10,
func_nested_case_no_default).
