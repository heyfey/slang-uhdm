# v11u534 — verifier of pass 534: § mdimRefConcatKeepsRef534, § strParamOvValue534, § constCastIsCastOp534, § elabArrayVarAttrs534

Verifier pass for r11u534. Base d56b7638f (v1.88 matrix). Direction in every
note: golden = Surelog v1.88 (`-`), ours = slang-uhdm (`+`).

## Verdict: ACCEPT-WITH-FIX

What I reproduced: all 71 cells of the implementer's grid (tools/probe/r11u534repro/README.md)
match my run on both binaries, with the same CMP, strict and Yosys verdicts. My dump-diff
line counts come out exactly 2 lower in every cell, because my counter skips the two
`---`/`+++` header lines.

Breaks and gaps that the verifier fixes close. All three are new switches inside pass 534:

| fix | switch | site | what broke / was missed | cases |
|---|---|---|---|---|
| § strParamOvValue534: raw literal text | R11V534_STRRAW_OFF | src/ParamEmit.cpp (the § strParamOvValue534 arm) | Surelog's string Value holds the RAW characters of the literal with escapes unexpanded, 8 bits per raw character (`"a\tb\"c\\d"` -> STRING:a\tb\"c\\d size 80). The law wrote slang's interpreted value (size 56). Through a parameter reference (t15) the law made pristine's wrong cell worse (DD4 -> DD8). The fix follows the actual through bare parameter names to its string literal and takes `getRawValue()`. | strov t02, t15, t16, t17 |
| § mdimRefConcatKeepsRef534: chains | R11V534_MDIMCHAIN_OFF | src/ParamEmit.cpp (the law's predicate) | in `C = B`, `B = A`, A a concatenation, golden keeps `ref_obj B` at C as well. The law required the referenced parameter's own initializer to be the concatenation, so C still folded. The fix walks bare multi-dimensional names (up to 8 hops) to the concatenation. A one-dimensional link in the chain still abstains (m19). | mdim m03, m17 |
| § constCastIsCastOp534: syntax view | R11V534_CONSTSYN_OFF | src/TypeEmit.cpp (emitSyntaxExpr SignedCastExpression) | a `const'(x)` that reaches the syntax emitter (a generate-block continuous assign) still came out as `$const`. The fix gives it the same vpiCastOp operation over its operand. | ccast k06 (now equal), k14, k15 (improved) |

## Switch-off identity (database md5)

| set | R11U534_OFF=1 vs pristine | each R11U534_<LAW>_OFF alone | R11V534_OFF=1 vs the implementer's binary |
|---|---|---|---|
| grid: implementer's 71 cases + my 63 | 134 / 134 identical | each moves only its own law's cases | 134 / 134 identical |
| 20 random single-file probe cases | 20 / 20 identical | 20 / 20 identical | — |
| 20 random uhdm2rtlil rows, both modes (40 databases; same work directory, old output deleted first) | 40 / 40 identical | 40 / 40 identical for each of the 4 switches | — |

## Attack grid (63 cases, tools/probe/v11u534repro/cases → the 36 that are now EQUAL moved to tests/probe/v11u534repro/cases)

The verdicts are pristine d56b7638f / the verified binary. Pristine-right -> patched-wrong cells after the fixes: **0**.

| axis | cases | pristine -> verified |
|---|---|---|
| mdim: chains of three, top and child | m03, m17 | CMP! -> EQUAL (after the fix) |
| mdim: an override actual through the reference (`leaf #(.S(P))`), an interface | m14, m16 | CMP! -> EQUAL |
| mdim: the child overrides P (m01), the child overrides Q (m02), the middle of a chain overridden (m18), a one-dimensional middle link (m19), a 1-range reference (m04) or source (m05), unpacked dims (m06), a package (m07), a replication source (m11) | 9 | unchanged (the law abstains), pristine residues |
| mdim: a body localparam (m08), two instances (m09), a multi-operand concatenation (m10), a module typedef (m12), a generate child (m13), 3 packed dims (m15) | 6 | the reference now reads golden; the residue left is the cont-assign fold `o = P` (golden BIN at the cont_assign; pass 534's w25 family) or typedef ranges |
| strov: empty string, raw escapes `\t \" \\ \101`, two levels, a body parameter (positional), a concatenation actual, a generate instance, two string parameters plus an int, a package parameter actual, `$display` use, an interface | t01 t02 t05-t08 t10 t11 t13-t17 | CMP! -> EQUAL |
| strov: controls (an untyped default, the same text as the default, a bit-vector parameter) | t03 t09 t12 | EQUAL / EQUAL |
| strov: defparam | t04 | residue: golden STRING:via defparam; ours keeps the default (`overridden` is false for a defparam, so the law abstains) |
| ccast: if condition, operation operand, case selector, widening, select operand, task argument, a module that is never instantiated, a generate block | k01 k03 k05 k06 k09-k12 | CMP! -> EQUAL |
| ccast: `const'(const'(a))` (k02), `const'(signed'(a))` (k08) | 2 | residue: the inner cast carries a ref_typespec golden lacks |
| ccast: `signed'(const'(a))` | k07 | unchanged residue |
| ccast: a parameter operand `const'(P)` | k04 | residue: golden keeps the cast operation over ref P; ours folds `UINT:5` (the c04 family) |
| ccast: a gen-if condition `const'(P) == 1` | k13 | residue, a Surelog quirk: golden elaborates the ELSE branch |
| ccast: a gen-for `const'(a[i])` | k14 | CMP! -> CMP= S!: in the elaborated `g[i]` scope the operand's names are bare (`a`, `i`) where golden writes `work@dut.g[0].a` |
| ccast: a generate block nested operand | k15 | DD36 -> DD2: `vpiActual` is missing on `a` inside `a + b` (the pristine dump lacks it too) |
| attr: several declarators, an initializer, two instances, `bit` with packed and unpacked dims | r03 r05 r09 r10 | CMP! -> EQUAL |
| attr: controls (a net array, packed only, a reg 2D unpacked array, a struct array) | r01 r02 r07 r11 | unchanged, no break |
| attr: a generate block | r04 | residue: golden puts the attribute on the gen-scope array_var AND on the always_ff assignment; ours on neither (a separate gen-scope site) |
| attr: a queue `int q[$]` | r06 | residue: the queue's array_var is built at another site |
| attr: an interface | r08 | residue, pre-existing (49 lines) |
| attr: an output port array | r12 | residue, a port (the law abstains, as in a06) |

## Residues ranked (first differing object, golden / ours)

1. mdim m08 m09 m10 m13 m15 (and the implementer's w25): the cont-assign fold of a multi-dimensional parameter `o = P`. Golden writes an unlocated BIN constant at the cont_assign; ours writes the parameter's located UINT constant with a ref_typespec.
2. lrm_parameter_signed (implementer's sgn g01-g09, not taken; no cheap single site). There are two objects. (a) The elaborated default of an implicitly typed `parameter signed K = -2` is golden INT:-2 size 32 with a ref_typespec to the int_typespec; ours writes size 64 and no typespec. (b) The override `#(.K(-7))`: golden INT:-7 vpiConstType 7; ours UINT:0 vpiConstType 9 with decompile -7. The decompile carries -7 while the value reads UINT:0, so the value is rewritten after the override render in emitParameters (src/ParamEmit.cpp, override arms near the `bareDecOv8` block). That writer was not located.
3. ccast k04 (and the implementer's c04): `const'(P)` with P a parameter. Golden keeps the operation over ref P; ours folds the constant.
4. ccast k14: names inside a syntax-view cast in an elaborated gen-for scope are bare.
5. strov t04: a defparam string override.
6. attr r04 (generate block), r06 (queue), r08 (interface), r12 (port).
7. ccast k02, k08: the inner nested cast carries an extra ref_typespec.
8. ccast k13: Surelog's gen-if takes the else branch for `const'(P) == 1` (a Surelog quirk, not reproduced).

## Gate on the verified binary (base d56b7638f, against the control rows of d56b7638f)

| stage | result |
|---|---|
| probe (full tests/probe) | 35001 control rows: 0 moved; 76 new cases (40 r11u534 + 36 v11u534) all EQUAL strict-equal; totals EQUAL 31981, STRICT_NOTEQUAL 2088, NOT_EQUAL 1008 of 35077 |
| uhdm2rtlil corpus, both modes (3066 rows) | 6 moved, all to CMP_EQUAL strict-equal: lrm_const_cast, mem_decl_attrs, string_param_with_space × default/testflags; 0 moved away |
| Surelog suite minus the fenced tests, both modes (1758 rows) | 0 moved |
| sv-tests (all) | 2346 rows: 0 moved (EQUAL 1936, BOTH_REJECT 302, SURELOG_ONLY 76, SLANG_ONLY 18, SURELOG_CRASH 7, DIFFERENT 5, TIMEOUT 2, as in the control) |
| downstream (full stage) | 1533 rows: 5 moved, all EQUIVALENT -> IDENTICAL (ibex_dummy_instr, ibex_if_stage, lrm_const_cast, mem_decl_attrs, string_param_with_space); 0 moved away; IDENTICAL 1366, EQUIVALENT 68, DIVERGENT 21, STATUS_DIFF 10, SLANG_REJECT 66, SURELOG_FAIL 2 |

Binaries: pristine d56b7638f md5 7ebc287a; the implementer's patch 9b8733e5; verified 504e9c0e.
