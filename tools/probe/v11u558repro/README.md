# v11u558repro — adversarial verification of pass 558 (the non-ANSI port with an explicit name, as Surelog v1.92 writes it)

Matrix: slang v12.2, Surelog / UHDM v1.92, uhdm2rtlil v0.71. Base: the slot
base holding passes 556 and 557 (the implementer worked one commit earlier;
the patch applied with `git apply -3` without a conflict, `src/ModuleEmit.cpp`
cleanly).  Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Verdict: ACCEPT-WITH-FIX

No pristine-right, patched-wrong cell was found on 55 cases (the implementer's
23 and 32 new attack cases on legal SystemVerilog).  Every number of the
implementer's grid reproduces on a binary built here.  One defect of scope is
fixed: the three laws also fired in an INTERFACE, which Surelog does not
compile that way (below, § portExprModuleOnly558).  The README of r11u558 said
"the interface definition writer is untouched"; on the implementer's binary
it was not (a17, a33, a34 change bytes).

## The fix: § portExprModuleOnly558 (`R11V558_IFACE_OFF`)

Surelog's interface branch of `collectObjects_` (CompileModule.cpp:1506-1511)
compiles `Port_declaration` only; it has no `paPort` case (the module branch
has, :968-990).  So an interface's explicitly named header port `.a(b)` is
never created: no port references `b`, `setDirectionAndType`'s `referenced`
stays false, `b` is pushed as a port (the golden of a17 lists exactly one
port, `b`), and no select LowConn is written.  The rule the three laws
transcribe is a module rule.  `law558Scope` makes all three abstain in an
interface body (`explicitPortKept558`, `explicitPortTyped558`,
`explicitPortRef558`, and the operand collection of `emitPortExprPort`).
With the fix the interface cases write the pristine bytes again; they were
NOT_EQUAL before the pass and stay NOT_EQUAL (the explicit port that Surelog
drops is a pre-existing residue, not this pass's rule).  No corpus file holds
an interface with an explicitly named header port (`drivers/predict.py` of
r11u558 over every corpus tree, fence-filtered), so the fix moves no gate row.

## Reproduction (binary built here, `drivers/cell.sh`)

| check | result |
|---|---|
| implementer grid, 23 cases | 19 NOT_EQUAL -> STRICT_EQUAL, 4 residues (g12, g17, g21, g22), as claimed |
| `R11U558_OFF=1` on 55 cases | byte-identical to the pristine binary on every case |
| `R11V558_IFACE_OFF=1` on 55 cases | byte-identical to the implementer's patch on every case |
| verified vs implementer bytes | identical on every case but the three holding an interface |

## Attack grid (pristine / patched; EQ = uhdm-cmp equal and STRICT_EQUAL)

Every case was NOT_EQUAL on the pristine binary (v1.92 moved every
explicit-port shape), so no cell can be pristine-right.

| case | axis | pristine | verified | laws (switch off breaks it) |
|---|---|---|---|---|
| a02_asc_range_top | ascending range `out[0:3]` of `[0:7]` | NE | EQ | all three |
| a04_zero_zero_inst | `[0:0]` select, instantiated | NE | EQ | all three |
| a07_plain_then_ref_inst | plain port `b` before `.a(b)` | NE | EQ | TsBare |
| a08_one_decl_two_sig_concat_top | `input [1:0] b, c;` under one concat | NE | EQ | RefNotPort, TsBare |
| a12_two_inst_positional | two instances, positional and named | NE | EQ | all three |
| a13_generate_inst | instance in a generate loop | NE | EQ | all three |
| a14_dotstar_inst | `.*` connection | NE | EQ | all three |
| a15_inout_psel_top | two inout selects of one bus | NE | EQ | all three |
| a19_var_bare_after_sel_top | select port before the bare one | NE | EQ | all three |
| a23_concat_two_sel_inst | concat of two selects of one name | NE | EQ | all three |
| a25_twice_inst_bare | bare + bit select of one name, two instances | NE | EQ | all three |
| a30_escaped_names_inst | escaped identifiers | NE | EQ | all three |
| a31_two_decls_order_top | declarations in reverse concat order | NE | EQ | RefNotPort, TsBare |

## Residues (both NOT_EQUAL; first differing object, LHS golden)

* a01 / a03 / a22 (`b[2'd1:0]`, `out[4'd3:0]`, `out['h3:0]`) and a20
  (`out[K]`, a parameter): the select law abstains on a non-decimal bound;
  head `part_select` / `bit_select` (golden) vs `ref_obj` (ours).
* a05 (`.b(a), .a(b)`), a21, a26 (`.a(a), .b(c)`), a28 (`.a(a[1:0])`): a
  port named like a declaration; head `module_inst` (net count), the
  collectNetOrder residue of g12/g17.  In a05 Surelog's full-match walk
  types port `b` with the LAST declaration that matched it (b's `[1:0]`).
* a06 (`.a(b), b`), a27 (`.a()`): net order / empty explicit port; head
  `logic_net`.
* a09 (`output reg`), a10 (`input wire signed`): golden gives the minted net
  of the untyped port the declared net kind (`vpiNetType` 48 / 1,
  CompileHelper.cpp:1793-1794); ours none.  Head moved from `ref_typespec`
  to this.
* a11 (typedef), a32 (struct): the def net of the referenced name lacks its
  `ref_typespec` and `vpiNetType`, and the elaborated one is a `logic_var`
  where golden has a `logic_net`; head unchanged by the pass.
* a16 (unpacked `b [2]`): elaborated net named `b` in golden, `a` ours.
* a17, a33, a34 (interfaces): Surelog drops the explicit port (above).
* a18 (program): Surelog v1.92 rejects the non-ANSI program body (syntax
  error); out of scope.

## Gate (one full `tests/sweep.sh` on the verified binary, md5 213d73d4b0d648163a2d2f82954b0cd9; exit 0)

The committed baselines are those before pass 556, so the gate also shows
pass 556's movers (71 probe conversions, 2 probe changes, 47 new cases) and
sv-tests rows that the base already converts.

* probe: `regressions=0 conversions=88 changes=2 only-fresh=79`.  Pass 558:
  the 17 conversions the implementer named (r11u123canon e02 x2,
  r11u146repro e1 / p1 / p2 / p4 / p5, r11u153verify r01 / r04 / r05 / r06 /
  r07, v11u137repro c07, v11u146repro y1 / y3 / y5 / y6) and 32 new cases
  (19 of r11u558repro, 13 of this pass).  The other 71 conversions, the two
  changes and 47 new cases are pass 556's list.
* surelog: `regressions=0 conversions=8` (ExplicitPort,
  ExplicitPortExpressions, ExplictiPorts, PortExpr; both modes).
* uhdm2rtlil: `regressions=0 conversions=2` (lrm_header_port_expr, both modes).
* downstream: `regressions=0`.
* svtests: `regressions=0 conversions=25 changes=0`.  None is this pass's:
  all 25 rows (21 chapter-16 `*-uvm.sv`, four hdlconvertor_std2017) read
  EQUAL on the pristine binary of the base as well.

Switch-off identity: `R11U558_OFF=1`, and the three law switches set
together, write the pristine bytes on all 389 probe databases of the passes
146 / 153 / 123 / 137 / 558 and on the ten target rows (four Surelog tests and
lrm_header_port_expr, both modes).

No implementer number failed to reproduce.  The source lines the r11u558
README cites for `compilePortExpression` (CompileExpression.cpp:7842-7887)
are at :7905-7950 in the pinned tree; the code is the one described.
