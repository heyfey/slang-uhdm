# Pass 857, verifier: ACCEPT-WITH-FIX (§ splitPortWrittenSign857, § vlogVecKwIsTypeName857, § splitPortBodyInitNoInitial857, § gateDelayValueAsWritten857; fixes § gateStrengthNoDelay857v, § assignDelayValueAsWritten857v, § splitPortVarWrittenSign857v, § vlogVecSplitBodyNoNetType857v, § bareRealDelayNoUnderscore857v)

Base: the pushed head of the branch with the slang accept options in every
harness; the implementer's patch moved onto it with `git apply -3` (no
conflict). Every cell below was run on the base binary, the implementer's
binary moved onto the base and the verified binary, against Surelog v2.3's
golden, in both views, with the accept options (cell runner: a case
directory's `dut.sv`, or its `dut.v` alone as a Verilog-lexed case, as the
probe harness runs it). A cell is judged by the strict verdict and by its
object keys (kind, name, line:col, parent): keys only golden has, keys only
ours has, and keys of the verified database that neither golden nor the
base database has. Exit status 0 of our binary, of uhdm-dump and of both
comparators on every cell that slang accepts.

## Verdict per law

| law | verdict | mechanism, site | written twice? |
|---|---|---|---|
| § splitPortWrittenSign857 | ACCEPT, extended (§ splitPortVarWrittenSign857v) | the written `signed` of the declaration a typespec or net is built from; read in makeTypespec (after the r11u841v arm) and at the elaborated net's vpiSigned (emitInstance) | it was: the rule found the port declaration by a walk of its own, the fifth copy of one search (makeTypespec twice, mergedPortDeclTypeSyn9, portDeclAttrsOnPort836). Merged: one reader `nonAnsiPortDeclOf` (src/EmitHelpers.h) that every one of the five now calls; the body half is `hasBodyDecl`, which the initializer law reads too |
| § vlogVecKwIsTypeName857 | ACCEPT, extended (§ vlogVecSplitBodyNoNetType857v) | a Verilog-lexed `logic`/`bit` vector is a type name: keyword span in makeTypespec (the explicit-type range, before the signing arms), no definition net type (emitModuleDef, emitInterfaceDef) | no: the file's lexer mode is the exporter's one decision `verilogLexMode` (with r237vRootKwSv for `begin_keywords`), the one vlogEnumBaseKwSpan235 and svModeAllFiles188 read. The run-level decision of verilogKeywordSet844 (uhdm_main) tests the extension again by itself; it decides a reparse, not an object, and it agrees with verilogLexMode on every cell below (an `.sv` root with a `.v` include, a `.v` root with an `.sv` include, `begin_keywords "1800-2017"`, `--sverilog`, a `-v` library file) |
| § splitPortBodyInitNoInitial857 | ACCEPT | an initializer of the body re-declaration gives no synthesized initial (emitInstance, the output-port initializer arm) | no: it reads `hasBodyDecl`, the same predicate as the sign law |
| § gateDelayValueAsWritten857 | ACCEPT-WITH-FIX (§ gateStrengthNoDelay857v, § bareRealDelayNoUnderscore857v), extended to the second builder (§ assignDelayValueAsWritten857v) | buildDelay of emitGates | it was: golden writes one rule for a gate, a continuous assignment and a net declaration, the exporter has two builders (buildDelay for gates, emitAssignDelay for the other two) and the law stood in one. The REAL constant is now one function (`realDelayConst857`) both call; the parenthesised single value is read in both under the same predicate. A statement's delay control (emitDelayControl) is equal on the base for every form |

## Breaks found and fixed

1. **A gate with a drive strength** (`not (strong0, strong1) #(1.5) n0 (y, a);`):
   golden writes no delay at all for such a gate, whatever the form. The base
   wrote none for a real value (its integral reader failed) and was equal;
   the implementer's law added a REAL constant golden lacks (cells G g19
   `#(1.5)`, g23 `#0.5`, g25 `#(1.5:2:3)`: STRICT_EQUAL on the base,
   CMP_FAIL with 1 or 4 new objects on the implementer's binary). Fix
   § gateStrengthNoDelay857v (`R11V857_GATESTRENGTH_OFF`, buildDelay): a gate
   written with a strength has no delay. It also converts the base's own
   integer forms (g21 `#(5)`, g22 `#5`, g24 `#(1:2:3)`). Pairs G p02/p01,
   p04/p03.
