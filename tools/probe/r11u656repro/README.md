# Pass 656 (r11u656repro): a typespec reference golden writes under an operation

Implementer: r11u656 (one agent; the verifier is v11u656). Base feccfdfdd
(slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). Direction in
every diff: golden = Surelog = LHS, ours = RHS.

Targets (census head 12 of the base: golden a `ref_typespec` under an
`operation`, ours none): GenForIfaceLocalparamNestedGen d/t, Tnoc d/t,
ParamNoSubst t.

## 1. Table by cause

| test / mode | what differs (first) | where, view | cause | taken |
|---|---|---|---|---|
| ParamNoSubst / t | `ref_typespec (work@aes_core)` -> `aes_pkg::ctrl_reg_t` under the import copy's op75 (`CTRL_RESET`) | `aes_core` param_assign, elaborated listing | under `--disable-feature=parametersubstitution` an import copy that the importing scope READS (here the override actual `#(.RESVAL(CTRL_RESET))`) is reduced through `CompileHelper::getValue`, whose complex-value arm types the copy's operation (`attachDeclParamTypespec`); ours kept the v1.87 rule "no typespec under the flag" for every copy. The only reachable difference of the row. | yes: `§ noSubstImportReadTs656`; the row converts |
| GenForIfaceLocalparamNestedGen / d, t | `ref_typespec (work@top.c.sub)` -> `p::cfg_t` under the op75 of `CFG` in the interface PORT view `work@top.c.sub` | interface_inst under module_inst `c`, both modes | the interface body reads `CFG` (`localparam BYT = CFG.BUS.DAT/8`): getValue types the port view's complex value (minimal cell cases/g4/f08_port_nested_lp; f07 without the read is equal). Behind it, in the same row, three more causes of the same mechanism: the inner member constant re-parented at the reading operation (`CFG.BUS.DAT/8`, 15:33) and typed `int unsigned`; the BYT param_assign's constant without parent and its `parameter` shared with the definition listing; definition-view parents of the nested pattern (`tagged_pattern` against `operation`) | no: four causes of one mechanism (getValue mutating shared objects of the port view), the first one alone converts nothing; decoded state below |
| Tnoc / d, t | `ref_typespec (tnoc_pkg::get_byte_size_width)` -> `bit` (the formal of `tnoc_clog2`) under the argument operations `tnoc_clog2(...)+1` and `max_data_width/8` | `uhdmtopPackages / tnoc_pkg / get_byte_size_width / if_else / begin / return_stmt / func_call` | ExprEval::evalFunc's argument stamping (the model of § evalFuncExecCallArgTs191 and its refinements 195/516/614): golden stamps the actuals inside the `if` branch of an evaluated package function; ours abstains at a branch. The opposite shape exists too: cases/fa/a11 (a module localparam evaluates the same function shape) where OURS stamps and golden does not | no: the boundary of a landed evaluation model with both directions open, in a 280 MB design whose tail is not listed by kind (below); decoded state below |

## 2. The law

### `§ noSubstImportReadTs656` (switch `R11U656_NOSUBSTREADTS_OFF`; `R11U656_OFF` drops the pass)

Sites, all in src/ParamEmit.cpp:
- the op75 arm of an elaborated struct-pattern parameter (beside
  § importNestedPatTs530): the new `else if` that types the import copy;
- `readInBody656` (after `readInBody530`): what a read is;
- `refs656` / `listed656` (before § impPatCopyFirstListingUnparented215)
  and one guard in that law's design-final walk: the first listing of a
  read copy keeps its parent.

