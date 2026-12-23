# Pass 622 (r11u622repro): golden writes a value where ours writes a reference, and the reverse

Census heads 7 (golden `constant`, ours `ref_obj`) and 8 (golden `ref_obj`,
ours `constant`): 10 rows, all structurally not equal on base 07cdd0197.

## Census by cause

| Row | Name / place | Golden's decision (Surelog) | Ours (base) | Taken |
|---|---|---|---|---|
| uhdm2rtlil dyn_packed_row_nonzero_lsb_idx | module localparam, base and width of an indexed part-select in an ELABORATED port High_conn | NetlistElaboration::high_conn_ recompiles the actual with Reduce::Yes; the indexed-part-select arm passes reduce to base and width; the identifier answers getValue (value-form constant, a bare signed int_typespec for a signed int/bit/logic) | ref_obj | § connIpsBoundParamValue622 |
| uhdm2rtlil fill_const_instance_port | port parameter in a part-select bound / index on the LEFT side of a continuous assignment in a child instance's generate-for body | the elaborated gen-scope clone reduces the parameter (as on the right side, and as on a top module's left side) | ref_obj (the left-side window was top-only) | § childLoopCaLhsWindow622, § loopCaLhsSelIdxFold622 |
| uhdm2rtlil packed_struct_array_inner_range_slice | part-select after an element select (var_select) on the left side in a top gen-for | var_select operand reduction | ref_obj | no: residue GP |
| uhdm2rtlil yosys_issue_4318_package_param_cross_ref | qualified package parameter in another package's function body | package function body compiled with reduce | ref_obj | no (a package function body, no cell of this grid) |
| Surelog PatternIndexKeyArray | enum constant in a positional pattern under an index-keyed pattern of an associative array of structs, elaborated variable initializer | reduced INT, size 64, unparented | ref_obj | no (one row, its own cause) |
| Surelog LetNoPortList | a `let` name read inside another let body | ref_obj without actual; also an implicit net for `assign o = BOTH` | constant | no (two causes) |
| uhdm2rtlil func_struct_array_member_cond_write | package parameter in a package function local's packed dimension | keeps the operation with a ref_obj | constant; struct_var differences follow | no |
| uhdm2rtlil iface_genscope_func_method_call | interface parameter in a function formal's range inside an interface generate scope | keeps the ref_obj | constant | no |
| uhdm2rtlil inst_written_array_net_dead_dyn_read | simple part-select bound in a generate-scope elaborated High_conn | the simple part-select arm of high_conn_ compiles with Reduce::No: keeps the reference | constant | no (the mirror of law A, part-select arm; one row, its fold is a landed law) |
| uhdm2rtlil unit_scope_param_slice | $unit parameter as an indexed part-select base in a gen-if continuous assignment RHS | keeps the ref_obj | constant; other differences | no |

Probe support: of the open structural probe rows, one has the head
constant/ref_obj at `vpiDecompile` (a default enum member); the others are
class-parameter cases at `vpiTypespec`. No probe row is taken.

## Laws

### § connIpsBoundParamValue622 (R11U622_CONNIPSBOUND_OFF), ExprEmit.cpp

Golden's rule: in an elaborated port High_conn, the base and the width of an
indexed part-select that are a bare read of a (non-package) parameter are
the parameter's value. The value comes from the producer that already
writes that value at the other places (in order: the `$unit` clone
(§ unitParamFold433, parented at the `$unit` param_assign), the typed
non-overridden value (connHpIpsBaseNonOvParamFold84), the copied
param_assign Rhs (nonOvParamFold431), the override literal
(connBitSelIdxModParamFold81)); where none answers, the law abstains.
Sites: the plain indexed_part_select of emitExpr, and the base of the
generate-scope connection fold (genvarConnFold).

### § childLoopCaLhsWindow622 (R11U622_CHILDLHS_OFF), ModuleEmit.cpp

Golden's rule: a parameter in a select on the LEFT side of a continuous
assignment in the top-level loop body of a CHILD instance's generate-for is
reduced like the right side (the window genCaChildLoopFold21 covered the
right side only; the top module's left side was the landed
genCaLoopParamFold window).

### § loopCaLhsSelIdxFold622 (R11U622_LOOPLHSIDX_OFF), ExprEmit.cpp