2. **The bare real delay's decompile kept the underscore**: golden
   `not #1.5_0` decompiles `#1.50` (the parenthesised `#(1.5_0)` keeps
   `1.5_0`, g12). Fix § bareRealDelayNoUnderscore857v
   (`R11V857_BAREUNDER_OFF`). Pair G g13/g12.

## Extensions (the same rule where golden shows it, own switches)

3. § assignDelayValueAsWritten857v (`R11V857_ASSIGNDLY_OFF`, emitAssignDelay
   and delayParamSym90): the gate law's rule at a continuous assignment and
   at a net declaration. Golden's table below. Converts T ca_pint, ca_preal,
   ca_ppar, ca_mtmr, ca_tworeal, nd_pint, nd_preal, nd_mtmr, nd_tworeal,
   T2 c01 (localparam, the opened rows' minimal source), c02 (an overridden
   parameter, two instances), c05, c09, c11, c15, c16, c17, c19 and the
   evidence cells r11u90repro grid/w7_dlyparen, r11u164repro DL/d13_param_paren,
   r11u152repro DV/d06_paren_real. `#(d)` is the first difference of 62 rows the
   accept options opened.
4. § splitPortVarWrittenSign857v (`R11V857_SPLITVAR_OFF`, makeVar's bit_var
   and logic_var arms): a split port whose body declaration is a variable
   (`logic`, `bit`) carries the body's written signing on the variable too
   (A a10/a10s, a15/a15s; the implementer's law left the var signed).
5. § vlogVecSplitBodyNoNetType857v (`R11V857_VLOGSPLIT_OFF`, emitModuleDef):
   a non-ANSI port whose body re-declaration is `logic [3:0] z;` in a
   Verilog-lexed file prints no net type either (W w28), where the port
   declaration's own `output logic [3:0] z;` keeps 36 (w25): the implementer's
   clause "a port keeps 36" holds for the port declaration's type only.

## Golden's table: kind of delay x site (T, T2, G; both views alike)

| delay | gate | continuous assignment | net declaration | statement |
|---|---|---|---|---|
| `#5` | `#5` constant (base equal) | equal | equal | equal |
| `#0.5` | `#0.5` UINT:0.5 (law) | equal (152) | equal | equal |
| `#(5)` | bare 5 at its span (law) | bare 5 at its span (fix 3) | same (fix 3) | equal |
| `#(1.5)` | REAL at its span (law) | REAL at its span (fix 3) | same (fix 3) | equal |
| `#(0)` | bare 0 (law) | bare 0 (fix 3) | - | - |
| `#(1,2)` | list (base equal) | equal | equal | illegal |
| `#(1.5,2)` | REAL in the list (law) | same (fix 3) | same (fix 3) | illegal |
| `#(1:2:3)` | min:typ:max (base equal) | equal | equal | equal |
| `#(0.5:1.5:2.5)` | REAL operands (law) | same (fix 3) | same (fix 3) | equal |
| `#d` | golden folds: `3`, size 32: residue T/g_par | ref_obj (r11u90, equal) | golden folds: residue nd_par | equal |
| `#(d)` | folds: residue T/g_ppar | ref_obj at the name's span (fix 3) | folds: residue nd_ppar | equal |
| `#(4'd5)`, `#('h5)` | the literal's own constant: residue g05, g06 | same: residue c10 | - | - |
| `#(d+1)`, `#(2+3)`, `#((5))`, `#(1ns)` | the expression: residue g14, g15, g07 | the expression: residue c04 | - | - |
| with a drive strength | no delay (fix 1) | Surelog aborts (below) | - | - |

So the rule "one parenthesised value that is no min:typ:max is the value's
own object at its own span" is golden's at every site that takes a delay3;
the laws write it for integer and real literals and (at a continuous
assignment) a parameter name; the other value forms keep the base's
min:typ:max wrapper (named above, 9 cells).

## Clause tables

The implementer's tables (tools/probe/r11u857repro/CLAUSES) are kept; this
pass's CLAUSES adds the fixes' pairs and the abstentions the verifier grid
found for the implementer's laws (gate: based, hex, time literal, expression,
nested parenthesis, parameter; vector type name: a parameter's type, a
function return type, a task local, a block local, a generate-for variable).

