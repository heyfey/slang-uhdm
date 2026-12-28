# Pass 845, verifier (v11u845repro)

Base: the pushed head 85795e2661 with pass 845 merged by the master
(`git apply -3`, no conflict). Base binary: the build of the head's
sources. Implementer's binary: the master's build of the merged tree.
Verified binary: the build of this tree. Direction everywhere: LHS, `<`,
golden = Surelog v2.3; RHS, `>` = ours. "Both views" = the default run
and `--elabuhdm` (Surelog `-elabuhdm`). Cells are judged by placed keys
(tools/probe/v11u828repro/bin/placed.py: kind, name, line:col and the
ancestor chain, the reached part) and by the fields the law writes.

## Verdict

| law | verdict | what I changed |
|---|---|---|
| patDefaultElemFold845 | REJECTED, CUT (round 3, section 14) | golden's fold is a wrong value by IEEE 1800-2017 10.9.1 (Surelog's fault, results/README.md): recorded, not copied. My two fixes of it, patDefaultPortDecl845v and patDefaultElemForms845v, are cut with it |
| § bitsParamElabFolds845 | ACCEPT-WITH-FIX | values golden holds otherwise on 9 forms of an untyped parameter's value (the pass wrote `$bits` = 32, 4 or 3 where golden writes 64, 4294967295, 32): § bitsUntypedLitOnly845v makes the law abstain there |
| § condArmValueKind845 | ACCEPT-WITH-FIX | extended to a conditional INSIDE the value (§ condArmNested845v, in the shared kind function `foldSigned9`) |
| refactor (foldableOp841, firstChildSpans841, reduceYesFold841 to EmitHelpers.h) | ACCEPT | none: with every switch off the binary writes the base's bytes on 4211 cells, both views |
| (round 2, from the landing gate) the definition view's actual of a generate-block child | FIX | § defGenConnSyntaxActual845v: the older fault the pattern fold exposed in uhdm2rtlil's netlist of port_default_pattern_unpacked_array (section 13) |

## 1. The merge and the implementer's numbers

- The rebased binary equals the tree's build of the merged sources.
- The implementer's 23 cases (tests/probe/r11u845repro) read STRICT_EQUAL in
  both views on the implementer's binary and on the verified one. The 29
  residue and boundary cells under tools/probe/r11u845repro read as the
  implementer's README says (not equal: b06, b09, b13, b15, b16, b17, b20,
  b21, b25, p06, p08, p10, p12, t01, t03 to t07, t09, t10, t14).
- `R11U845_OFF=1`, and the three law switches together, give the base's
  bytes on all 52 cells of the pass, both views (104 of 104 SAME).
- The 8 targets, both modes, base and pass (key distance = idlist23 keys
  golden-only / ours-only; exit status 0 for every run):

| row | base | pass (implementer = verified) | keys base | keys pass |
|---|---|---|---|---|
| slang_issues/issue_1759 | CMP_NE | STRICT_EQUAL | 1/5 | 0/0 |
| sv_tests/parameter_range | CMP_NE | STRICT_EQUAL | 1/3 | 0/0 |
| sv_elab_issues/issue_38 | CMP_NE | CMP_NE (moved) | 0/0 | 0/0 |
| slang_issues/issue_1705 | CMP_NE | same bytes | 2/2 | 2/2 |
| sv_elab_issues/issue_196 | CMP_NE | same bytes | 2/28 | 2/28 |
| yosys_issues/issue_3618 | CMP_NE | same bytes | 1/8 | 1/8 |
| slang_issues/issue_1782 | CMP_NE | same bytes | 36/18 | 36/18 |
| yosys_issues/issue_50 | CMP_NE | same bytes | 45/91 | 45/91 |

The first differences are the implementer's (README section 0.1), read
again on the base: confirmed. issue_38: 168 to 164 dump lines from golden
(default), 118 to 114 (testflags); by place onlyG 0, onlyO 0, nothing past
golden; what is left is the range bound that reads the parameter (t01).

## 2. The key that moves away (port_default_pattern_unpacked_array)

Key distance 4/16 to 5/1 in both modes. By place: onlyG 8 to 4, onlyO 17
to 1, added past golden 0, removed that golden has 0. The five keys only
golden has after the pass are ONE subtree: the definition view's actual of
`G.u3` (the instance in the generate-for), `ref_module work@arb (u3) /
port data_i / operation 18:32` with its tagged_pattern 18:43, constant
18:43, string_typespec `default` and ref_typespec. The base does not write
it either (it writes `ref_obj '{default: 8'h3C}` there, the one key only
ours has, before and after). On the base the key list paired golden's
definition-view operation 18:32 with OUR elaborated-view operation 18:32,
the pattern golden folds to `8'd255`; the pass folds that one, so the pair
breaks and the definition-view gap becomes visible. Nothing was lost: it is
p10's residue (the base's definition-view high conn of a generate
instance).

## 3. The master's cells (lc845 y01 to y04; dump lines from golden, base / implementer / verified)

