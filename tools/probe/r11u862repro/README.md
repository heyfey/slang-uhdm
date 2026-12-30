# Pass 862 (implementer): the nested uhdm2rtlil rows of a port and what it is connected to, a port declared twice, and the rest

Direction in every diff: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.
Base: the master's scratch commit a931ad0829 (pushed head 7eb9549d4e plus
passes 854, 856, 857 as verified); base binary `pristine.bin`, the build of
exactly that tree.  Every run of ours takes the gate's accept options
(`SLANG_ACCEPT` of scripts/verify_golden.py).

## Step 0 (written before any source edit)

### The rows on the base binary, both modes

Each row run with the `slang:` line of its `cmds.txt` (control sweep
base855) from the test's directory, our binary `pristine.bin`; golden the
cache directory the same file names.  `default` = `--single-unit`,
`testflags` = `--single-unit --nobuiltin`.  Exit status of ours (uhdm-dump
exits 0 on every row), the chain's verdict (uhdm-cmp, then the strict
comparator), object keys (`idlist23` without the id: kind, name, line:col,
parent kind and name, as a multiset) only golden has / only ours has.  Both
modes read the same on every row (Verilator t_var_dup2_bad.v has no
testflags row: `-noelab` writes no database).

| row | exit | verdict | keys g-only / ours-only | first difference |
|---|---|---|---|---|
| slang_issues issue_331 v2 | 0 | CMP_FAIL | 0 / 0 | elaborated `integer_var c` of `var integer c;`: ours `vpiSigned:1`, golden none (`integer a`, the redeclared port, keeps vpiSigned in golden) |
| sv_elab_issues issue_395 | 0 | CMP_FAIL | 0 / 2 | `wire q, q;` (a non-ANSI output declared twice in one declaration): ours gives the SECOND `q` a ref_typespec with a logic_typespec at `wire`, golden none; the port's low conn binds golden's second `q` (9:11), ours the first (9:8).  Surelog's log holds `[ERR:CP0346] Multiply defined net or variable "q"` |
| slang_issues issue_798 | 0 | STRICT_NOTEQUAL endcol | 0 / 0 | a wildcard connection `.*` of an interface instance: the high conn `ref_obj a` golden 15:9-15:10, ours 15:9-15:11 |
| sv_elab_issues issue_50 | 4 | CMP_FAIL | 4 / 0 | `$t(1 + 1);`, an unknown system name (slang warns `unknown-sys-name` under the accept options): slang binds an Invalid expression, ours exits 4 ("expression kind: Invalid") and writes no call; golden a `sys_func_call $t` with its operation argument |
| yosys_issues issue_3819 | 0 | CMP_FAIL | 6 / 2 | MERGED ANSI PORT: `module foo(input wire bar, ...); logic bar;`: golden writes the port's own net `bar` at 7:23 (both views) besides the body's `logic bar` (10:7); ours one signal at 10:7 |
| slang_issues issue_924 | 0 | CMP_FAIL | 10 / 14 | MERGED ANSI PORT: `module top(input a, output b); wire [3:0] a; reg [3:0] b;`: as issue_3819 |
| slang_issues issue_868 | 0 | CMP_FAIL | 4 / 50 (default 9 / 55) | `a #66 new_adder(...)` (a parameter value without parentheses, accepted by `--allow-bare-value-param-assigment`): ours writes `a` as a second top module and names the design `work@a`; golden has the one top `b` (design `work@b`) |
| uhdm2rtlil initval | 0 | CMP_FAIL | 23 / 17 | MERGED ANSI PORT: `output [3:0] foo, asdf` with `reg [3:0] foo = 0;` (as issue_3819) |
| sv_elab_issues issue_67 | 0 | CMP_FAIL | 36 / 0 | explicit ANSI ports `output .p1(r[3:0])`: ours writes no port |
| slang_issues issue_565 | 0 | CMP_FAIL | 15 / 32 | instance array with implicit `.a`: each element's high conn golden `ref_obj a`, ours `bit_select a[i]` |
| slang_issues issue_1152 | 0 | CMP_FAIL | 16 / 12 | interface-array port `bus iface [3:2]`: golden an interface_array |
| slang_issues issue_329 | 0 | STRICT_NOTEQUAL col | 6 / 6 | the pasted name `x_width` of a macro, golden 12:23, ours 12:25 |
| surelog Icarus/ivltests/pr859.v | 0 | CMP_FAIL | 30 / 16 | MERGED ANSI PORT: `module test(output [15:0] probe_data, input [3:0] probe_sel); reg [15:0] probe_data; wire [3:0] probe_sel;` |
| surelog Verilator/t_var_dup2_bad.v (default only) | 0 | CMP_FAIL | 8 / 0 | MERGED ANSI PORT: `output bad_o_w, output bad_o_r); wire bad_o_w; reg bad_o_r;` |
| surelog Yosys/sat/initval.v, YosysTestSuite/sat/initval.v | 0 | CMP_FAIL | 16 / 9, 23 / 17 | MERGED ANSI PORT (the uhdm2rtlil initval source) |
| surelog Yosys/simple/mem_arst.v, YosysTestSuite/simple/mem_arst.v | 0 | CMP_FAIL | 17 / 10 | MERGED ANSI PORT: `output [DataWidth-1:0] Data_o` with `reg [DataWidth-1:0] Data_o;` |
| surelog Yosys/simple/memory.v, YosysTestSuite/simple/memory.v | 0 | CMP_FAIL | 8 / 0 | MERGED ANSI PORT: memtest06_sync / memtest06_async `input rst` with a body `wire rst` (golden the port's own net `rst` at the header, both views) |

### Minimal sources (tools/probe/r11u862repro/cases/S0, both views, base)

| cell | what | base verdict parse / elab |
|---|---|---|
| a924 | `module top(input a, output b); wire [3:0] a; reg [3:0] b;` | CMP_FAIL / CMP_FAIL |
| b331 | `var integer c;` | CMP_FAIL / CMP_FAIL (one line: vpiSigned) |
| c395 | `output q; wire q, q;` | CMP_FAIL / CMP_FAIL; Surelog ERR:CP0346: not evidence |
| d798 | `intf intf_i(.*);` | STRICT_NOTEQUAL endcol (both) |
| e868 | `a #66 u(.i(i));` | CMP_FAIL (both): the second top |
| f50 | `$t(1 + 1);` | CMP_FAIL (both), exit 4 |
| (r11u854 S0) i1152, j67, k565, m329 | as pass 854 measured them | CMP_FAIL, CMP_FAIL, CMP_FAIL, STRICT col |

### Regrouping by mechanism

| mechanism | Surelog step (lead) | exporter function | rows | nearest | after it |
|---|---|---|---|---|---|
| A. an ANSI port declared again in the body (slang merges the two under `--allow-merging-ansi-ports`): Surelog keeps two signals, the port's (at the port's name, typed by the port header) and the body declaration's | the ANSI port list and the body declaration each make a Signal (CompileHelper compilePortDeclaration / compileNetDeclaration; the elaborator's port net) | emitPorts / the net and variable listing of a module (the one signal slang gives, its internal symbol) | uhdm2rtlil issue_924, issue_3819, initval (x2 modes); surelog pr859 (x2), t_var_dup2_bad (default), Yosys and YosysTestSuite sat/initval, mem_arst, memory (x2 each): 6 + 15 rows | issue_3819 (6/2) | unknown |
| B. `var <integer atom type>`: the elaborated variable carries no vpiSigned | the `var` data declaration's type compile (lead) | the elaborated variable builder (vpiSigned) | issue_331 (x2) | issue_331 (0/0) | none expected |
| C. a wildcard `.*` connection's high conn span | the `.*` expansion of Surelog's elaboration | emitInstance's wildcard arm | issue_798 (x2) | 798 (0/0, strict) | none expected |
| D. a declarator written twice in one net declaration | | | issue_395 (x2) | (0/2) | Surelog ERR:CP0346 on the minimal source |
| E. a module instantiated only through a bare parameter value (`a #66 u(...)`): slang parses it as a primitive-like instantiation and keeps `a` among its top instances | Surelog's top-module detection reads every instantiation | the design's top list (slang's `topInstances`) | issue_868 (x2) | 868 (4/50) | |
| F. an unknown system function call: slang binds Invalid | | ExprEmit's Invalid arm | issue_50 (x2) | (4/0, exit 4) | |
| I, J, K (pass 854): interface-array port, explicit ANSI ports, instance array with implicit `.a` | | emitPorts, emitInstance | 1152, 67, 565 (x2 each) | 565 (15/32) | |
| M (pass 854): the column of a pasted name | | the macro column laws | 329 (x2) | (6/6, strict) | |

Order taken: A (most rows: 21), B (one line), C (one field), then by
nearness.

None of the eleven nested rows was moved by a pin (none is in
results/moved_by_slang-v12.3-surelog-v2.3.txt); all are rows the nested
uhdm2rtlil tests or the accept options opened.

## Laws

### § mergedAnsiPortOwnNet862 (switch R11U862_ANSIOWN_OFF)

slang's `--allow-merging-ansi-ports` (PortSymbols.cpp, AnsiPortListBuilder)
points the ANSI port's internal symbol at the body declaration and makes no
symbol of the port's own.  Surelog keeps two signals: the port's own, at
the port's name, typed by the port header (its net keyword, signing, type
and dimensions; an inherited header for `output [3:0] x, y`), and the body
declaration's.  The law builds the port's own symbol once
(`mergedAnsiPortOwnSym862`, EmitHelpers.h, as slang builds it without the
option: the net type rules of a variable port header, the default net type),
lists it in the module's signal order (`collectNetOrder`), types the port
from it (`portTypingSym862` at the top of `makeTypespec` and
`sharedTypespec`), and binds (`ansiOwnRemap862`, ModuleEmit.cpp):

