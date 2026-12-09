# Pass 632 (r11u632repro): a reference golden writes where ours writes a value, and the reverse

Suite census heads 5 (golden `ref_obj`, ours `constant`), 12 (golden
`constant`, ours `ref_obj`) and 42 (golden `ref_obj`, ours `operation`):
10 tests (20 rows), all structurally not equal on base 794be696d.

## Census by cause (both modes read; the two modes differ in no cause)

| Test | Name read / place | Golden | Ours (base) | Cause | After the cause | Taken |
|---|---|---|---|---|---|---|
| Surelog PositionalConcatPort | `{r2, r1}` as the FIRST positional actual of a parameterless instantiation | the concatenation alone on port `a`, `y_pos` on its own port (Surelog v1.95, #4187) | the old swallow `{{r2,r1}, y_pos}` (pass 171 and the late wrap) | S | nothing: STRICT_EQUAL | § udpSwallowGone632 |
| uhdm2rtlil positional_concat_port_actual | the same source | the same | the same | S | nothing: STRICT_EQUAL | § udpSwallowGone632 |
| uhdm2rtlil iface_genscope_func_method_call | interface parameter `WIDTH` in a function FORMAL's range inside an interface generate-if body | `ref_obj WIDTH`, no full name, no actual | constant UINT with an int_typespec (the generate-block local-var fold reached formals) | I | nothing: STRICT_EQUAL | § genFnFormalBoundKeepsRef632 |
| uhdm2rtlil inst_written_array_net_dead_dyn_read | module parameters `DATA_WIDTH`, `KEEP_WIDTH` in a simple part-select bound of a generate-for instance's actual | `ref_obj <inst>.<formal>.d.DATA_WIDTH`, no actual | constants (foldBareParamBoundIn) | H | tail order only: STRICT_EQUAL | § genConnPselBoundKeepsRef632 |
| Surelog PatternIndexKeyArray | enum constants in a positional struct pattern under an index-keyed pattern, elaborated variable initializer | INT constant size 64, unparented; the string constant sized 64 | `ref_obj` bound to the enum_const; the string constant without size | P | the string size | no: the elaborated struct-variable initializer is its own ground (grid P below: every cell differs, int literals sized 64 against our 32, named and positional, single struct and arrays); one test |
| Surelog LetNoPortList | a port-less `let` name read without parentheses: in another let's body, in a continuous assignment | an unbound `ref_obj <module>.<let>.<name>` in a let body; in a continuous assignment an IMPLICIT net (def view) and a ref bound to it | the let expanded (constants, the operation) | L | two causes in one test (grid L below) | no: two rules, one test |
| uhdm2rtlil packed_struct_array_inner_range_slice | localparams `E`, `W` in a part-select after an element select, left side, top generate-for | constants parented at the param_assign with int_typespec copies | `ref_obj` | pass 622 residue GP | also a definition-view parent of the right side's bound constants | no (pass 622 decoded it and left it; two causes) |
| uhdm2rtlil yosys_issue_4318_package_param_cross_ref | a qualified package parameter in another package's function body | constant (two copies, one typed by the function's return int_typespec) | `ref_obj` bound to the package constant | Y | the call fold `test2::test2()` INT vs UINT and the typespec of `test1::test1()`'s fold | no: three differences in one test |
| uhdm2rtlil func_struct_array_member_cond_write | package parameter in a package function local's packed dimension | keeps the OPERATION `NumPart-1` | constant | pass 631's ground (an operation golden keeps) | struct_var against logic_var for the elements, 264 lines | no |
| uhdm2rtlil unit_scope_param_slice | `$unit` parameters as indexed part-select bases in a generate-if continuous assignment | `ref_obj` | constants | U | 224 lines: `$unit` parameter typespecs and their parents | no |

Causes by tests brought to EQUAL: S 2, I 1, H 1 (taken); P 1, L 1 (one
test each, named, grids kept as residues); the rest are other passes'
ground or many causes.

## Laws

### § udpSwallowGone632 (R11U632_NOSWALLOW_OFF), src/ModuleEmit.cpp