## The attack grid (axes and what all cells share)

- Split ports (A, 21 cells; 3 slang rejects, 1 Surelog failure): input,
  output, inout; port signed / body signed; `reg`, `wire`, `logic`, `bit`,
  `integer` bodies (`integer` re-declarations are slang errors); two
  declarators in one port declaration; body before port; a program (Surelog
  fails); a child module instantiated twice; a generate block reading the
  port; a function formal re-declared (`input [3:0] x; reg signed [3:0] x;`,
  the law does not reach it, equal on the base); a net declaration
  assignment; an unpacked body (slang rejects); a `.v` file.
- Vector type name (W, 24 cells; 1 slang reject): module scope, ANSI and
  non-ANSI ports, port declaration and body re-declaration, function return,
  task local, block local, struct member, typedef, parameter type, package
  variable, interface variable, generate-for, child module, unpacked array,
  initializer, two declarators, two packed dimensions, `bit` scalar and
  vector, procedural assignment; the file forms: `.sv` including `.v`,
  `.v` including `.sv`, `begin_keywords` 1800-2017 and 1364-2005 (slang
  rejects `logic` there), `--sverilog`, a `-v` library file (X x01, x02:
  run by hand with those options, x01 equal on both binaries, x02 converts).
- Initializer (N, 8 cells): signed vector, two ports, one port initialised
  in its port declaration beside one in its body, a child module twice, a
  parameter value, a generate block, `bit`, a `.v` file.
- Delays (T 38, T2 21, G 31 cells): the table above; two gate instances in
  one declaration, a gate inside a generate-for, a child module twice,
  `bufif1`, `nmos`, `and`, `pullup` (slang rejects its delay).
- Unvaried by the templates: one module header shape per grid, the names
  `a`, `y`, `z`, `o`, `d`; flipped where it matters (names `s`, `t`, `q`,
  `b`; parameters `d`, `P`, `PD`; localparam).

