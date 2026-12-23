# v11u575repro — verifier of pass 575 (§ paramRootCondReads575, § paramFoldSelBin575)

Verdict: **ACCEPT-WITH-FIX**.

Base d681f6e1c (the pushed head, whose source is the implementer's base 0fe6cff50). slang
v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71. Direction everywhere: LHS / `-` / golden =
Surelog v1.92, RHS / `+` = ours. EQUAL = uhdm-cmp equal and STRICT_EQUAL; SNE = uhdm-cmp equal,
strict differs; NE = uhdm-cmp differs. "new / fixed" in a table = dump lines of golden-vs-patched
that are not / no longer in golden-vs-pristine (`closer.py`): `new` > 0 is an object the law
made wrong or wrote where golden has none.

## Reproduction

- The implementer's patch applied with `git apply -3` on d681f6e1c and built: md5 equal to the
  implementer's frozen binary (98c8c4a4...).
- Its 203 grid cases (README says 205): 63 EQUAL→EQUAL, 13 NE→EQUAL, 29 SNE line→EQUAL,
  2 NE→SNE (a10 name, a12 endcol), 96 unchanged not equal (the README's 98 counts two cells
  that are not in the patch). No cell leaves EQUAL. `R11U575_OFF=1`, and both law switches
  together, give pristine's bytes on all 203.

## EvalFuncCont (EQUAL, bytes change)

Decoded with `capnp decode --packed` of both databases (UHDM.capnp, root UhdmRoot) and
`uhdm-dump --stats`: object counts are equal per kind (ref_typespec 35 in pristine, patched and
golden). The 65 changed bytes are the ORDER of the ref_typespec factory: § paramFoldRetTs515
replaces NUM_OUT's fold ref_typespec (constant 16:25) with a fresh one created after the body
literal's stamp (`num_out = 1`, 22:17), and the old one is not serialized; the serializer's
object counter is one higher (206 vs 205). Golden has the same order: the 16:25 constant's
ref_typespec index (24) is after the 22:17 one's (20); pristine had it before (26 vs 35),
patched after (35 vs 34). No object golden does not have; the order now agrees with golden.

## The context split (§ paramRootCondReads575): decoded

A continuous assignment's call is reduced in `UhdmWriter::writeCont_assign`
(third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2261, through CompileHelper::reduceExpr,
CompileExpression.cpp:953-1033), which runs per elaborated instance (writeElabModule,
UhdmWriter.cpp:4228) after `writeModule` / `writePackage` have set every task_func's
`Instance()` and the definition's `Parameters()` (UhdmWriter.cpp:1493-1516, 1254-1277; the
write order is UhdmWriter.cpp:5069, 5221, then 5297). `evalFunc` copies `func->Instance()`'s
Parameters into its scope module (UHDM templates/ExprEval.cpp:8389-8393), so `getValue`'s scope
walk (ExprEval.cpp:324-497) finds the DEFINITION's `parameter` object before it reaches the
getValue functor. A comparison or arithmetic operator reads operands with `get_uvalue`, which
rejects a `parameter` (ExprEval.cpp:2267-2282: invalid, the run stops, golden keeps the call:
d01 d03 c08, CM CI fs/wh/dw/if); a bare condition is read with `get_value`, which takes a
`parameter`'s declared VpiValue (ExprEval.cpp:2168-2170: repeat count and case expression read
the definition literal, CM rp_ov folds 4 x 2); a package-qualified `p::K` misses that scope
and reaches the functor (CM *_pp, CK *_xp fold). A parameter initializer, a declared range and
a generate header are reduced during elaboration (CompileExpression.cpp:4251 → EvalFunc,
EvalFunc.cpp:48-85), before any `Instance()` is set, so the walk finds nothing and the functor
reads the instance. The split is a rule of time, and it predicts every C cell of the grid.

## Attack grids (golden = Surelog v1.92; cases under tests/probe/v11u575repro/cases when they
judge EQUAL or SNE on the verified binary, else tools/probe/v11u575repro/cases)

### R: roots × {for-stop, if} × {override, none} (80 cells, `gen_roots.py`)