| what | definition view | elaborated view |
|---|---|---|
| a reference | the port's own net | the port's own net |
| the port's low conn | the body's net | the port's own net |
| a declaration assignment's Lhs (`reg [3:0] b = 0;`) | the body's net | the body's net, its typespec unparented |
| a written `assign b = ...` | the own net (its typespec unparented) | same |
| a declaration initializer's leading reference (§ ndaLeftmostLeafElab139) | | the instance's own net: an ANSI port, elaborated before the body |

Abstentions (the helper returns null): not a module body (an interface,
g19); a header written with a type name (g20); a body net declaration with a
drive strength (Surelog files no signal for it, § caNetDeclStrengthDropped90,
g23); an interface-port header; a non-ANSI port (a different, single-signal
rule, nonAnsiPortDeclOf).

### § varKeywordVarUnsigned862 (switch R11U862_VARSIGN_OFF)

A data declaration that spells `var` writes no vpiSigned on its variable
(Surelog CompileHelper::compileDataDeclaration steps over the Var_type node,
so the signing node it reads is the type's); the typespec keeps its
signing.  Sites: `makeVar` (TypeEmit.cpp; the predefined integer arm and the
logic_var arm, where § bitSignedElabVar412 already abstained the same way for
`var bit signed`), and the generate block's variable (`genLocalVarClass`'s
caller, ModuleEmit.cpp).