| cell | default view | elaborated view | by place |
|---|---|---|---|
| y01 | 282 / 272 / 272 | 284 / 274 / 274 | onlyG 0, onlyO 0, past 0 |
| y02 | 236 / 236 / 236 | 208 / 208 / 208 | the base's bytes |
| y03 | 26 / 26 / 26 | 78 / 78 / 78 | the base's bytes |
| y04 | 104 / 96 / 96 | 114 / 106 / 106 | onlyG 4 (2), onlyO 3, past 0 |

- y01 and y04 move by § condArmValueKind845 only (`Z = (W > 4) ? W - 7 : 0`,
  `Q = (P == 4) ? P - 4 : P + 4`, `A = (Q > 0) ? Q - 1 : Q - 0`: UINT to INT,
  const type 9 to 7, every changed line a line of golden's).
- y02: the patterns stand at a localparam and in a process. Golden KEEPS
  the assignment pattern there (`R = '{default: 8'd3 - 8'd1}`: an operation
  of type 75 whose tagged_pattern holds INT:2 at size 8). Measured at four
  more places on `'{default: 1}` of `logic [7:0] [4]`: a continuous
  assignment (Q q70), a variable initialiser (q71), a process (q73): golden
  keeps the pattern, the base already writes it (STRICT_EQUAL); a parameter
  override (q72): golden keeps, the base's difference is elsewhere. So the
  fold of patDefaultElemFold845 (rejected) is golden's at ONE site, the port actual
  (NetlistElaboration's high_conn expansion): the law is that site's
  mechanism, not one slice of a wider fold.
- y03: `[$bits(d):1]` golden keeps the sys_func_call, the base and the pass
  write 6. Not a law of this pass: `$bits` of a PORT, the base's fold.
  `$bits(T)` of a type parameter: the laws do not read a type.

## 4. Generality, one line per law

- § bitsParamElabFolds845: one site (the `$bits` keep test of ExprEmit,
  one clause beside the localparam clause it copies). Golden folds `$bits`
  of a module parameter at 7 kinds of place (continuous assignment whole
  Rhs, generate-if, process, generate-for, net declaration assignment,
  port actual, select Lhs); the law reaches the 3 the localparam clause
  reaches. Not written twice: it reuses the localparam rule, and that rule
  is itself the slice (the same 4 places and the same 9 value forms are
  wrong for a localparam, U u_*_lp). The shared fix would be Surelog's width
  of an untyped value (64 for an operation, 4294967295 for an unbased
  literal) at every place the reduce runs.
- § condArmValueKind845: one site (the param_assign kind rule of
  emitParameters). Golden shows the selected arm's kind at 4 places: the
  value (reached), a conditional inside the value (reached by my
  § condArmNested845v), the import copy and the reads of a package's
  conditional (k30, k10: not reached), a range bound that reads it (t01:
  not reached). The kind rule is written at least 4 times in the exporter
  (foldSigned9, srlgArithFoldSigned, isIntEncoded, paramIntEnc); the law
  edits one of them.
- patDefaultElemFold845 (rejected, section 14): the mechanism (the only site golden folds the
  pattern at: §3). Golden folds at 56 of my 67 port cells; the law (with my
  fixes) reproduces 53, the implementer's 37 plus 2 wrong. One arm beside
  the packed fold of the same site (the packed fold is the base's
  `tryEval557` of the whole pattern; the unpacked one cannot reuse it: the
  value is not slang's, it is Surelog's bit fill).

## 5. Held-out grids (tools/probe and tests/probe v11u845repro/cases)

Every cell both views; our binary, uhdm-dump and both comparators exit 0
on every cell. No Surelog run passed 60 s or 2 GB; no SURELOG_FAIL.

### Q: `'{default: v}` at an unpacked array port (67 cells, and 4 at other places)

Axes: v = 0, 1, 2, 8'hA5, 8'h80, -1, 8'hxx, 8'hzz, `8'd3 - 8'd1`, a
localparam, '0, '1, 1'b0, 1'b1, 2'b10, 16'h100, 64'hFFFF..., -8'sd1, 8'(3);
w = 1, 4, 8, 32, 64, 65, 128; 1, 2, 4 elements, 2 and 3 unpacked
dimensions, ranges [0:3] and [3:0]; elements logic vector, bit vector,
scalar logic, scalar bit, scalar reg, reg vector, signed vector, enum,
packed struct, `[1:0][3:0]`, a typedef element, a typedef of the array,
a typedef of the inner dimension, a parameterised width with and without
override; ANSI and non-ANSI ports, `wire`, `var`; the instance at module
level, in a generate-if, in a generate-for, two instances, a nested
instance; `'{N{v}}` and a keyed pattern; the same pattern at a continuous
assignment, a variable initialiser, a process and a parameter override.

| reading | cells |
|---|---|
| golden folds, the pass folds the same constant | 53 (the implementer's binary: 37) |
| golden folds, the law abstains (gap) | 3: q24, q60 (two packed dimensions: golden fills each element of the first range, 8'd17 for 1, 8'd34 for 2), q28 (keyed `'{0: 8'h01, default: 8'h00}`: golden 8'd1) |
| golden keeps the pattern, the pass keeps it | 11: x and z defaults (q07, q43), enum (q20), packed struct (q21), `'{4{v}}` (q27), bit (q41, q66), typedef of the array (q26, q61, q59), typedef of the inner dimension (q67) |
| golden keeps, the implementer's binary FOLDS (break) | 2: q26, q61 (fixed) |
| other places (golden keeps, the base already right) | 4: q70 to q73 |

`all ones when v is nonzero` is golden's: every nonzero integer default
gives all ones at every width from 1 to 128 (2, 5, 8'hA5, 8'h80, -1,
16'h100 whose low 8 bits are 0, 2'b10, -8'sd1, `8'd3 - 8'd1`, a
localparam, 8'(3), '1), and every zero gives 0 (0, '0, 1'b0); a default
with x or z bits keeps the pattern.

### B: `$bits` of a module parameter (39 cells) and U: untyped value forms (32 cells)

Axes: the parameter typed (`logic signed [7:0]`, `bit [3:0]`, `integer`,
`shortint`, `longint`, `byte`, `int unsigned`, a struct, an enum, an
unpacked array, `real`, `string`, a type parameter's type), untyped,
implicit ranged and signed, a width that depends on another parameter (W
overridden alone, both overridden), overridden typed and untyped; a header
and a body parameter, an interface; the call as the whole Rhs,
parenthesised, two assignments in one statement, `$bits(p) - 1`,
`{$bits(p)}`, `1 ? $bits(p) : 0`, a cast, a select argument, a generate-if,
a generate-for, a net declaration assignment, a process, a select Lhs; two
instances. U: 16 value forms of an untyped parameter, each as a parameter
and as a localparam.

| reading | cells |
|---|---|
| golden folds, the pass folds at golden's width | 27 (B 25, U 2) |
| golden folds at another width than slang's (the implementer's binary wrote slang's: a value golden holds otherwise) | 9 U forms and B c18: now abstain (the base's bytes) |
| golden folds at slang's width, the verified law abstains (gap of my fix) | 5 U forms: `A`, `8'd1 + 8'd2`, `{4'h1, 4'h2}`, `8'(A)`, `2.0 * 1.5` |
| golden folds, not reached (gap; the localparam the same) | c11 (generate-for), c13 (`{$bits(p)}`), c23 (net declaration assignment), c37 (select Lhs) |
| abstention of the implementer (golden the default's width) | c20 (= b06) |
| not this law | c21 (an interface's cont_assign the base does not write), c25 (`$bits(p[3:0])`), c28 (`string`, a fullname difference of the base) |
| base right, unchanged | c12, c24, c31, c32, c35 and the 7 equal U localparams |

### K: the kind of a conditional parameter value (33 cells)

Axes: `integer`, `int`, untyped, `logic [7:0]`, `bit [7:0]`, `int unsigned`,
`signed [7:0]`; header parameter, body localparam, generate-block localparam,
package localparam, its import, a top localparam; the condition true and
false, an override that switches the arm, an override of the value, two
instances with different arms; arms a literal, a sized literal, a call, a
parameter, a subtraction, an addition, a multiplication, a division, a
shift, `'x` unselected; nested conditionals; a conditional inside an
addition (left and right) and inside a multiplication.

| reading | cells |
|---|---|
| golden INT where the base wrote UINT, the pass right | 17 (the implementer's 15, k18 and k32 by § condArmNested845v) |
| base right, unchanged | 13 |
| gap: a package conditional's import copy and its read (k30, k10: the package's own value moves toward golden) | 2 |
| not this law: `N / 2` (foldSigned9 leaves `/` out on purpose) | k27 |

### Cells right before and wrong after: 0. Cells that die: 0. Objects the verified binary writes that golden lacks or holds otherwise, by place, reached part: 0 on every cell of the pass, of my grids, of the master's cells and of the moved neighbours (the elaborated views of q29, q47 and p10 hold one unreached port copy each in the weaklyReferenced tail, as on the implementer's binary).

## 6. My fixes

- patDefaultPortDecl845v (rejected and cut with the law it fixed, section 14; was `R11V845_PATDECL_OFF`): the law
  folds only when the unpacked dimensions are the port declarator's
  (`internalSymbol`'s declared dimension syntax), counted off the
  canonical type; a typedef of the array (q26, q61, q59) or of an inner
  dimension (q67) keeps the pattern, as golden. Pairs q02_v1 / q26_tdarray,
  q01_v0 / q61_tdarray_v0.
- patDefaultElemForms845v (rejected and cut, section 14; was `R11V845_PATFORMS_OFF`): the element is the
  declared type under every declarator dimension, `logic` or `reg`, scalar
  or one packed range; wider than 64 bits it is `<w>'b<bits>` BIN with const
  type 3. Pairs q17_2d / q67_tdinner_2d, q62_ansi_reg / q41_bit, q23_scalar /
  q66_scalar_bit, q14_w65 / q13_w64. Converts q14, q17, q22, q23, q51 to
  q58, q62 to q64; q65 moves (its rest is the base's element net name).
- § bitsUntypedLitOnly845v (`R11V845_BITSUNTYPED_OFF`, ExprEmit): an
  untyped parameter folds only when its value is a decimal literal, a sized
  unsigned literal or a real literal. Pair u_lit_p / u_mul_p.
- § condArmNested845v (`R11V845_CONDNEST_OFF`, ParamEmit `foldSigned9`):
  a conditional operand takes the kind of the arm it selects. Pair
  k18_inside_add / k31_inside_add_uint (and k32 the right operand).

Switches: with `R11V845_OFF=1` the verified binary writes the implementer's
bytes on 234 cells, both views (468 SAME); with the three law switches set
(my fixes stand under them) the base's bytes (468 SAME); with
`R11U845_OFF=1 R11V845_OFF=1` the base's bytes on all 4211 cells of the
neighbour set below, both views (8422 SAME).

## 7. Refactor and neighbours

Neighbour set: every probe directory, tests/probe and tools/probe, of the
passes whose laws stand in the touched functions (the `$bits` keep test
and srlgBitsFoldArg of ExprEmit; the kind rules, foldSigned9 and
condSelectedArm845's neighbours of ParamEmit; emitInstance's pattern fold
and hcConstFolds809 of ModuleEmit): passes 97, 124, 133, 145, 158, 184,
188, 193, 197, 242, 264, 422, 475, 522, 557, 630, 682, 752, 804, 809, 837,
841, 842 (r10, r11u, v11u directories), plus this pass's and the master's
cells: 4211 cells. Base against verified, byte for byte, both views:
4079 cells SAME in both; moved outside this pass's own cells: 6 tools/probe
cells (r11u242 T/t03, v11u242 X/x21, x25, x26, v11u837 SG/bits_p, v11u842
R/r01_integer_tern_sub) and y01, y04; every one toward golden (t03 142 to
110, x2* 62 to 46, bits_p converts, r01 12 to 8), nothing past golden by
place. No tests/probe neighbour moved. Exit status: equal on the three
binaries everywhere (v11u188 H/h09 and Q/q06 exit 3: slang rejects them;
v11u841 C/c24_udp_array exits 4, as on the base).

## 8. Batch rows (r843.rows.txt) and the rows left

The five nearest rows whose source holds a `$bits`, a conditional
parameter value or a `'{default:...}` (the pass leaves their bytes):

- Icarus/ivltests/param_tern.v: a range bound `[PARM16:0]` with `PARM16 = PARM08 << 1`: golden size 33, ours 64; a shift's size, not one of the three rules.
- Icarus/ivltests/pr860.v: `AFTER_DC_WIDTH = M`, `M = (!ABS) ? 7 : WIDTH_IN`: golden size 64, ours 32: the SIZE of a conditional value (law 2 decides its kind only): law 2's family at a field it does not write.
- Icarus/ivltests/param_vec2.v: a typed vector parameter's sized literal `2'b00` in a 3-bit parameter: golden size 2, ours 3; the `$bits` calls stand in processes and are equal.
- Verilator/t_math_width.v: `A_W4 = 4'hF`'s param_assign: golden `15` UINT, ours `'b1` BIN: a literal's text; not the three rules.
- Verilator/t_inst_dff.v: `RESET = {WIDTH{1'b0}}` overridden: golden `'b0` size -1, ours size 32 with a typespec: a replication's size.

Rows left:

- issue_1705 (Surelog bug, below).
- sv_elab_issues/issue_196: `1.0*N` arguments of `$ln` fold to REAL constants in golden, and generate-for scopes holding only `$info`: pass 846's.
- yosys_issues/issue_3618: `assign o = to_int(narrow(X))`: golden keeps the elaborated cont_assign as the definition's (a func_call with a ref_typespec), ours folds it: the reduce of a cont_assign whose Rhs is a user call of a call (no minimal pair built).
- slang_issues/issue_1782: macro-written param_assigns and locations: many kinds (no minimal pair built).
- yosys_issues/issue_50: a `log2(...)` param_assign Rhs and dozens more (no minimal pair built).

## 9. Surelog bug confirmed (issue_1705)

tools/probe/v11u845repro/cases/S1705: a constant function

    function [7:0] f(input [7:0] value);
      reg signed [2:0] tmp1, tmp2;
      begin
        {tmp1, tmp2} = {value[2:0], value[6:4]};
        f[7:4] = tmp1;
        f[3:0] = tmp2;
      end
    endfunction
    localparam [7:0] res = f(8'h5a);

golden's elaborated `param_assign` Rhs is `\_struct_var: , line:10:26`
with no parent and a ref_typespec to `reg signed [2:0]`'s logic_typespec
(a_concat_lhs; the same with unsigned temporaries, c_concat_unsigned).
With the concatenation Lhs replaced by two assignments (b_separate_lhs,
d_separate_unsigned) golden writes `\_constant` `8'b`, vpiSize 8, `BIN:`
with NO digits. slang (and ours) evaluates 8'h2d (8'b00101101) and
8'h25 unsigned. IEEE 1800-2017 13.4.3 (a constant function call is
evaluated at elaboration and its value is the return value), 11.4.12
(a concatenation as the target of an assignment) and 11.5.1 (a part
select of the function's return variable as an assignment target) decide
it: both golden outputs are wrong. Not a target, nothing filed.

## 10. Residues

1. q24, q60 (`[1:0][3:0]` elements) and q28 (a keyed member), p08
   (positional members): golden's pattern values by rules not modelled.
2. U: 14 untyped value forms (Surelog's own widths), c18.
3. c11, c13, c23, c37 and the implementer's b09, b13, b20, b25: `$bits`
   places the fold does not reach (the localparam the same).
4. t01 (the range bound), k10, k30 (a package conditional's reads).
5. The implementer's b06/c20 (an overridden untyped parameter).

## 11. Gate

Prediction (written before the gate): probe: fresh 142 (the implementer's
23 and my 119), no other mover; surelog: no mover; uhdm2rtlil: 4
CONVERSION lines, slang_issues/issue_1759 and sv_tests/parameter_range in
default and testflags; content moves without a verdict change on
sv_elab_issues/issue_38 and port_default_pattern_unpacked_array (both
modes); svtests: no mover. Every stage `regressions=0`.

Result (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the frozen verified binary, through the sweep lock): exit 0.

| stage | regressions= line |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=142 only-committed=0 (all 142 EQUAL equal) |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 (EQUAL=1952; the one TIMEOUT, uvm_tb_build_ss_tb, is TIMEOUT in the baseline and the control) |

CONVERSION lines: slang_issues/issue_1759_compat_vcs_allow_default_0_in
default and testflags, sv_tests/parameter_range default and testflags.
The movers are the prediction, row for row. No SLANG_CRASH row.

## 12. Content scan

`scripts/content_scan.sh` of the gate against the control of the head
(base844), comparator strictcmp built against UHDM v2.3: 73899 pairs with
different bytes, 73745 STRICT_EQUAL, 142 ONLY_SWEEP (the fresh probe
cases), 2 RAW_STRICT_EQUAL (probe r11u123canon arms/t07 and sv-tests tnoc,
the known two), 10 NOT_EQUAL:

| row | reading against its own golden |
|---|---|
| uhdm2rtlil slang_issues/issue_1759, both modes | a gate CONVERSION |
| uhdm2rtlil sv_tests/parameter_range, both modes | a gate CONVERSION |
| uhdm2rtlil sv_elab_issues/issue_38, both modes | open: 168 to 164 (default), 118 to 114 (testflags) dump lines from golden; every changed line golden's (the value's UINT to INT, const type 9 to 7); by place nothing past golden; left: the range bound (t01) |
| uhdm2rtlil port_default_pattern_unpacked_array, both modes | open: by place onlyG 8 to 4, onlyO 17 to 1, nothing past golden, nothing golden has removed (section 2) |
| surelog Earlgrey_f49474bc, both modes | open (read from the gate's and the control's databases, not exported again; a dump of the 684 MB database is not kept): 41 object keys (idlist23) differ between the control and the gate in each mode, all 41 toward golden, none past golden or golden's count; on those keys golden-only 9 to 0, ours-only 196 to 151 (default) and 185 to 140 (testflags). They are the `'{default: ...}` actuals of `data_i` ports (lines 172, 268, 319, 362, 722, 807, 868, 875: the operation, tagged_pattern, string_typespec `default` and constant become golden's constant at the port) and a cont_assign at 17216 and a bit_select at 36227 |

No Ibex or Tnoc row moved in content (Tnoc reads RAW_STRICT_EQUAL as in
every scan). Rows whose bytes moved while their verdict stayed not equal,
for the downstream stage: uhdm2rtlil sv_elab_issues/issue_38 and
port_default_pattern_unpacked_array (both modes).

## 13. Round 2: the landing gate's downstream verdict (port_default_pattern_unpacked_array)

The landing gate read uhdm2rtlil port_default_pattern_unpacked_array
IDENTICAL -> EQUIVALENT: from our database the plugin connected `G.u3`'s
`data_i` to 8'b11111111 (with `uhdm_port_resized "data_i:8"`) where
golden's gives 32'h3C3C3C3C. The cause is older than the pass: in the
DEFINITION view, the actual of a ref_module port inside a generate block
was a `ref_obj` NAMED by the actual's source text (`'{default: 8'h3C}`),
in the base as well. Once patDefaultElemFold845 (cut in round 3) made the elaborated
actual golden's folded constant, the plugin took the pattern from the
definition view, where ours was wrong.

### Is the rule written twice?

In golden it is ONE rule: the definition view's actual of a ref_module
port is the actual's expression tree, the same tree outside and inside a
generate block (for, if, case, if nested in for), with the inside's
references named through the formal and unbound (measured: the golden
high conns of every kind below, normalised for the instance path and the
columns, are identical between the site outside a generate block and the
for-generate site; the one difference is that a reference inside a
streaming concatenation is bound to its net outside and unbound inside).

In the exporter it is written TWICE. Outside a generate block the
ref_module stub's port loop (ModuleEmit.cpp, the definition phase of
emitModuleDef) compiles slang's bound Expression with `emitExpr`; inside
a generate block the definition view is written from the block's SYNTAX
(the generate-block walk that builds the gen_scope's ref_module stubs),
whose connection loop has an arm per kind (literal, concatenation,
operator, conditional, system call, selects, hier paths, replication and
cast) and a final `else` that names a ref_obj after the text. The
generate site cannot call `emitExpr` (there is no bound expression for the
definition view of a generate block, and the rule there is unbound
references named through the formal); its shared function is
`emitSyntaxExpr`, which its own replication and cast arm already call with
the formal-doubled reference prefix, and which already builds golden's
tree for an assignment pattern (operation 75, tagged_patterns over
string_typespecs named by the key, the ref_typespec named through the
formal), a streaming concatenation, an inside expression and a
parenthesized actual. The fix makes the final `else` call that function
for those four kinds: no second copy of the rule.

### The grid (scratch cells generated, kept under tests/probe and tools/probe v11u845repro/cases/G)

16 kinds of actual (cases/G) at 5 sites (outside a generate block, for,
if, case, if nested in for) and 13 more kinds (H) at 3 sites; one
`sub u (.<port>(<actual>));` per cell, both views. The definition view's
high conn, ours against golden, on the base and round 1:

| kind | outside | inside a generate block, before | after |
|---|---|---|---|
| literal, reference, operation, concatenation, conditional, system call, member select, call, string | golden's | golden's (an arm of its own) | unchanged |
| `'{default: v}` on an unpacked or a packed port, `'{default: '0}` | golden's | text-named ref_obj | golden's (pdef, pbpk, pdz: STRICT_EQUAL both views) |
| positional `'{a, b, c, d}`, of references, nested `'{'{..}, '{..}}`, `'{default: x}`, struct `'{f: x, g: y}`, `'{x, y}`, `'{default: 0}` | golden's | text-named ref_obj | golden's (the cells stay not equal at elaborated-view residues of their own: golden folds a positional pattern to `8'd108`, a struct pattern's typespec, a reference's full name) |
| streaming `{<<{x}}`, `{<<8{x}}`, `{>>{..}}` | golden's | text-named ref_obj | golden's (STRICT_EQUAL both views) |
| `x inside {..}` | golden's | text-named ref_obj | golden's (STRICT_EQUAL both views) |
| `(x)` | golden's | text-named ref_obj | golden's (the default view keeps an elaborated-view residue: the reference bound where golden's is not) |
| typed pattern `T'{..}` | golden's | text-named ref_obj | ABSTAINS (golden: a cast operation 67 over the pattern, an unsupported_typespec the syntax emitter does not build) |
| index key `'{0: v, default: w}` | golden's | text-named ref_obj | ABSTAINS (golden names the tagged_pattern by the key over an integer_typespec; the syntax emitter writes the member form, 3 objects past golden on the first build) |
| replicated pattern `'{4{v}}` | golden's | text-named ref_obj | unchanged (the syntax emitter builds no tree; golden operation 76) |
| package-scoped name `pk::V` | | text-named ref_obj | unchanged (golden the folded constant; the syntax emitter a bound reference: restricted out on the second build, r11u752repro Q/q24_genportact) |

Grid G+H, verified2 against round 1: 0 objects past golden by place, 0
cells right before and wrong after, 0 deaths; 20 cells convert to
STRICT_EQUAL in both views, 20 more move toward golden; every cell outside
a generate block keeps its bytes (the two forms neither tool or only slang
rejects, `(x:y:x)` and `'{x + y, default: 0}`, give no comparison).

### The law

§ defGenConnSyntaxActual845v (ModuleEmit.cpp, the final `else` of the
generate-block connection loop; `R11V845_GENCONNSYN_OFF`): an assignment
pattern, a streaming concatenation, an inside expression or a
parenthesized actual is built by `emitSyntaxExpr` with the reference
prefix `<block>.<instance>.<formal>`; a typed pattern or an item keyed by
neither `default` nor a member name, anywhere in the actual, abstains; a
kind the function does not build keeps the base's ref_obj. Cases: 27 under
tests/probe/v11u845repro/cases/G (STRICT_EQUAL both views, LAW file), 14
under tools/probe/v11u845repro/cases/G; clauses in CLAUSES.

Switch identity (1401 cells, both views: the 313 probe and uhdm2rtlil
sources with a generate block and a pattern, streaming, inside or
parenthesized actual, the 119 grid cells, 1000 of the round-1 neighbours):
with `R11V845_GENCONNSYN_OFF` the binary gives round 1's bytes on 2802 of
2802 runs; with every switch of the pass off, the base's on 2802 of 2802.
Moved neighbours (all read against golden, by place, both views): r11u845
PA/p10_genfor, v11u845 Q/q29_genif and Q/q47_genfor, r11u680 PD/p14_genfor,
v11u752 D/d12_ansi_struct_pkg, v11u416 VD/vd07_streaming convert to
STRICT_EQUAL; v11u623 P/p17_port_conn_pattern to STRICT_NOTEQUAL (onlyG 9
to 0); r11u433 UC/uc08, r10vrgg16 cells/v10, r10earl112 g2_carrier112,
r10vearl109 vC_carr109, r10vearl117 va3_scope117 move toward golden; none
past golden.

### The row and the netlists

port_default_pattern_unpacked_array: STRICT_EQUAL in both modes (key
distance 5/1 to 1/1; the remaining pair is the id listing's, the strict
comparator reads every field equal). The single-test netlist comparison of
the landing gate (plugin and Yosys of the main checkout, the downstream
lane's command line `-DSYNTHESIS= --filterprotected dut.sv --single-unit
--nobuiltin`, run.ys of the gate): the gate's database is round 1's byte
for byte and gives back the gate's ours_nohier.il; verified2's database
gives a nohier.il BYTE-IDENTICAL to golden's, and the harness's canonical
comparison reads nohier, il and synth the same: IDENTICAL again (no
`uhdm_port_resized`). sv_elab_issues/issue_38 (the other uhdm2rtlil row
the pattern laws move): verified2's database equals round 1's, its
nohier.il is byte-identical to golden's, nohier, il and synth the same:
IDENTICAL, as in the base. Earlgrey_f49474bc: not run (the NEVER list).

## 14. Round 3: the three pattern-fold laws are cut

The master's landing check of round 2 found my residue cells G/ptyp_gf and
G/ptyp_gi FURTHER from golden than the base at the elaborated instance:
golden and the base keep the cast operation (67) over the pattern (75) of
`arr_t'{default: 8'h5}`, the fold wrote `8'd255` (7 objects golden has
removed, 1 past golden). More basic: what the fold reproduced is a wrong
value. `.data_i('{default: 8'h3C})` at `input logic [7:0] data_i [4]` is
four elements 8'h3C (IEEE 1800-2017 10.9.1); golden's elaborated actual
is one constant `8'd255`. results/README.md lists
port_default_pattern_unpacked_array for exactly that cause among the tests
whose cause is Surelog's, and the rule there stands: the exporter does not
copy a wrong value. So patDefaultElemFold845 (the implementer's),
patDefaultPortDecl845v and patDefaultElemForms845v (my two fixes of it)
are REJECTED and removed from the sources (code, switches
`R11U845_PATDEFELEM_OFF`, `R11V845_PATDECL_OFF`, `R11V845_PATFORMS_OFF`,
trace names); a comment at the site records the rejection. The elaborated
actual of a `'{default: v}` port connection is the base's again (the
pattern: the right value).

Golden's fold of a default pattern at a port: Surelog's fault, not copied.
The cells that show it and its boundaries are evidence, not gate cases:
tools/probe/r11u845repro/cases/PA (p01 to p12) and
tools/probe/v11u845repro/cases/Q (all 71 Q cells; the 50 that read equal
only with the fold left tests/probe), with G/ptyp_gf, G/ptyp_gi, and
G/pdef_* and H/pdz_* (the generate-site cells that read equal only with
the fold; § defGenConnSyntaxActual845v still writes their definition-view
actual as golden's). Their CLAUSES rows are gone.

What remains of the pass: § bitsParamElabFolds845 (`R11U845_BITSPARAM_OFF`,
untouched) with my § bitsUntypedLitOnly845v
(`R11V845_BITSUNTYPED_OFF`); § condArmValueKind845
(`R11U845_CONDARMKIND_OFF`) with my § condArmNested845v
(`R11V845_CONDNEST_OFF`); the refactor to EmitHelpers.h; and
§ defGenConnSyntaxActual845v (`R11V845_GENCONNSYN_OFF`, section 13),
which is structure, not a value, and stands alone: of its 27 gate cases
19 read STRICT_EQUAL in both views without the fold (pbpk, strm, ins,
sl8, srr at every site, and their outside-a-generate partners); the 8 that
needed the fold in the elaborated view (pdef at 5 sites, pdz at 3) moved
to the evidence.

Measured on verified3 (the build of this tree), base = the head's build:

- Every cell of the pass that holds a default pattern at a port (the 71
  Q cells and the 12 PA cells, both views): 80 of 83 give the BASE's bytes;
  the 3 others (p10_genfor, q29_genif, q47_genfor: an instance under a
  generate block) differ from the base only in the definition view's
  actual (§ defGenConnSyntaxActual845v); their elaborated actual is the
  base's pattern.
- By place (placed.py) on all 83 and on the 119 G/H cells, both views:
  added_past_golden 0, removed_golden_has 0 on every cell; no run dies
  (the 6 runs without a database are `(x:y:x)` and `'{x + y, default: 0}`,
  which slang rejects with the base as well).
- 1401 neighbour cells, both views: with every switch of the pass off the
  base's bytes on 2802 of 2802 runs. 21 moved cells outside the grids,
  read against golden: 0 past golden, 0 removed that golden has; BP
  b03/b04, D/d12, VD/vd07 STRICT_EQUAL; the rest move toward golden or
  keep golden's distance.
- Rows: sv_tests/parameter_range converts in both modes (1/3 to 0/0).
  slang_issues/issue_1759_compat_vcs_allow_default_0_in does NOT convert
  any more: its one difference is `.data('{default:'0})` at
  `input logic [31:0] data [3:0]`, which golden folds to one `32'd0` (the
  same Surelog fault; the zero default only hides the wrong shape); it
  reads the base's bytes. port_default_pattern_unpacked_array: not equal
  (key distance 4/16 to 4/20, by place onlyG 8 to 4 and onlyO 17 to 16,
  nothing past golden or removed: the definition view's actual of `G.u3` is
  golden's; the elaborated actuals keep the pattern where golden writes
  the wrong constant). issue_38: moved (the conditional kind), not equal.
- Downstream, single test (plugin and Yosys of the main checkout, the
  downstream lane's command line): port_default_pattern_unpacked_array
  nohier.il byte-identical to golden's (back845/golden_nohier.il), and
  nohier, il and synth byte-identical to round 2's (which the harness's
  canonical comparison read IDENTICAL to golden's): IDENTICAL, no
  `uhdm_port_resized`. issue_38: the same, IDENTICAL as in the base.

Gate of verified3 (probe, surelog, uhdm2rtlil, svtests; the downstream
stage is the master's): exit 0.

| stage | line |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=103 (the 111 gate cases of the pass less the 8 G cases moved to the evidence) |
| surelog | regressions=0 conversions=0 changes=0 |
| uhdm2rtlil | regressions=0 conversions=2: sv_tests/parameter_range, both modes |
| svtests | regressions=0 conversions=0 changes=0 (TIMEOUT 1, as in the baseline) |

Against round 2, slang_issues/issue_1759 and
port_default_pattern_unpacked_array no longer convert: both were equal
only with golden's wrong fold.

Content scan against the base's control sweep: 111 rows moved (103
ONLY_SWEEP, the new probe cases; 8 NOT_EQUAL, every one read against
golden). port_default_pattern_unpacked_array, parameter_range and issue_38
in both modes are described above. surelog Earlgrey_f49474bc, both modes:
the object keys of the gate's and the control's databases are identical
(8619911 each, read from the two databases, not exported again); the
value strict comparison reads first moved
`GenByteMask = (GenRem > 0) ? (2**(GenRem/8)-1) : {IfBytes{1'b1}}`
(keymgr_kmac_if.sv:113) from UINT:15 const type 9 to INT:15 const type 7,
which is golden's (§ condArmValueKind845: the selected arm's kind). The
two masks above it (lines 111, 112, the replication arm) read 255 UINT
where golden writes 8'b11111111, in the base as well: open, not this pass.

## Landing check (master, land-change 1a)

The third verified patch applied on the head with pass 847 below it:
the merge was clean, `src/ExprEmit.cpp` and `src/ParamEmit.cpp` read
as in the verifier's tree, and `src/EmitHelpers.h` and
`src/ModuleEmit.cpp` hold the passes landed since the verifier's base
as well. The tree's build is the landing binary. Base binary: the
build of the tree with pass 847.

The second verified patch did not pass this check. Its fold of a
default pattern at a port wrote `constant 8'd255` at the elaborated
instance where golden and the base keep the cast over the pattern
(G/ptyp_gf, G/ptyp_gi: further from golden, seven golden objects
removed), and at an unpacked array port it wrote golden's all-ones
value for `'{default: 8'h3C}`, which contradicts IEEE 1800-2017 10.9.1.
Section 14 is the answer: the three pattern-fold laws are cut. The
numbers below are those of the third patch.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): every one keeps the base's bytes in both views, and
  so do the landing cells of the three landings before this one.
- The master's cells (`landing/z01` to `z04`, written before the
  implementer's report was read). z01 (package localparams folded from
  operations, a conditional and a function call) moves toward golden,
  282 -> 272 dump lines in the definition view and 284 -> 274
  elaborated, with the same object keys by place. z04 (integer
  parameters with conditional defaults and function calls) moves
  104 -> 96 and 114 -> 106, nothing added by place. z02 (struct and
  array patterns in localparams) and z03 (`$bits` of a type parameter
  and of a struct) keep the base's bytes. None is equal.
- The pass's own 272 cells, in both views and again as one compilation
  unit. Of the 103 gate cases 66 go from a structural difference to
  STRICT_EQUAL and 37 were equal and keep their bytes. One residue cell
  reads more dump lines than on the base (BP/b15_two_inst, elaborated
  view, 38 -> 45): by place it moves toward golden (golden-only 2 -> 1,
  ours-only 2 -> 1). Twelve cells hold a reached key above the base's
  count (the actual of an instance port under a generate block): by
  place every one moves toward golden and none holds an object past
  golden (G/ins and G/pbpk and G/sl8 golden-only 4 -> 0 and ours-only
  1 -> 0, G/pdef 5 -> 1 and 5 -> 4, PA/p10_genfor 7 -> 3 and 13 -> 12).
- Every `dut.sv` under `tools/probe` on the landing binary, in both
  views: no run ends by a signal or an exception that the base's run
  does not end by.

### The landing gate

One gate for this pass and pass 847 below it, on the landing binary,
all five stages, exit 0:

    probe       regressions=0 conversions=7 changes=3 only-fresh=285 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=10 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: the 103 fresh probe cases and the two uhdm2rtlil
conversions (sv_tests parameter_range, both modes). The other movers are
pass 847's. Content scan against the control sweep of the head: beside
the fresh cases, eight rows of this pass moved content, the ones the
verifier's scan named (port_default_pattern_unpacked_array,
parameter_range and issue_38 in both modes, Earlgrey_f49474bc in both
modes), each read against its golden in section 14. Eight sv-tests rows
differ by path only, as in every scan. No row reads SLANG_CRASH.