| root | for-stop | if |
|---|---|---|
| typed localparam, port default, untyped localparam | SNE line → EQUAL | NE → NE closer (if/case body literal size, the implementer's residue); untyped: NE → EQUAL |
| override actual `c #(.Q(f(2)))` | EQUAL = | NE → EQUAL |
| net / variable / port range | NE = (bytes same) | NE → SNE col / fullname (stamp's name: residue) |
| typedef range used by a variable | NE = | NE → NE closer |
| **struct member in a typedef** | NE = | **NE → NE, new = 6, fixed = 0: BREAK** |
| generate if / for / case, enum value, `$clog2` | NE = | NE → NE closer |
| `$bits(logic [f(2):0])`, generate-block localparam (law 521 abstains) | NE = | NE = |
| initial, always_comb, continuous assignment (not P) | EQUAL = | EQUAL = |
| `f(2) + 1` localparam | NE = | NE → NE closer |

### S / T: typedef dimensions (20 cells)

The struct-member break led here. Golden runs a typedef's dimension call only when a variable
or a typed parameter is declared with the typedef: stamped in R if_r07 (variable), T t02
(two variables), t03 (`localparam t_t Q`), t08 (also used by a variable); NOT run for a struct
member (R if_r08, S s01), a union member (s05), a typedef used only inside a struct member
(s10), an unused typedef (t01, s11), a typedef used only by a net (t04): golden leaves the body
literal unstamped after the parameter condition, the patch stamped it (new = 6 each). An
anonymous struct variable's member dimension (s03) and an unpacked dimension (s07 s08) are run
(closer). With a LITERAL condition golden does not run the excluded shapes either (s02 t05 t07)
and the pristine replay already stamps them: a residue of laws 497 / 521, not touched here.

### I: instance values (10 cells)

Two instances taking different arms (either order), an instance array, a generate loop whose
genvar is the override, overridden plus default, top only, `case` with two and three
instances, a two-level hierarchy: every instance's run stamps the arm IT reaches and the one
shared function body carries the union of the stamps, in golden and in ours (stamp counts per
arm equal on all eight cells; new = 0). i08 (`case (N)` with N = 9 matching no item): golden
writes a `struct_var` for that instance's Q (the evaluator never runs `default`), typed with
the local's `int`; pristine types our UINT with the parameter's `int`, patched with the
return's `int`: wrong in both, a residue. **i10 (`defparam u1.N = 1`): BREAK** — golden takes
the DEFINITION value (N = 3, the `then` arm), as v11u521 p01 found for actuals; the patch took
slang's defparam'd value and stamped the `else` arm's literal (new = 6).

### N9: all nine readers in two roots (18 cells)

Net range and generate-if, readers fs fi fp wh dw rp if cs tn: every changed cell moves toward
golden (fs wh dw rp if cs: fixed 6-12, new 0; fi fp: bytes same; tn: fixed 5, new 2 = the
stamp's name and parent, golden reuses the literal object inside the range).

### B: § paramFoldSelBin575 (24 cells)

Source: `ExprEval::setValueInInstance` stores a select write as `BIN:<bits>`, size = the bit
string's length (the previous value's bits padded to the declared width), decompile the bare
bits, vpiBinaryConst, in its indexed-part-select, part-select and bit-select arms
(ExprEval.cpp:7552, 7618, 7785); `evalFunc` hands that object back and the parameter keeps it.
Widths 1, 32, 64 (EQUAL), 70 (abstains, NE =); signed with the top bit clear and set, `int`
return, a returned local, Rhs wider and narrower than the stored width, untyped, `parameter`,
an all-ones prior value, two select writes, an interface localparam, two instances whose
select index is a parameter, a package function, a parameter read by an `assign`: NE → EQUAL.
A whole write after the select write and a select write with no prior value: EQUAL = (bytes
same). Part select and indexed part select: NE → NE closer (new 0). Generate-block localparam:
closer. An override actual `c #(.P(F(..)))`: NE = (the law walks the instance's own
param_assigns; residue). No cell writes a line golden does not have.

Tnoc (filtered `uhdm-dump`, never a full text dump): golden `tnoc.u_fabric.g_y[0].g_x[0]`
`ACTIVE_PORTS` param_assign Rhs = `5'b10101`, size 5, `BIN:10101` (its parameter object
`BIN:10101`; `g_x[1]`: `BIN:10111`); ours (the pass's binary) writes the same Rhs and the same
parameter values.

## Fix (src/TaskFuncEmit.cpp, both under § paramRootCondReads575)

- `R11V575_TDEFROOT_OFF`: a call found in a typedef's dimension (Trig497's TypeAliasType
  scan) runs with condition parameters off when it is inside a struct or union member, or
  when no variable (SymbolKind::Variable) or parameter is declared with that typedef
  (`Trig497::synNoParam575`).
- `R11V575_DEFPARAM_OFF`: a parameter-initializer or range / header call in an instance body
  that a defparam overrides runs with condition parameters off (`Trig497::defparamBody575`).

Both set `Emu497::condSkip575`, read by `condParams575()`. The nine break cells give
pristine's bytes again; nothing else changes (337 cases: the verified binary equals the
implementer's except on those nine).

## Switch-off identity

On all 337 cases (the implementer's 203 and this grid's 134 before N9): verified binary with
`R11U575_OFF=1` = pristine bytes; with `R11V575_OFF=1`, and with both R11V575 switches = the
implementer's binary bytes.

On/off scan of the verified binary (`onoff3.py`: every row of both suites in both modes and every
probe case, fence-filtered; 42992 rows, three runs each): 137 rows differ under `R11U575_OFF`
(the implementer's 56 rows, unchanged, plus 44 cases of tests/probe/r11u575repro and 37 of
tests/probe/v11u575repro); 0 rows differ under `R11V575_OFF` (the fix moves no gate row: its
cells are evidence under tools/probe, each NOT_EQUAL on another rule). d01 d03 d11 d12 c08 of
law 497 keep pristine's bytes.

## Rows that stay not equal (point 4 of the brief), each changed object against golden

- Rggen: 13 objects change (a fold's ref_typespec actual, 64:15 → 52:5, in 13 rggen_or_reducer
  instances): all 13 now equal golden's.
- MultiDimParamFuncCall, packed_func_formal_elem_width, const_func_case_chain, FuncInModule:
  new 0. Probe rec_p2_n4, m_sat_13x, v3_retlast, v4_single, v8_postzero, v_iface_chain: new 0.
- ParamUnpacked2DDefault, func_unpacked_table_param, param_2d_unpacked_default_map: the run now
  reaches a second `for (int unsigned i = ...)` loop and stamps its `i = 0` (golden has the
  stamp; pristine had none), but golden's stamp points at the FIRST loop's `int unsigned`:
  `evalStmt`'s for arm enters the loop variable with `local_vars.emplace` (ExprEval.cpp:8215,
  8227), which keeps the first same-named entry. One field wrong where the object was missing:
  residue of law 497's typespec choice, not taken.

## Residues

1. Law 497/521 trigger: a typedef dimension call golden never runs (struct/union member,
   unused, net-only typedef) is replayed and stamped with a literal condition (s02 t05 t07).
2. Same-named loop variables: golden types the second loop's literals with the first loop's
   declaration (ExprEval.cpp:8215/8227).
3. A stamp golden reuses inside an elaborated range carries the instance name (R if_r05,
   N9 *_tn): name / parent residue.
4. A typedef range's `func_call` has no `vpiFunction` in ours (t01).
5. Law 2: widths over 64, part / indexed part selects, override actuals.

## Gate (verified binary)

`tests/sweep.sh`, the verified binary, baselines of d681f6e1c: exit 0.

    probe       regressions=0 conversions=28 changes=1 only-fresh=160 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Movers: the 28 rggen probe cells STRICT_NOTEQUAL line → EQUAL, v_iface_chain line(2) → line(1)
(CHANGE), FuncInModule default/testflags STRICT_NOTEQUAL → CMP_EQUAL, func_upto default/testflags
CMP_NOTEQUAL → CMP_EQUAL; only-fresh = 107 cases of r11u575repro (105 EQUAL, 2 SNE) and 53 of
v11u575repro (43 EQUAL, 10 SNE). The one testflags TIMEOUT (Google) is the baseline's row.

No machine path in any file of this directory; drivers take locations from the environment
(`ROOT`, `PRIS`, `PAT`, `JOBS`, `UHDM_DUMP`, `GATE`).