### § ifaceWildcardConnRefSpan862 (switch R11U862_IFWILDSPAN_OFF)

The interface-instance twin of § wildcardConnRefSpan130: the high conn a
`.*` implies on an interface instance's port is one column wide (the `.*`
token's line and column to column + 1).  Site: emitInterfaceInstance's high
conn (ModuleEmit.cpp), after § ifaceHcSelNamedByInst313.

## Grids (both views; golden Surelog v2.3; base pristine.bin)

| grid | cells | right on base | right after | wrong after but right before |
|---|---|---|---|---|
| G (merged ANSI ports) g01-g23 | 23 | 1 (g16) | 20 (all but g19, g20, g23: abstentions; g13, g14: elab golden with ERR:UH0718, parse view only evidence) | 0 |
| V (`var`) v01-v23 | 23 | 9 (twins and v08, v10, v11, v12) | 22 (all but v18) | 0 |
| W (`.*`) w01-w11 | 11 (w05 `. *`: Surelog rejects) | 5 (w01, w03, w04, w06, w09) | 9 (all but w05, w11) | 0 |
| S0 (minimal sources) | 6 | 0 | 3 (a924, b331, d798) | 0 |

Switch-off: with R11U862_ANSIOWN_OFF and R11U862_VARSIGN_OFF set, the
patched binary writes the base's bytes on every cell of the grids (both
views); with all three switches set, the final binary writes the base's
bytes on all 63 cells (126 databases).  Neighbouring laws' cases
(tests/probe r11u857, v11u857, r11u93, v11u93, r11u130, r11u412, r11u662,
r11u139netbind, r11u134, r11u293, r11u171, r11u277, r11u558, r11u514,
r11u305, r11u313, r11u740, v11u740, r11u271: 1151 cases, both views) are
byte-identical to the base on the final binary but for r11u313
GQ/q01_wildcard_conn (an interface `.*` in a generate block: base
STRICT_NOTEQUAL endcol, now EQUAL).  Objects no golden and no base has
(idlist23 keys): 0 cells of 122.