Golden's rule: with `--disable-feature=parametersubstitution`, the copy an
importing module (or interface) lists of a package struct-pattern parameter
(`paramSubstRefused`: its initializer holds a pattern) carries
`ref_typespec (<instance>)`, parented at the operation, actual the declaring
parameter's struct typespec, when the importing scope reads the name; it
carries none when nothing reads it (the v1.87 rule, kept by the base). Only
the first param_assign of the name in the instance is typed. A read is what
CompileHelper::getValue is asked for at elaboration: a continuous assignment,
a net declaration's assignment, a generate condition, a dimension, a member
select of it, an override actual and the initializer of a parameter declared
in the body (the last two are reads only because substitution is refused:
§ importNestedPatTs530's walk excludes them). Not a read: a procedural block,
a subroutine body, a variable's initializer, a parameter of the header's
parameter port list.

Surelog source read: src/DesignCompile/CompileExpression.cpp:1042-1054
(`attachDeclParamTypespec`), its call in getValue's complex-value arm at
:1203 (walks the netlist's param_assigns, `break` at the first of the name);
CompileExpression.cpp:83 (`substituteAssignedValue`, the flag);
NetlistElaboration.cpp:270-445 (the elaborated pattern copy, untyped when
expandPatternAssignment is gated off).

Clauses (CLAUSES holds the same lines; every pair is read in the flag modes
dn/en of run.sh):

| clause | kind | cases (golden typed copies: one / other) |
|---|---|---|
| an override actual is a read | B | n02_noread (0) / n01_ovactual (1) |
| a continuous assignment is a read, always_comb is not | B | n04_always (0) / n03_contassign (1) |
| a net declaration's assignment is a read, a variable initializer is not | B | n31_varinit (0) / n21_netdecl (1) |
| a body parameter's initializer is a read, a port-list parameter's is not | B | n29_portlist_localparam (0) / n30_hdrimport_lpinit (1) |
| only the first listing of the name | B | n38_one_import_item (1 of 1) / n32_two_import_items (1 of 3) |
| the flag | B | n01_ovactual without the flag (base's own typing, law silent) / with it |
| a port actual reading the name | A | n22_portactual, n35_port_and_assign: golden types the copy with the PORT's reference (`work@top.c.i`) on an operation shared with the port's high connection; a reference of ours would be one object too many, the law abstains |
| a member wider than 64 bits | A | n15_wide_ovactual: the wide walk is another site; golden typed, ours bare as the base |
| a packed-array pattern | A | n42_packed_array_pattern: not the struct-pattern arm; golden typed, ours bare as the base |

## 3. Grid and coverage

Cases: tests/probe/r11u656repro/cases/ns (19 cases, strictly EQUAL in the
default mode, where the law is silent) and tools/probe/r11u656repro/cases/ns
(23 cases: not equal in the default mode for other causes, or residues).
cases/g3 are the reductions of ParamNoSubst, cases/g4 of
GenForIfaceLocalparamNestedGen, cases/fa of Tnoc (the grid's two copies of
whole suite sources, g3/p00 and g4/f10, left the patch at verification: the
suite rows ParamNoSubst and GenForIfaceLocalparamNestedGen measure them;
v11u656repro README). Driver:
`tools/probe/r11u656repro/run.sh <out dir> <binary> [case dir...]` (four
modes: d, e, dn = d + the flag, en = e + the flag).

Typed import copies (reachable `ref_typespec (work@...)` parented at an
operation; golden / base / patched), same in dn and en unless noted:

| case | dn | en |
|---|---|---|
| n01_ovactual | 1/0/1 | 1/0/1 |
| n02_noread | 0/0/0 | 0/0/0 |
| n03_contassign | 1/0/1 | 1/0/1 |
| n04_always | 0/0/0 | 0/0/0 |
| n05_lpinit | 1/0/1 | 1/0/1 |
| n06_member | 1/0/1 | 1/0/1 |
| n07_ovactual_member | 1/0/1 | 1/0/1 |
| n08_ovactual_pos | 1/0/1 | 1/0/1 |
| n09_ovactual_nested | 1/0/1 | 1/0/1 |
| n10_ovactual_twoinst | 1/0/1 | 1/0/1 |
| n11_ovactual_qual | 0/0/0 | 0/0/0 |
| n12_ovactual_structchild | 1/0/1 | 1/0/1 |
| n13_ovactual_localpat | 1/1/1 | 1/1/1 |
| n14_ovactual_concat | 0/2/2 | 0/2/2 |
| n15_wide_ovactual | 1/0/0 | 1/0/0 |
| n16_portlist_param | 0/0/0 | 0/0/0 |
| n17_gencond | 1/0/1 | 1/0/1 |
| n18_dimension | 1/0/1 | 1/0/1 |
| n19_funcbody | 0/0/0 | 1/1/1 |
| n20_initial | 0/0/0 | 0/0/0 |
| n21_netdecl | 1/0/1 | 1/0/1 |
| n22_portactual | 1/1/1 | 2/1/1 |
| n23_ovactual_zero | 1/0/1 | 1/0/1 |
| n24_noread_zero | 0/0/0 | 0/0/0 |
| n25_ovactual_ifc | 1/0/1 | 1/0/1 |
| n27_ovactual_gen | 1/0/1 | 1/0/1 |
| n28_body_param | 1/0/1 | 1/0/1 |
| n29_portlist_localparam | 0/0/0 | 0/0/0 |
| n30_hdrimport_lpinit | 1/0/1 | 1/0/1 |
| n31_varinit | 0/0/0 | 0/0/0 |
| n32_two_import_items | 1/0/1 | 1/0/1 |
| n33_ifc_body_read | 1/0/1 | 1/0/1 |
| n34_item_import | 1/0/1 | 1/0/1 |
| n35_port_and_assign | 1/1/1 | 2/1/1 |
| n36_child_reads_own | 1/0/1 | 1/0/1 |
| n37_two_instances_child | 2/0/2 | 2/0/2 |
| n38_one_import_item | 1/0/1 | 1/0/1 |
| n39_two_members | 1/0/1 | 1/0/1 |
| n40_pkg_localparam | 1/0/1 | 1/0/1 |
| n41_positional_override | 2/0/1 | 2/0/1 |
| n42_packed_array_pattern | 1/0/0 | 1/0/0 |
| n43_unpacked_struct | 1/1/1 | 1/1/1 |
| p00_pns | 1/0/1 | 1/0/1 |
| p01_onelevel | 1/0/1 | 1/0/1 |
| p02_onelevel_noref | 0/0/0 | 0/0/0 |
| p03_onelevel_lit | 1/0/1 | 1/0/1 |

Coverage (cases/ns and cases/g3, 46 cases per flag mode): golden's count
differs from the base's in 32 cells of dn and 34 of en; the patched binary
gives golden's count in 28 of each. Not reached: n15, n42 (abstentions),
n22, n35 en (port actual, abstention), n41 (golden's second typed operation
is the child's substituted value, another cause; the copy matches), n14
(the base over-types a concatenation copy, another cause, unchanged). No
cell where golden and the base agree moves.

Object counts, every case of the pass (ns, g3, g4, fa), all four modes
(`idlist195` keys, golden / base / patched): no key of the patched database
above both golden's and the base's count in any cell (0 new objects); the
objects beyond golden equal the base's in every cell that moved (72 cells,
dn and en). Without the flag (modes d and e) the patched databases are
byte-identical to the base's in all 134 cells; 196 of the 268 cells are
byte-identical in all.

Template invariants and the cells that flip them: package name and one
32-bit member (n39 two members, n09 nested, n15 96 bits); `parameter` in the
package (n40 localparam); a named override (n41 positional; golden also
substitutes the child's value there, another cause, the copy matches);
one instance (n10, n37); a module (n25 interface instance, n33 interface
body, n36/n37 a child module importing); `import p::*` (n34 `import p::P`,
n32/n38 two import items); module top (n27 in a generate block); the
child's parameter `logic [31:0]` (n12 a struct).

## 4. Movers

Predicted (the law fires only under `--disable-feature=parametersubstitution`,
which three readable Surelog-suite tests pass in testflags; uhdm2rtlil and
the probe set never pass it): ParamNoSubst / testflags CONVERSION;
NoParamSubs / testflags and ParamComplexVerilator / testflags unchanged
(measured byte-identical: no import copy read). No probe case, no
uhdm2rtlil row.

Gate (final binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`,
exit 0):

    probe      regressions=0 conversions=0 changes=0 only-fresh=19 only-committed=0
    surelog    regressions=0 conversions=1 changes=0 only-fresh=0 only-committed=0
               CONVERSION ParamNoSubst testflags CMP_NOTEQUAL -> CMP_EQUAL
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0

The 19 only-fresh rows are this pass's cases, all EQUAL / strict equal. The
movers are the prediction. Content scan against the control sweep of the
base: 65 pairs moved in content (3 more, Tnoc d/t and one probe case, read
RAW_STRICT_EQUAL); 19 are the new cases, ParamNoSubst testflags the
conversion; the other 45 (9 Surelog-suite rows: SimpleUVM, MiniAmiq,
SeqDriver, ApbSlave in both modes, Scoreboard default; 36 uhdm2rtlil rows:
the ibex units and prim_lfsr_perm in both modes) read STRICT_EQUAL under
`--canon-fullname 2` against the pristine binary rerun on each row's own
command line in this checkout: checkout-path noise, no open row moved.
Switch: `R11U656_OFF` on the final binary gives the pristine bytes on every
probe case and on the three no-subst Surelog rows.

## 5. Decoded state of the targets not taken

GenForIfaceLocalparamNestedGen: the first difference reproduces on
cases/g4/f08_port_nested_lp (an interface with `localparam BYT =
CFG.BUS.DAT/8`, connected to a child through an interface port) and not on
f07 (no read). Golden's port view `work@top.c.sub` lists CFG's elaborated
op75 typed `ref_typespec (work@top.c.sub)`; its member constant is the
object the read `CFG.BUS.DAT/8` reduced (parent the division at 15:33,
typed `int unsigned`); BYT's param_assign rhs has no parent and its lhs is
the definition listing's parameter. All four are getValue side effects on
shared objects of the port view; a law for the first alone changes no row.
f09 (a flat struct) shows yet another cause: the op75 located at the
default's qualifier span.

Tnoc: the first difference reproduces in kind on cases/fa: golden stamps the
argument operations of calls in the `if` branch of an evaluated package
function in Tnoc, and does not in cases/fa/a11 where ours does. The
evaluation model (§ evalFuncExecCallArgTs191 and refinements) decides when a
function body is executed; this pass did not find the property separating
a11 from Tnoc's `get_byte_size_width` (called with the package parameter
`tnoc_packet_config` through a chain of localparams in modules). The row
is large: 3 728 720 objects in golden's database against 3 394 125 in ours
(testflags, `idlist195` keys of the whole file). By kind, the largest
differences (golden minus ours): constant +146 622, ref_typespec +65 381,
tagged_pattern +64 856 and string_typespec +64 856 (golden keeps the
tagged patterns of struct-pattern copies that ours flattens), parameter
-57 463 (ours lists more parameters under interface instances),
int_typespec -49 729, param_assign +40 353, short_int_typespec +37 217,
operation +17 709, enum_const -12 302, interface_inst / port /
interface_typespec about +7 200 each (golden lists 7 216 more interface
instances under module instances), packed_array_var +7 160 and
packed_array_typespec -6 862. The first difference is one of many causes
of this row; none of them is the subject of this pass, and the
ref_typespec-under-operation keys are 8 821 of golden's surplus.

## 6. Residues

- n15_wide_ovactual, n42_packed_array_pattern, n22_portactual,
  n35_port_and_assign: the abstentions above.
- n41_positional_override: golden substitutes the child's value for a
  positional override under the flag (op75 copy, `vpiReordered`); ours a
  ref_obj (base).
- Other causes of the flag mode the grid shows, outside this law: an
  unsized literal member keeps size 64 under the flag (ours 32: n01 with
  `5`, n23 with `'0` is equal); the default mode with the flag lists a
  different object count (n23 dn: STRICT_NOTEQUAL count, tail objects).
- No independent verifier ran in this pass yet (v11u656 follows).

Parent records (`strictcmp.parent.bin --parent 3`) on the cells that moved:
the base stops at stage 1 there, so it lists none; the patched records are
those the same case lists without the flag, where base and patched bytes
are equal (n23 5 = 5, n32 28 = 28, n33 9 = 9), plus, in g3/p00 en, the
child's `RESVAL` logic_typespec whose parent is the same object in the
base's dump, the patched one and golden's (a matching of the comparator,
no content of this law).

## 7. Slips

- An early build let § impPatCopyFirstListingUnparented215 unparent the
  new reference (STRICT_NOTEQUAL fullname); fixed by the refs656 guard.
- A port actual (n22) first gave one object beyond golden and the base; now
  an abstention. Two import items (n32) first typed every listing; now the
  first only.
- One uhdm-dump pipeline over Tnoc ran without end and was stopped by pid;
  the whole-row reading was done by object keys instead of a dump diff.