Coverage: of the cells where golden shows the laws' behaviour, the verified
binary reproduces it in all but the named residues. Cells right on the base
and wrong on the verified binary: 0 (3 on the implementer's binary, fixed).
Cells with an object neither golden nor the base has: 0 (3 cells on the
implementer's binary, the same 3 gates).

## Switch-off identity

On every cell of both passes (210 case directories, both views; 5 that
slang rejects write no database): with `R11U857_OFF=1` the verified binary
gives the base's bytes (410 of 410), with `R11V857_OFF=1` the implementer's
(410 of 410). The implementer's four switches set together give the base's
bytes on its own cells (126 of 126). The verified binary is byte-identical
whether built before or after the last comment edit.

## Neighbour cells (tools/probe of passes 90, 152, 164, 180, 191, 235, 237, 412, 836, 841, 844, 457 cells, both views)

830 cell-views byte for byte the base's; 22 cell-views Surelog fails (not
evidence); the rest are slang rejects (no database on either binary) or
move toward golden with no new object: r11u237repro VM/k12 (to
STRICT_EQUAL), v11u235repro vk/k13 (76 to 55 dump lines, keys 0/9 both),
r11u844repro firstparse b01, b02 (to STRICT_EQUAL), r11u90repro
grid/w7_dlyparen, r11u164repro DL/d13_param_paren, r11u152repro
DV/d06_paren_real, v11u152repro KD/d02_real_gate (to STRICT_EQUAL).

## The master's items

- (a) above, in the verdict table.
- (b) split port: all legal forms convert or stay equal; ARRSIGN (S s07,
  s12) is not a split port: golden writes vpiSigned on the element
  logic_typespec of a `reg signed [7:0] m [3:0]` array, ours not; another
  mechanism (the element typespec of an unpacked variable array). Typedef
  of a vector (k13): golden writes ref_var objects for the typedef'd
  variables and the keyword span on the typedef's logic_typespec; ours a
  logic_var; the law moves it nearer and stops there. `logic signed [3:0]`
  in a `.v` file is a Surelog syntax error: out of the claim.
- (c) the four svinterface constants are the base's: golden's elaborated
  copies of the part-select bounds at line 105 have the part_select as
  parent, ours (base and verified alike, ids 571 and 572) none.
- (d) the neighbour cells above.
- (e) the residues (the implementer's cells, first difference on the
  verified binary): IMPLNET impl01: golden's implicit net `b` at the gate
  terminal 5:19 (Surelog makes the gate's implicit nets first), ours at the
  continuous assignment 4:10 (slang's first use); impl02: golden makes no
  implicit net for `n3`, used only at a bufif1 input and a positional
  actual, ours one. Implicit nets are slang's (NetSymbol isImplicit in the
  scope), the exporter emits what the scope holds: pass 858's implicit
  nets of an unknown module's actuals are slang's too, the same source.
  GENNAME gen01: golden numbers the nested unnamed generate block genblk2,
  ours genblk1. PARAMTS par01: golden's localparam typespec an
  int_typespec at the localparam, ours the function's integer_typespec.
  REORD reord01: vpiReordered on ours only. udp delay d05, d06: golden
  writes the udp instance's REAL delay, ours none.
- (f) the opened rows: the content scan below.
- (g) in makeTypespec the vector-type-name span stands in the explicit-type
  range computation (after the r11u137 keyword-range arm), and the split
  port signing is an `else if` arm right after implicitPortSignFromDecl841v
  near the end; neither is at the start, where assertFormalKeywordTypeNoTs854
  stands.

## Surelog bugs (records, not filed)

- `assign (strong0, strong1) #5 y = a;` (T2 c07, c08): Surelog v2.3 ends
  with `std::out_of_range` (`vector::_M_range_check: __n (which is 0) >=
  this->size() (which is 0)`) while creating the UHDM model. LRM 1800-2017
  10.3.4: a continuous assignment may carry a drive strength and a delay.
- A gate written with a drive strength loses its delay (G g19 to g26):
  LRM 28.3 (gate declaration with drive_strength and delay3).

## Prediction of the gate (written before it runs)

- probe: no regression; the 39 cases of the implementer and the 113 of this
  directory fresh and equal; no conversion of a gated case expected.
- surelog: the implementer's 32 conversions; opened rows converting only
  where a parenthesised or real delay was the last difference (expected
  few: most opened rows also hold the unknown-module instance); no
  regression.
- uhdm2rtlil: no conversion, no regression.
- svtests: no conversion, no regression.

## The gate and the content scan

Gate on the verified binary (stages probe, surelog, uhdm2rtlil, svtests),
exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=152 (the
  implementer's 39 and this directory's 113), as predicted. Evidence
  census: runs=141430 deaths=4 (the four known cells of
  results/known_deaths.txt, the same as the control), 0 new.
- surelog: regressions=0 conversions=41. The implementer's 32 (as its
  report lists them). Nine more, none of them an opened row, all this
  verifier's fixes (switch runs on each row, default mode):
  drive_strength3, Unisim PULLDOWN, Unisim PULLUP (both modes) by
  gateStrengthNoDelay857v (a `buf (weak0,weak1) #(100,100)` and the like);
  Unisim PHASER_REF (both modes), Verilator t_delay by
  assignDelayValueAsWritten857v. The prediction named the implementer's 32
  and "few" more; it did not name these nine.
- uhdm2rtlil: regressions=0 conversions=0.
- svtests: regressions=0 conversions=0.

Content scan against the control sweep of the base: 74986 pairs differ in
bytes; 74692 STRICT_EQUAL, 2 RAW_STRICT_EQUAL, 152 ONLY_SWEEP (the new
probe cases), 136 NOT_EQUAL and 4 STRICT_NOTEQUAL. Of these 140, 41 are the
gate's conversions and 99 are open rows. Each open row was measured by
object keys against its golden, before and after (golden-only plus
ours-only). None moves away from golden, and none holds a key that neither
golden nor the control holds. Each group was attributed by switching one law
off on a sample, which gave back the control's bytes:

| law | open rows | key distance before | after |
|---|---|---|---|
| assignDelayValueAsWritten857v | 72 (36 Unisim cells, both modes) | 99344 | 47730 |
| splitPortBodyInitNoInitial857 | 8 (initval x3, zinit_error) | 278 | 214 |
| vlogVecKwIsTypeName857 | 18 (svinterface tb/wrapper x7, issue_00342 testbench, UnitElabExternNested) | 516 | 516 (spans and values only) |
| gateDelayValueAsWritten857 | 1 (Verilator t_udp) | 8 | 7 |

## Landing check (master, land-change 1a)

The verified patch applied on the head with passes 854 and 856 as
verified below it: the merge was clean, the pass's four directories
are the verifier's, and the step in the four sources is the
verifier's diff line for line. The landing binary is the build of
the three; the base binary is the build of the head.

§ gateStrengthNoDelay857v reproduces an absence: golden holds no
delay (and no strength) for a gate written with a drive strength,
where IEEE 1800-2017 28.3 gives the gate both. The exporter writes
what golden writes, as § caStrengthAndDelayDeclined88 does for a
continuous assignment with both. It is an object golden lacks, not
a value golden has wrong.

- 242 held-out cells of earlier landings: all keep the base's bytes
  in both views but one, which pass 854 moves.
- The master's cells (`landing/z01` to `z04`): z01 (split ports with
  `signed` in the direction's declaration, in the net's, in a
  variable's), z02 (a Verilog file with `logic` and `bit` vectors and
  a scalar `logic`) and z03 (split outputs with an initializer on the
  variable, beside an ANSI-style `output reg` with one) are
  STRICT_EQUAL in both views, from a structural difference (z03 was
  equal in the elaborated view). z04 (gates with `#(3)`, `#(1.5)`,
  two values, a min:typ:max in a list, a drive strength with a delay,
  net declarations with one and two delays, `assign #(7)`) is
  STRICT_EQUAL in both views, from a structural difference. In the
  elaborated view of z04 one key stands above the base's count and
  at golden's: the typespec of the net `wire #(2) w`, which the base
  did not write there. Its parent is the reference, where golden's
  is the net, as for every net's typespec in the definition view on
  the base.