## Rows after (both modes unless marked)

| row | before | after |
|---|---|---|
| uhdm2rtlil issue_924 | CMP_FAIL 10/14 | STRICT_EQUAL |
| uhdm2rtlil issue_3819 | CMP_FAIL 6/2 | STRICT_EQUAL |
| uhdm2rtlil initval | CMP_FAIL 23/17 | STRICT_EQUAL (keys 1/1: the assertion's parent name, as on the base) |
| uhdm2rtlil issue_331 | CMP_FAIL 0/0 | STRICT_EQUAL |
| uhdm2rtlil issue_798 | STRICT endcol | STRICT_EQUAL |
| surelog pr859, Yosys and YosysTestSuite sat/initval, mem_arst, memory; t_var_dup2_bad (default) | CMP_FAIL | STRICT_EQUAL (15 rows) |
| issue_1152, issue_67, issue_565, issue_868, issue_395, issue_50, issue_329 | | unchanged (residues below) |

## Residues

| row | mechanism | minimal source | why not here |
|---|---|---|---|
| issue_395 | a declarator written twice in one declaration (`wire q, q;`) | S0/c395 | Surelog ERR:CP0346 on the minimal source: not evidence |
| issue_50 | an unknown system call `$t(...)`: slang binds Invalid, ours exits 4 | S0/f50 | needs a call built from syntax for an Invalid expression; its own pass |
| issue_868 | `a #66 u(...)`: slang parses a bare-value parameter instantiation of an undeclared-first module as a primitive-like instantiation and keeps `a` a top | S0/e868 | the design's top list: slang's topInstances; its own pass |
| issue_1152, issue_67, issue_565, issue_329 | pass 854's I, J, K, M | r11u854 S0 | not taken (cap of laws) |
| (grid) v18 `var signed [3:0] c` | implicit-type var: typespec span and net type | V/v18 | signing now right; the rest another mechanism |
| (grid) w11 an interface port connected by `.*` | golden a hier_path `.` | W/w11 | another mechanism |
| (grid) g19 interface, g20 type-name header | merged port in an interface; a typedef header | G/g19, G/g20 | not measured to golden yet (base CMP_FAIL with other differences) |

## Prediction for the gate (written before it)

- uhdm2rtlil: regressions=0; conversions = the base's six (issue_240 h0,
  issue_995, issue_2057, both modes) and ten of this pass: issue_924,
  issue_3819, initval, issue_331, issue_798 (both modes).  Measured on the
  uhdm2rtlil stage of final.bin before the gate: exactly these 16.
- surelog: regressions=0; the base passes' conversions (about 72) and a
  t_func_dotted CHANGE, plus the fifteen merged-port rows above; possibly
  rows with `var <signed type>` declarations (Verilator t_var_types.v, the
  wav-lpddr sources) moving toward golden.
- probe: regressions=0; the fresh cases of the base passes and this
  pass's 41 (both views); r11u313repro GQ/q01_wildcard_conn converts
  (STRICT_NOTEQUAL endcol -> EQUAL, measured: § ifaceWildcardConnRefSpan862
  in a generate block).
- svtests: regressions=0; no row expected to move (one sv-tests source
  spells `var` with a signed type).

## The gate (final.bin; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

| stage | result | against the prediction |
|---|---|---|
| probe | regressions=0 conversions=3 changes=0 only-fresh=374 | as predicted, plus two more `.*` cases: r11u251repro BP/b08_wildcard, v11u476repro VI/vi14, r11u313repro GQ/q01_wildcard_conn (STRICT_NOTEQUAL endcol -> EQUAL); the 41 cases of this pass EQUAL |
| surelog | regressions=0 conversions=87 changes=1 | the base's 72 and t_func_dotted CHANGE, and the fifteen predicted |
| uhdm2rtlil | regressions=0 conversions=16 | exactly as predicted |
| svtests | regressions=0 conversions=0 changes=0 | as predicted |

Content scan against the control sweep base855: 578 rows moved (374
fresh probe cases, 204 databases).  Each moved database rerun with this
pass's three switches set: 29 are this pass's (the 25 converted suite
rows, the three probe conversions, and Verilator/t_var_types.v default,
which stays CMP_NOTEQUAL: two vpiSigned of `var` variables removed, toward
golden), the other 175 are the base passes' (the 78 Unisim rows,
UnitElabExternNested and the rest).

No independent verifier ran inside this pass (the master's verify pass
follows).