Surelog v1.95 fixed the UDP-form swallow (chipsalliance/Surelog #4187,
third_party/Surelog/tests/PositionalConcatPort): in NetlistElaboration's
paNet_lvalue loop a positional actual that IS a concatenation is compiled as
that concatenation alone, so port[0]'s HighConn is the written `{a, b}` with
its own span and every later actual stays on its own port. Golden writes no
swallow on any cell of the pass-171/176 grids (r11u171repro Q,
v11u171repro Q, v11u176repro UL: three elements, nested, two instances,
generate loop, hierarchical child, select elements; all opened by the pin
move) nor on grid S. Both the early swallow (§ udpFormConcatSwallowSpans171)
and the late wrap (udpFormSwallow176) stand down. The UDP-form spans stay
and reach every depth: a bit-select element spans the whole select, a nested
concatenation spans its first element (q01 against q05, s08 against s18).
The law overrides the swallow half of pass 171's law and the late wrap; it
does not edit them.

Abstains (the base's bytes) when a concatenation two levels down holds one
element (golden writes the element in its place, s10).

### § genFnFormalBoundKeepsRef632 (R11U632_GENFNFORMAL_OFF), src/TypeEmit.cpp

The landed generate-block fold (`genBlockFnScope`: "a local var of a
function inside an elaborated GEN block folds its param-ref type bounds")
also reached the subroutine's FORMALS. Golden keeps a formal's range
symbolic (`ref_obj WIDTH`, no full name, no actual) like the return type, in
a module and an interface, a generate-if and a generate-for body, a function
and a task, a parameter and a localparam, typed and untyped (grid I), while a
body local folds (i19). The law excludes `FormalArgument` symbols from that
fold.

### § genConnPselBoundKeepsRef632 (R11U632_GENPSBOUND_OFF), src/ModuleEmit.cpp

An instance standing in a generate block keeps the parameter references of
its simple part-select actual's bounds: golden writes `ref_obj
<child>.<formal>.<base>.<P>` without an actual, bare (`d[K:0]`) or inside an
operation (`d[D/K*(n+1)-1:0]`), in a generate-for and a generate-if body,
nested, in a child module's generate block, two instances, a parameter and a
localparam, typed and untyped (grid H), where the same connection of a
module-level instance folds (h02; foldBareParamBound / foldBareParamBoundIn).
A bare reference bound is renamed through the select (h13, h14, h16), where
the direct-reference rule had named it at the generate scope. This is the
mirror 622's README named ("the simple part-select arm ... keeps the
reference"); pass 629's kind law (boundLeafValueKind629) acts on the fold
this law turns off, for instances outside generate blocks only.

Clauses and pairs: `CLAUSES`.

## Grid

Cases: `tests/probe/r11u632repro/cases/{S,I,H}` (strictly equal on the final
binary, with LAW), residues here under `cases/{S,I,H}`, and the two grids of
causes not taken, `cases/P` and `cases/L` (golden against the base; nothing
of this pass reaches them).

Both modes, final binary against golden and the base (P = base, N = final):

| Grid | Cells | Golden differs from base (default / elab) | Final strictly equal | Converted (default / elab) | Base-equal cells lost |
|---|---|---|---|---|---|
| S (this pass) | 16 | 13 / 13 | 12 | 9 / 9 | 0 |
| H (this pass) | 16 | 13 / 7 | 13 | 10 / 4 | 0 |
| I (this pass) | 19 | 16 / 16 | 13 | 10 / 10 | 0 |
| r11u171repro Q, v11u171repro Q (opened by the v1.95 pin) | 17 | 13 / 13 | 17 | 13 / 13 | 0 |
| v11u176repro UL (opened by the v1.95 pin) | 6 | 3 / 3 | 6 | 3 / 3 | 0 |

The parent comparison (`--parent 3`) rises in no cell. Switch-off identity:
`R11U632_OFF`, and the three switches together, write the base binary's
bytes on every cell of every grid above, P and L included, both modes
(372 runs, 0 different).

Objects neither golden nor the base has (idnew): none in the default mode.
In the elaborated mode idnew lists the kept references of grid H (`ref_obj
D`, `ref_obj K` under the select or its operation): every key is one golden
has; the surplus copies hang under the port copies that the base already
leaves unreached in the elaborated mode (each instance carries two extra
`port di` with their part_select, written by UHDM's elaborator; golden has
none). In the operation cells (h01, h04-h07, h11) the unreached count is the
base's. In the bare-bound cells (h03, h13, h14, h16) it rises by one per
leftover port copy (h03 +2, h13 +2, h14 +2, h16 +4): the leftover select
held the shared folded constant on the base and holds its own cloned
reference now. The walk is golden's in all of them.

## Residues

| Residue | Cause | Cells | Rows |
|---|---|---|---|
| s10_triple_nested | a one-element concatenation two levels down: golden writes the element in its place (abstention, base bytes) | S s10 | none of the census |
| s12_member_elem | the UDP-form member-access element's hier_path shape | S s12 | none |
| s15_paramovr_bitsel | positional parameter override: golden spans a bit-select element whole; ours the index (base the same) | S s15 | none |
| s17_udp_literal_elem | the definition view's ref_module of a module instantiation (another law) | S s17 | none |
| h09_genfor_ips | indexed part-select bound in a generate block (pass 622's ground) | H h09 | none |
| h10_top_bare_bound | a bare bound at module level: the fold's other rule | H h10 | none |
| h12_genif_pkg_bound | a package-qualified bound | H h12 | none |
| i05, i19 (body local) | a generate-block function local: other difference after the fold | I i05, i19 | none |
| i09_iface_genif_task | method_func_call shape of a task call through an interface generate scope | I i09 | none |
| i13_module_genif_bodyio | non-ANSI body io declaration | I i13 | none |
| i16_module_genif_formal_pkg | package-qualified bound | I i16 | none |
| i18_module_genif_two_formals | golden's orphan int_typespec of a bare formal bound | I i18 | none |
| grid P (p01-p12) | PatternIndexKeyArray's elaborated struct-variable initializer | P | Surelog PatternIndexKeyArray (2 rows) |
| grid L (l01-l07) | LetNoPortList's port-less let read without parentheses (two rules) | L | Surelog LetNoPortList (2 rows) |
| elaborated mode, grid H bare bound | the base's unreached port copies own a cloned reference (above) | H h03, h13, h14, h16 | none |

## Predicted movers (written before the gate)

Suite (conversions): Surelog PositionalConcatPort (default and its own
flags); uhdm2rtlil positional_concat_port_actual,
iface_genscope_func_method_call, inst_written_array_net_dead_dyn_read
(both modes each); Surelog YosysBigSimEllip default (the UDP-form
concatenations of its gate netlist and its generate-scope part-select
bounds: CMP_NOTEQUAL on the base, strictly equal on the final binary on its
own command line). Probe: the cases the v1.95 pin opened and this pass
closes: r11u171repro Q q01, q02, q03, q04, q08, q10; v11u171repro Q c01,
c03, c05, c06, c09, c10, c11; v11u176repro UL l01, l06, l07. No
regression.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary:
exit 0.

    probe       regressions=0 conversions=23 changes=1 only-fresh=38 only-committed=0
    surelog     regressions=0 conversions=3 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0

Suite conversions, as predicted: Surelog PositionalConcatPort (default,
testflags), YosysBigSimEllip (default); uhdm2rtlil
positional_concat_port_actual, iface_genscope_func_method_call,
inst_written_array_net_dead_dyn_read (default, testflags each).

Probe conversions: the 16 predicted, and 7 more cases of the same swallow
the pin opened (r11u182verify H h02, h05, h07, X x03; r11u200dec Q q08;
r11u208verify PQ q01; r11u307repro NG g16). One change toward equal:
r11u173verify fo f03_ordered_concat_first, NOT_EQUAL to STRICT_NOTEQUAL
col (the swallow is gone; a column remains). The 38 only-fresh rows are
this pass's cases, every one EQUAL.

Content scan against the base's control sweep: 118 pairs moved. 38 are
this pass's new cases; 24 are the probe movers above; 9 the suite movers.
Of the 47 open suite rows left, 45 (the UVM-library rows SimpleUVM, MiniAmiq,
SeqDriver, Scoreboard, ApbSlave, and the ibex and prim_lfsr_perm rows of
uhdm2rtlil) write the base binary's bytes on their own command line from
this checkout: the checkout path in a `__FILE__` string, not content.
Surelog Tnoc (both modes) moved: § genFnFormalBoundKeepsRef632 fires 399
times on the formal `bits` of a function in its generate blocks; against
golden the moved keys only lose surplus (the folded constants under the
bound operations, 399, and 399 of 531 surplus int_typespecs), the
references they become are golden's, and the objects golden lacks fall by
798. It stays not equal on its other causes.

No independent verifier ran inside this pass; the campaign's verify pass
does.