- The pass's own 202 cells in both views: the 152 gate cases are
  STRICT_EQUAL (95 from a structural difference, 6 from a strict
  one, 51 keep their bytes; in the elaborated view 85, 6, 51 and 10
  that were equal with other bytes). Of the 50 residue cells none
  stands further from golden than on the base: 3 move toward it (G
  g01, T2 c03, W w27), one becomes equal. By object keys 52 cells
  are nearer (42 in the elaborated view), 149 the same, none further.
  X x02 (the `-v` library form) is not run by this harness.

### The landing gate

One gate for passes 854, 856 and 857, on the landing binary of the
three, all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=333 only-committed=0
    evidence    runs=143057 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=72 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: 41 of the surelog conversions and 152 of the fresh
probe cases. In both modes: Icarus drive_strength3.v and specify1.v,
Unisim PHASER_REF.v, PULLDOWN.v and PULLUP.v, dff_init.v,
svinterface1_ref.v and svinterface_at_top_ref.v of Yosys and of
YosysTestSuite, arch/common/shifter.v of YosysTestSuite, and of
YosysTests xilinx_srl/top.v, write_verilog_shift_shiftx/top.v,
verilog_lexer_interface_logic/top.v, issue_00342/top.v,
issue_01022/top.v and share_shr/top.v. In the default mode, of
Verilator: t_delay.v, t_gate_basic.v, t_initial_edge.v, t_table_fsm.v
and t_var_set_link.v. A row belongs to the pass whose verifier's gate
read it as this gate does. Content scan against the control sweep of
the head: beside the fresh cases 181 rows moved content. This pass's
are its 41 and 99 open rows that stay not equal and move toward
golden, as the verifier measured them: 72 Unisim rows (99344 -> 47730
object keys that differ), initval of uhdm2rtlil and sat/initval.v of
Yosys and YosysTestSuite, zinit_error/synth.v, the svinterface
testbenches and wrappers (spans only), issue_00342/testbench.v,
UnitElabExternNested and Verilator t_udp.v. No row reads SLANG_CRASH.
