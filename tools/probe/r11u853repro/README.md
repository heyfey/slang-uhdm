# Pass 853: the exporter's own deaths, and a gate that sees the next one

Task: "no crash is allowed. We should detect our crashes and fix them all".
A death is a run of slang-uhdm on a source slang compiles without an error
that ends by a signal, by the timeout, by exit 5 (an exception of the
export, § toolFailureExit848) or by exit 3 with an exception text and no
diagnostic of slang. The gate ran only its rows and the cases under
tests/probe; the 32,335 evidence cells under tools/probe (sources of earlier
passes) were run by nobody.

No independent verifier has run on this pass yet (the campaign's verifier
follows the implementer).

## Step 0: the census on the base binary

`scripts/evidence_census.py` (this pass) on the base, every `dut.sv` and
`dut.v` under tools/probe in both views (default and `--elabuhdm`), run as
the probe stage runs a case (`dut.sv --single-unit --nobuiltin`), 6 GB
address-space cap, 120 s timeout:

    evidence cells: runs=64670 deaths=10 exit5=6 exit4=234
      (signal=2 timeout=0 exit3 with an exception and no diagnostic of slang=2, rejected by slang=996)

the master's census to the run. Every death, its throw or signal, the
function and the assumption that fails:

| cell | views | ends by | where (backtrace) | the wrong assumption | owner |
|---|---|---|---|---|---|
| r11u592repro/cases/CA/c13_real_unbased (`real a; assign a = '1;`) | d e | exit 5, std::get | `UhdmExporter::emitContAssigns` (ModuleEmit.cpp, the elaborated unbased-unsized fold) | `cv && cv.isInteger() && cv.integer() == 0`: `cv.integer() == 0` is a `logic_t`, so `&&` is slang's `operator&&(bool, logic_t)` (SVInt.h), an overload that evaluates BOTH operands: the guard does not guard, and the value is a real | this pass: § logicAndGuard853 |
| v11u511repro/slfail/CQ/cq04_param (`localparam int Q = P matches tagged a .v ? 1 : 2;`, P a packed tagged union) | d e | exit 3, `slang-uhdm: error: std::get` | `slang::ast::TaggedPattern::evalImpl` < `Pattern::eval` < `ConditionalExpression::evalImpl` < `ParameterSymbol::getValue` < `Compilation::getAllDiagnostics` < realMain | slang v12.3 reads the constant as `value.unionVal()`; a PACKED union's constant is an SVInt (third_party/slang/source/ast/Patterns.cpp:337) | slang v12.3, pinned: § slangExceptionCrash853 makes the tool end honestly |
| v11u113repro/grid/f4/r06_nested_rep, v11u404repro/cases/VS/vs04 (`(a ##1 b)[*1:2]`, `(a, v = x)[*2]`) | d e | exit 5, vector::_M_range_check | `UHDM::DetectSequenceInst::enterOperation` < `UhdmLint::leaveProperty_spec` (UHDM's lint on our database) | an operation the exporter writes with one operand where UHDM's lint reads a second | pass 851 (the master measured its binary: exit 0 on both) |
| v11u840repro/cases/K/l2_let_litcast, K/y07_let_bits | e | signal 11 | `UHDM::ExprEval::reduceExpr` < `UhdmAdjuster::updateParentWithReducedExpression` < `listenLet_decl` | a let body the adjuster reduces through a null operand | pass 846 (its binary exits 0 on both) |

## The laws

### § logicAndGuard853 (`R11U853_LOGICAND_OFF`)

slang's `logic_t` has `operator&&(bool, logic_t)` and `operator||(bool,
logic_t)` (third_party/slang/include/slang/numeric/SVInt.h:663-680): a
condition `g && x.integer() == y` is a call, both operands are evaluated,
and the guard `g` guards nothing. Two sites of the exporter had that form
with an access the guard was meant to protect (the search below found no
third): the elaborated unbased-unsized fold of `emitContAssigns`
(ModuleEmit.cpp, `if (cv && cv.isInteger() && cv.integer() == 0)`) and the
defparam default test of ParamEmit.cpp (`dv9 && dv9.isInteger() && ... &&
dv9.integer() != cvd9.integer()`). Each comparison is made a `bool`, so the
built-in `&&` short-circuits. On an integer value the result is the same
bit; on any other value the test is false instead of a throw.

What is written then is golden's: at a floating target the value is a real,
none of the integer folds of the site take it, and the cell goes the way of a
non-integer right side. Grid `cases/UU`: every unbased unsized literal ('0
'1 'x 'z) at every non-integral target (real, shortreal, realtime, string,
event, class handle, chandle, unpacked array, unpacked struct, associative
array, queue) in every context (continuous assignment, variable initializer,
procedural assignment, port actual, parameter of that type, function
argument, return, conditional arm, comparison), 380 sources
(`gen_uu.py`): slang compiles only the 108 at real, shortreal and realtime
(every other target is rejected by slang). Of the 108, the base died on the
12 continuous assignments (both views) and on none of the other 96.

| cells (both views) | base | this pass |
|---|---|---|
| 12 `assign a = '<l>;` at real, realtime, shortreal (`cases/UU/*_ca`) | death (exit 5) | STRICT_EQUAL, placed keys equal to golden's |
| 12 the same in a module instantiated three times in a generate loop and twice in a module (`cases/G/gsub_*`, `G/inst2_*`, real and shortreal, '0 '1 'x) | death | STRICT_EQUAL, placed keys equal |
| 76 other contexts at real, realtime, shortreal | STRICT_EQUAL | STRICT_EQUAL, bytes unchanged |
| 20 parameter, port, return at shortreal and realtime (`UU/*_sreal_param`, `*_sreal_port`, `*_rtime_param`, `*_rtime_port`, `*_rtime_ret`) | CMP_FAIL | the same bytes: residues of the TYPE, not of the literal (the same with `1.5`: golden writes a short_real_typespec where ours writes real_typespec for the parameter, a logic_net for a shortreal port, a logic_var for a realtime function result) |
| 12 a real or shortreal target in a generate for (3 iterations) or generate if (`G/gfor_*`, `G/gif_*`) | CMP_FAIL | the same bytes: the same with `1.5` (golden writes the generate scope's assignment to a real as an `assignment` under a named_begin) |

The integral controls `cases/UI` (the same eight sources at logic [63:0]
and logic [31:0]) are STRICT_EQUAL on both binaries: the integral rule is
the one golden applies at real and realtime (Bits(real) and Bits(time) are
64 in UHDM's ExprEval::size, ExprEval.cpp:1667-1680). Cells right on the
base and wrong on this pass: 0.

### § shortrealLhsNoAdjust853 (`R11U853_SREALNOADJ_OFF`)

At shortreal golden does not do what it does at real: `'0` stays at -1 in
both views (real: 64) and `'1` is not cloned into the elaborated cell
(real: UINT:18446744073709551615 at 64; ours minted UINT:4294967295 at 32).
Surelog writes a shortreal variable as a short_real_var with no typespec
(the decode of § realTsBits64_592's neighbour caLhsAdjustSize68 in
ModuleEmit.cpp: ElaborationStep's signal dispatch has a real_typespec
branch and no short_real_typespec one), so writeCont_assign's
`adjustSize(tps == nullptr)` (CompileHelper.cpp:4539-4549) returns at once.
The helper `shortrealLhsNoAdjust853` states that once; its two consumers
are adjustSize's two models in emitContAssigns: the definition view's `'0`
sizing at the Lhs width and the elaborated view's binary-literal adjust
(`slAdjustBinConst`, which also clones a sign-extended sized literal).

Pairs: `UU/u1_sreal_ca`/`u1_real_ca`, `UU/u0_sreal_ca`/`u0_real_ca`,
`SR/sb_sreal`/`sb_real` (`4'sb1000`: golden shares the definition's
constant at shortreal, clones it at real; ours cloned it at 32). 'x and 'z
are raw at both. Coverage: of the cells where golden keeps the raw constant
at shortreal (8 `UU/*_sreal_ca` and `G/*_sreal` sources, `SR/sb_sreal`) the
law reproduces it in all; `SR/sb_sreal` stays CMP_FAIL at the literal's own
int_typespec (golden keeps `vpiSigned:1` on it, the definition view clears
it: the sign clear of the literal's typespec is another site), 19 dump lines
from golden on the base, 3 now. Abstention: a bare decimal (`SR/dec_sreal`,
`assign a = 5;`): golden shares the definition's constant, ours mints a
fresh UINT at 32 on both binaries (the bare-literal re-emit is not a
consumer of the helper yet).

The other cells of `cases/SR` (sized and based literals at real:
`sz32_real` golden 64 ours 32, `uh_real` `'h5` golden 64 ours -1, `neg_*`
`-1` golden folds INT:-1 at 64 ours keeps the operation) are open
differences of the same adjustSize at floating targets, not deaths, and
unchanged by this pass.

### § slangExceptionCrash853 (`R11U853_SLANGEXC_OFF`, uhdm_main.cpp)

An exception thrown before slang's compilation finished (the flag
`slangVerdict853` in src/law/LawState.h is set after slang's diagnostics are
reported) was printed as `slang-uhdm: error: <message>` with exit 3, which
every harness reads as SLANG_REJECT, a clean rejection by slang. It is not
one: slang reported nothing, it threw. It now exits 5 like § toolFailureExit848
with

    slang-uhdm: exception: std::get: wrong index for variant (in slang's compilation, before the export)

and every harness reads it SLANG_CRASH with that detail (the harnesses read
the `slang-uhdm: exception: ` prefix; no new status). SLANG_CRASH fits: the
process is slang-uhdm, slang is linked into it, and the run died without a
database or a diagnostic; the detail says where. A new status would add a
column every stage and baseline reads for a cause the tool cannot fix
either way. An exception after slang reported errors (the bind-port
leniency realMain lets go on) still exits 3. No row of the gate moves: no
baseline row and no row of tests/rejects_audit.csv is a rejection with an
exception text.

The cause is in pinned slang, recorded here (nothing is filed):

- slang v12.3 (third_party/slang, 2613558e2), source/ast/Patterns.cpp:331-346,
  `TaggedPattern::evalImpl` calls `value.unionVal()`; the constant of a
  PACKED tagged union is an SVInt (IEEE 1800-2017 7.3.2: a packed tagged
  union is a packed type; 12.6.1 matches a tagged pattern against it), so
  std::get throws `std::bad_variant_access` out of
  `Compilation::getAllDiagnostics`. Minimal source (cq04_param):

      module top;
        typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
        localparam u P = tagged a 4'd4;
        localparam int Q = P matches tagged a .v ? 1 : 2;
      endmodule

  The unpacked union (`TU/tu02_unpacked`) and a run-time evaluation
  (`TU/tu04_packed_proc`) do not throw; a constant function does
  (`TU/tu03_packed_fn`). Surelog rejects all of them (`Syntax error:
  unexpected 'tagged'`), so there is no golden. Both dying cells are listed
  in results/known_deaths.txt under slang.

## The search beyond the census (item 6)

`scan_get.py` lists the sites of three assumptions; every line was read.

- The overloaded `&&`/`||`: every `&&` or `||` whose right operand is a
  `logic_t` (an SVInt comparison, an SVInt bit `[i] == logic_t(..)`, a
  `getLiteralValue() ==`) in src/ and uhdm_main.cpp, 17 sites. Two read an
  access the guard protects: the two sites of § logicAndGuard853 (the
  ParamEmit one is reached by no source found: a typed integral parameter's
  default evaluates to an integer whenever the parameter's value does; six
  tries in the scratch). The other fifteen cannot fail:
  `i < width && iv[i] == logic_t(1)` at EmitHelpers.h:18102, 18133,
  ParamEmit.cpp:26255, 28702, 28948, 31478, 31614, 32373, 32780, 37214,
  37217, 40409, 44966 and ModuleEmit.cpp (the module-parameter select's
  arm under pass 520's verifier switch): `SVInt::operator[]` returns x out of range
  (SVInt.cpp:1445-1448), so the unguarded read is defined and the `&&`
  result is the same; ModuleEmit.cpp `ie579.kind == UnbasedUnsized &&
  ie579.as<UnbasedUnsizedIntegerLiteral>().getLiteralValue() == logic_t(0)`:
  slang's asserts are off (Util.h:59-76), `as<>` is a static_cast, the read
  is of another expression object's byte and the `&&` with a false left is
  false whatever it reads.
- ConstantValue accessors (`.integer() .real() .shortReal() .elements()
  .str()`, 836 `.integer()` sites): every site with no `isInteger()` (or
  `isReal()`...) of the same receiver within 40 lines above it, 61, read one
  by one. Each is guarded by the function's own early return (`if (!cv ||
  !cv.isInteger()) return`, ExprEmit.cpp:19492, 29156, 33988; TaskFuncEmit
  `eval()` returns only integers, :14643; ParamEmit `decided()` returns
  `out.isInteger() && ...`, :5383), by a guard further up than the window
  (ModuleEmit `cvOk`, the `constVarRhs` and `modParamSel520` assignments are
  made only under `isInteger()`), or reads an AST pattern's `elements()`, not
  a ConstantValue.
- `.at(` (9 sites) and an unchecked `find(...)->second` (2): each key was put
  in by the same loop or tested just before (`d2t.count`,
  `pkgDefMap.find(..) != end()`, `pkgTopMap.count`, `elabParamPa.find(&bs)`
  three lines above the select's base, `start205` filled from the same
  declarators, `kept418`/`moving` filled by the loop that hands `own`,
  `pos.count` before the sort, `typedefTsSite62.count(first633)` in the same
  condition, `cliParams` for `cliRestamp`'s own names).

A wrong `->as<>` or a null dereference ends by a signal, not by a throw:
those are what the census below sees on every cell of the evidence tree
and every gate case, which a reading of 6,123 `.as<>` sites cannot.

## Exit 4: the constructs the exporter leaves out (not deaths)

On the base, 234 runs exit 4 (a database is written, the tool names what it
left out): 118 cells, 23 constructs. For each, a minimal source and what
golden writes at that place (sources under the pass's scratch, x4/):

| construct | cells | minimal source | golden at that place |
|---|---|---|---|
| expression kind: Invalid | 44 | `let w(x)=8'(x); assign y=w(b);` | GAP: the cast operation's operand (ref_obj x in the let, b in the inlined use); ours writes the cast with no operand |
| element select base | 21 | `initial o=mi({pk}[k]);` | GAP: the call's argument, a bit_select of the concatenation |
| port kind: MultiPort | 10 | `module top({a, b}); input a,b;` | no clean place: Surelog misparses the concatenated port (port `b` of type `a`) |
| class property type: FixedSizeUnpackedArrayType | 7 | `class C; int c[2][bit[7:0]]; endclass` | GAP: the class's array_var |
| class array property element | 7 | `class b; int cache[string][$]; endclass` | GAP: the class's array_var |
| typedef target: FixedSizeUnpackedArrayType | 4 | `typedef nib_t na_t[2]; typedef na_t nb_t;` | GAP: the alias array_typespec nb_t |
| complex if condition | 3 | `if (n matches 2) return 7;` in a function | GAP: the if_stmt and its `matches` operation |
| range select base | 2 | `` `conn `` macro writing `bi.read_data[7-:4]` on an interface port | GAP: the cont_assign's hier_path Lhs |
| user function call | 2 | `` `GC(cg.cp) `` = `cg.cp.get_coverage()` | GAP: the hier_path with its method_func_call |
| member access base | 2 | `assign r = t_t'(8'h12).k;` | no golden: Surelog's syntax error |
| typedef target: QueueType | 2 | `typedef int q_t[$:P];` | GAP: the typedef's array_typespec |
| typedef target: VirtualInterfaceType | 2 | `typedef virtual ifc a_t; typedef a_t b_t;` | GAP: the interface_typespec b_t |
| complex conditional | 2 | `assign z = x matches 5 ? 0 : 1;` | GAP: the conditional operation with its `matches` condition |
| port direction | 2 | `module c(ref $unit::w_t r);` | GAP of a field: golden's `vpiDirection` 3 on the port |
| gate primitive: nmos | 1 | `nmos n[1:0] (y,a,c);` | GAP: the switch_array |
| system method call: randomize | 1 | `ok = super.randomize();` | GAP: the method_func_call with its `super` prefix |
| timing control: CycleDelay | 1 | `initial ##(2) y = 1;` | GAP: the delay_control and its statement |
| assertion expr kind: SequenceWithMatch | 1 | `(a ##1 b)[*2] and c` | GAP: the repetition operation (golden also logs ERR:UH0700) |
| assertion expr kind: FirstMatch | 1 | `first_match(a ##[1:2] b) or c` | NOTHING: golden writes an unsupported_expr |
| gate primitive: mux2 | 1 | a UDP array `mux2 u[3:0] (m,s,a,b);` | GAP: the udp_array |
| for init form | 1 | `for (; r > 0;) r = r - 1;` | NOTHING: golden has no init statement either (the note is spurious) |
| system method call: size | 1 | `` `CHK(qq,j) `` = `if (qq[j].size()==0)` in a class | GAP: the hier_path with its size call |
| gate primitive: inv1 | 1 | a UDP array `inv1 U[7:0] (out,in);` | GAP: the udp_array |

## The gate sees the next one

`scripts/evidence_census.py` takes the binary from `SLANG_UHDM` and `--jobs`,
runs every `dut.sv` and `dut.v` under tools/probe in both views with no
database kept (each worker overwrites one file and the script removes them
at the end), a memory cap (`--mem-gb`, 6) and a timeout (`--timeout`, 120 s)
per run, prints

    evidence cells: runs=<n> deaths=<n> exit5=<n> exit4=<n>

and every death, and exits 1 on a death of a cell that
results/known_deaths.txt does not list and on a listed cell that no longer
dies (so the list only shrinks). `--list` writes one line per run, `--md5`
adds the digest of the database, of stderr and the status (a byte
comparison of two binaries over the tree). tests/sweep.sh runs it in stage
one after the probe cases (not on a `--filter` run). It takes about seven
minutes at 6 jobs.

results/known_deaths.txt, one line per cell and its owner: the two `let`
cells (pass 846), the two sequence cells (pass 851), the two cells of the
slang fault (pinned slang).

## Measurements

The census over the tree of this pass (127 more runs than step 0: the
pass's own cells), 6 jobs, `--md5`:

| binary | runs | deaths | signal | exit 5 | exit 3 + exception | exit 4 | rejected | time |
|---|---|---|---|---|---|---|---|---|
| base | 64924 | 12 | 2 | 6 | 4 | 234 | 996 | 8 m 39 s |
| this pass, every switch of the pass off (`R11U853_OFF`) | 64924 | 12 | 2 | 6 | 4 | 234 | 996 | 8 m 33 s |
| this pass | 64924 | 10 | 2 | 8 | 0 | 234 | 996 | 6 m 20 s |

With the switches off, the list (database digest, stderr digest, status of
every run) is byte-identical to the base's. With the switches on, 8 runs
move: c13_real_unbased (exit 5 to exit 0 in both views, STRICT_EQUAL, placed
keys equal to golden's), SR/sb_sreal (database bytes, toward golden), and
cq04_param and TU/tu03_packed_fn (exit 3 to exit 5, same text, the slang
fault). The 10 deaths left are the listed ones: 2 of pass 846, 4 of pass
851, 4 of slang. The census takes 6.3 to 8.7 minutes at 6 jobs (the longer runs
beside other agents' work, load 25).

Grid cells right on the base and wrong on this pass: 0.