Golden's rule: in the same loop windows, a left-side bit-select INDEX that
reads a parameter (not a genvar) is reduced too, and its constant is
parented at the select (a left-side part-select bound is parented at the
param_assign, as landed).

The references these laws replaced are erased before the save when nothing
reaches them (connIpsReplacedSweep622, end of ExprEmit.cpp): Surelog's
database has no such orphan. A reference still held by its select or
operation (an unreached copy the `--elabuhdm` elaborator keeps) is not
erased.

Clauses and pairs: `CLAUSES`.

## Grid

Cases: `tests/probe/r11u622repro/cases/{HC,GC}` (strictly equal, with LAW),
residues here under `cases/{HC,GC,GP}`.

- HC (elaborated port High_conn ips bounds): h01 int localparams, h02 no
  override, h03 bit-select (control), h04 part-select, h05 operation, h06
  untyped, h07 module params, h08 overridden, h09 package by import, h10
  package qualified, h11 $unit, h12 gen-for, h13 gen-if, h14 `-:`, h15 base
  only, h16 width only, h17 `WB+1`, h18 output port, h19 logic[3:0]/byte,
  h20 two instances, h21 int unsigned/integer, h22 concatenation, h23 module
  continuous assignment (boundary), h24 bind, h25 in a function-call
  actual, h26 override by `1+2`, h27 gen-for `WB+i`, h28 gen-block localparam.
- GC (generate-scope continuous assignment): g01..g26: child and top,
  left and right side, index and bound, nested loop (g14), gen-if (g15),
  genvar index (g26).
- GP: left-side part-select/index after an element select (residue).

Both modes (default and `--elabuhdm`), 60 cells:

| | default | elab |
|---|---|---|
| cells where golden differs from the base | 44 | 42 |
| converted to STRICT_EQUAL | 31 | 29 |
| still not equal (residues below) | 13 | 13 |
| cells equal on the base that moved off equal | 0 | 0 |
| cells with an object neither golden nor the base has | 0 | 0 |

Objects (idlist195 of the whole file): idnew prints nothing in default mode.
In elab mode it prints for g01, g02, g13, g18 only keys golden holds
(`constant ^operation`, and for g01/g02 its `ref_typespec`/`int_typespec`):
the `--elabuhdm` elaborator leaves an unreached copy of the generate body
on the base too, where the base wrote a `ref_obj 'BW'`; ours writes the
constant there. The count of objects beyond golden's multiset did not rise
in any cell, either mode (the sweep drops the typespec of a minted constant
nothing reaches, and erases a replaced reference nothing holds). Parents
(`strictcmp.parent.bin --parent 3`): no cell rose except h11, CMP_FAIL on
the base and STRICT_EQUAL now: two `int_typespec` parents, `ref_typespec` in
golden and `parameter` in ours: the $unit parameter's own typespec, not an
object of this law.

Switch identity: with R11U622_OFF, and with the three switches set, the
binary writes the pristine bytes on all 60 cells in both modes (120 runs).

Open probe heads near this ground (master's census of 895 open probe
cases, ranks 19, 24, 31, 51, 144, 145, 149, 174, 175, 176: 32 cases):
the final binary writes the base's bytes on every one. None is converted,
none moves either way.

## Residues

- h04 (a simple part-select bound in a port High_conn: golden keeps the
  param_assign parent, Reduce::No arm), h10 (qualified package parameter:
  fullname of the package parameter, STRICT only), h17 (operation bound:
  golden reduces the whole operation), h24 (bind), h25 (in a user call's
  argument), h26 (override by an expression), h27 (computed gen-for base),
  h28 (gen-block localparam).
- g15: gen-if child body (golden folds, parented at the param_assign).
- GP p01/p03/p05/p06: element select then part-select (packed_struct_array_inner_range_slice's cause).
- Rows not taken: see the census (8 rows).

## Predicted movers (written before the gate)

Converted: uhdm2rtlil dyn_packed_row_nonzero_lsb_idx and
fill_const_instance_port, both modes. Probe: no change of an existing row;
the new cases of this pass are STRICT_EQUAL. No other row moves: the trace
scan of every default-mode suite row ran the laws on 50 rows; on each of
them in both modes the pristine and the new binary write the same bytes
except the two targets (the pristine-vs-final comparison of the pass).

No independent verifier ran inside this pass; the campaign's verify pass
does.
