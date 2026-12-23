# Pass 691 (r11u691repro): the first instance in source order, a relayed type parameter's copy per instance, a stamp that follows its local

Implementer pass on base 23ba85b55 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4).  Direction everywhere: LHS / golden = Surelog, RHS = ours.
No independent verifier ran on this pass yet; the campaign's verify pass follows.

Distances are the object keys (kind, name, line, parent kind) golden and ours
do not share (idlist, both files whole), on the row's own command line;
"default / testflags".

## Table by cause

| test | keys base -> 691 | what differs (golden vs ours), all objects | cause | taken |
|---|---|---|---|---|
| uhdm2rtlil net_whole_assign_genscope_inst | 11 / 11 -> 11 / 11, **STRICT_EQUAL both modes** | `Seed`'s int_typespec: golden gives the formal's (`24:44`) to i_def and gen_h[1].i_m and keeps the own (`11:13`) on gen_h[0].i_m; ours kept it on i_def.  The keys left (both modes, on the base too) are parent-only: the definition listing's port-actual width constants unparented in golden, the `[W]` range operation of `mask_t` golden holds unreached, and which of two int_typespec copies is parented at a ref_typespec | § elabParamTsRebind's "first instance" was our emission order (direct instances before generate blocks); Surelog's is source order | yes: § elabParamRebindFirstBySource691 |
| Surelog FuncStruct | 12 / 10 -> 12 / 10, **STRICT_EQUAL both modes** | the literal `32'h11111111` assigned to the local `sigma_0` of a package function: golden's stamp is the local's own typedef copy `sha_word_t` (alias `hmac_pkg::sha_word_t`), ours the package typedef.  Keys left: the import_typespec (one unparented object in golden, two parented in ours: every module with an import, equal cells included) and the parent of the module-level `sha_word_t` copies | the § evalFuncLocalLitTs497 replay read the local's typespec before a later step re-typed the local to its copy | yes: § evalStampFollowsLocalTs691 |
| uhdm2rtlil typeparam_default_twin_inst | 18 / 18 -> 12 / 12 | golden: every relaying slave and every relaying dec holds its own copy of mbox's `addr_t` default (five objects 21:39: the definition's, u0, u1 at their type_parameter, the two decs' unparented); ours shared one object | the relay clone per instance (pass 686's lead, its case K k02) | partly: § tpRelayDefaultCopyPerInst691 copies from the second relaying instance on; residues: the first relaying instance (golden copies it too and lets the elaborated source share the definition's object) and the second hop (dec relaying slave's relay) |
| uhdm2rtlil typeparam_relay_member_range | 22 / 22 unchanged | the elaborated port actual `r_i.b.id[IdxWidth-1:0]` of a dotted path: golden folds the localparam leaf to a constant `2` (with a ref_typespec to the parameter's int_typespec) and names the path `r_i.b.id[2 - 1:0]`; the same select in a continuous assignment (cases/HP h03) and the plain `a[IdxWidth-1:0]` port actual (h02) keep the name; plus the relayed struct_typespec `resp_t`'s parent (golden the type_parameter) | the elaborated connection builder folds the localparam leaves of an indexed part-select's halves (hpSelHalfOpParamFold110) but not of a dotted path's `[l:r]` range | no: decoded with its pair (tools/probe/r11u691repro/cases/HP h01 against h02, h03), not written (the fold writes objects and names) |
| Surelog ClassScopedClassTypedef | 10 / 13 unchanged | class typedef of a class-scoped typedef (`typedef CLS::T alias`): golden's class_typespec `table_q_t` is placed at the source typedef's line (11) under the source class, ours at 14 under the alias's class; `uvm_shared #(T)`'s `T value` member typing | pass 672's ground (class-scoped typedefs); several objects | no |
| Surelog ClassScopedTypedefMember | 18 / 38 unchanged | same family: golden clones `table_q_t` with its type_parameter and param_assign per class view, array_typespec `sv_q_t` with its range | pass 672's ground | no |
| uhdm2rtlil genfor_local_unpacked_array_pattern_assign | 12 / 12 unchanged | uhdm-cmp: the whole-array Lhs of `assign fmux_in = '{flags_t'(..), ..}` (an unpacked array of a package struct in a generate-for) is unbound in golden, bound in ours; the definition listing's port-actual width constants (parent only) | pass 674's ground (generate-scope remainders) | no |
| uhdm2rtlil genscope_fifo_dyn_write | 12 / 12 unchanged | `fifo_data_t [FIFO_DEPTH-1:0] fifo_mem_q` (a packed array of a type parameter in a generate-if): golden's range on the variable, ours a separate logic_typespec | a packed array of a named type: pass 687's ground | no |
| uhdm2rtlil packed_typedef_elem_select | 14 / 14 unchanged | `typedef ele_t [1:0] sh_t` in a package: golden packed_array_typespec, ours logic_typespec | the typespec kind of a packed array of a named type: pass 687's ground | no |
| Surelog MultiDimParamFuncCall | 23 / 33 unchanged | `localparam bit [N-1:0][15:0] SUB = gsl(N)`: golden folds `SUB[k]` to one bit (the known Surelog bug: an element select of a parameter of several packed dimensions folds to ONE bit, IEEE 1800-2017 7.4.5/11.5.1 select an element), so `SUB[1] == 3` is false and golden elaborates the else arm; ours the then arm | the evaluator, Surelog bug | no |
| uhdm2rtlil instance_array_port_slice | 25 / 25 unchanged | an instance array in a generate-if WITHOUT begin/end: golden writes an implicit `logic_net NUMWAYS` in the module and leaves the six `NUMWAYS` reads of the port actuals as ref_obj; ours folds them to constants | pass 662's ground; Surelog resolves the parameter as an undeclared net there | no |

Shared causes: the import_typespec (one unparented object in golden, ours one
parented per listing) stands in FuncStruct, ClassScopedClassTypedef and
genfor_local_unpacked_array_pattern_assign, and in every equal cell with an
import (cases g1 of the scratch grid): neither comparator reads it.  The
definition listing's unparented width constant of an indexed part-select port
actual stands in net_whole_assign_genscope_inst and
genfor_local_unpacked_array_pattern_assign, and in equal cells too.

## § elabParamRebindFirstBySource691 (src/ModuleEmit.cpp, emitInstance; switch R11U691_FIRSTSRC_OFF)

elabParamTsRebind gives every instance of a definition but the first the
definition parameter's rebound typespec (the formal's of a continuous
assignment's call).  "First" was the first instance our emitter visited, and
the emitter visits a scope's direct instances before its generate blocks.
Surelog elaborates the items of a scope in the order they are written,
generate blocks in place, depth first.  The law walks each top's tree once in
source order (instances, instance-array elements, instantiated generate
blocks) and takes the first instance per definition declaration.

Grid FS (tests/probe/r11u691repro/FS): f01 generate-for before a direct
instance, f02 the direct instance first, f03 generate-if before, f12 after,
f04 three iterations, f05 one iteration, f06 two direct instances after the
generate block, f07/f08 an instance inside a child module before/after a
direct one, f09 a generate block inside the child, f10 direct instances only,
f11 the target's shape.  Golden differs from the base in f01, f03, f04, f05,
f06, f11 (and the target): the law gets all six; every other cell is byte
identical to the base.  Both modes measured; the --elabuhdm cells read
CMP_FAIL on base and patched alike (another cause), with the same object
counts.

## § tpRelayDefaultCopyPerInst691 (src/ParamEmit.cpp, the relay branch of emitParameters; uhdm_main.cpp relayCopyParent691; switch R11U691_RELAYCOPY_OFF)

A relay `leaf #(.T(T))` of a type parameter whose default is in force:
Surelog compiles the override in the parent once per instance
(ElaborationStep::elabTypeParameter_, ElaborationStep.cpp:1732-1764) and
parents the result at that instance's type_parameter.  Ours shared the
source's object between all relaying instances, so
tpRelayCopyRefChainName577 found the names disagree and left the bound
references bare.  From the second relaying instance of the same source
object on, the law clones the source (tpAggCloneDeepCopy637's copy), hands
the clone to tpRelayCopyRefChainName577 for its names and parents it back at
the type_parameter at the end of the design (the signals of the type move a
shared object's parent as they are emitted).

Grid RC (tests/probe/r11u691repro/RC): c01 one instance (equal on the base,
unchanged), c02 two, c03 three, c04 three in a generate-for, c05 one in a
generate-if and one direct, c06 a whole-writing continuous assignment in the
leaf, c07 a literal default range, c08 an overridden source (abstains,
unchanged), c09 the source in a child with its default, c10 two children each
relaying once (unchanged).  Golden differs from the base in c02-c07, c09
(c06 and c07 by parent only): the law gets all of them (golden's object count
exactly, go_n 7 -> 1 in c02, 13 -> 1 in c03; the one key left is the first
instance's parent, as on the base).  Residues: c11 a `bit` vector default
(abstains), c12 a second relay hop (nearer, not equal).

## § evalStampFollowsLocalTs691 (src/TaskFuncEmit.cpp, the assignment arm of evalFuncLocalLitTs497's replay; uhdm_main.cpp stampFollow691; switch R11U691_STAMPFOLLOW_OFF)

ExprEval's stamp on a literal stored in a local is local_vars[name], the
typespec the evaluated variable carries.  A local of a package typedef in a
package function is re-typed to the listing's own copy (`w_t`, alias
`pk::w_t`) after the replay ran, and the stamp kept the package's typedef.
The law records each stamp with its variable and, once the design is done,
re-points it at the variable's final typespec when that is a typedef copy
whose alias is the stamped object.

Grid LS (tests/probe/r11u691repro/LS): l01 package function, automatic local;
l02 a `logic [31:0]` local (pair: no copy, unchanged); l03 a plain local; l04
a qualified call; l05 three instances of a calling module; l06 calls in a
generate-for of three; l07 a static function; l08 the call in an always_comb
(no evaluation, unchanged); l09 a module function over a package typedef
(unchanged); l10 the function's name assigned (unchanged); l11 uncalled
(unchanged); l12 an unsized literal; l13 a `$unit` typedef in a module
function (unchanged).  Golden differs from the base in l01, l03-l07, l12
(default mode): the law gets all of them.  --elabuhdm: l12 stays
STRICT_NOTEQUAL (another difference), the rest as default.  Residues: l14 a
declaration initializer (abstains: another arm stamps it), l15 a local in a
begin block (CMP_FAIL on the base, unchanged).

## Object check

lcobjects.sh over every grid (FS, RC, LS and the scratch grids of the
import, generate and hier-path probes), both modes: no FLAG, no key above
golden's and the base's count, go_n never above go_p.  With the three switches
set, all 40 cases of the pass are byte-identical to the base binary.

## Predicted movers (gate stages probe, surelog, uhdm2rtlil)

- surelog FuncStruct default and testflags: STRICT_NOTEQUAL -> EQUAL.
- uhdm2rtlil net_whole_assign_genscope_inst default and testflags:
  STRICT_NOTEQUAL -> EQUAL.
- probe: the new cases of tests/probe/r11u691repro (all STRICT_EQUAL);
  no regression.
- svtests (not run by this implementer): no mover predicted.

## Gate (final binary; stages probe, surelog, uhdm2rtlil; sv-tests and downstream not run by this implementer)

    probe:      regressions=0 conversions=1 changes=0 only-fresh=35 only-committed=0
    surelog:    regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=2 only-fresh=0 only-committed=0
    exit status 0

Movers against the prediction:

- surelog FuncStruct default, testflags: STRICT_NOTEQUAL -> CMP_EQUAL (predicted).
- uhdm2rtlil net_whole_assign_genscope_inst default, testflags:
  STRICT_NOTEQUAL -> CMP_EQUAL (predicted).
- uhdm2rtlil typeparam_default_twin_inst default, testflags: CHANGE
  fullname(10) -> fullname(6) (nearer; predicted as moved, not converted).
- probe v11u577repro/cases/TR/r15_two_leaves_one_writes: STRICT_NOTEQUAL
  fullname(5) -> EQUAL (not predicted: two leaves relaying one default-typed
  parameter, § tpRelayDefaultCopyPerInst691's own shape).
- probe: the 35 new cases of tests/probe/r11u691repro, all EQUAL.

## Content scan (gate against the control sweep of 23ba85b55)

56651 pairs differ in bytes; 89 in content.  35 are the new cases (only in
this sweep); FuncStruct, net_whole_assign_genscope_inst,
typeparam_default_twin_inst and v11u577repro TR/r15 are the gate's movers.
The other 50 were rerun with the base binary on the row's own command line
in this worktree and compared with the gate's database
(uhdm-strictcmp --canon-fullname 2): 45 STRICT_EQUAL (the checkout path in
`__FILE__` strings: the UVM rows, the ibex and prim rows, ApbSlave's column);
3 past the canonical walk's limit (Tnoc both modes, probe
r11u123canon/arms/t07_nested_struct_dag16) read STRICT_EQUAL by the raw walk;
2 moved: uhdm2rtlil const_func_case_chain default and testflags (open,
CMP_NOTEQUAL on decompile), where § evalStampFollowsLocalTs691 re-points the
stamp of `res = '0;` in a package function from `pk::ifmt_logic_t` to the
local's copy `ifmt_logic_t`, which is golden's object there (golden dump
diff 777 -> 775 lines, order-free 279 -> 277): toward golden.
