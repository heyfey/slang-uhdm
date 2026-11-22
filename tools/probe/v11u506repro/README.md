# v11u506 — verification of pass 506 (§ paramSizeCastLogicTs506, § dottedSizeCastLogicTs506, § paramSizeCastNoParamTs506, § paramSizeCastMasks506, § pkgSizeCastRefBindsRhs506)

Base a5c4abd49 (v1.88 matrix, passes 494 to 504 landed). Implementer's patch r11u506 (95 files) applied clean with
`git apply -3`; no edit to results/*.csv, no fenced name in any file. TRUE pristine binary built from the clean
worktree before the patch (md5 78dce7da74e69ab830f04a8771ff6250), patched binary built in the same tree after
(md5 0996451217613831e6ca994ae989a1e9). The implementer's reference pristine /tmp/pris_a5c4abd49.bin no longer
exists; every number below is TRUE pristine vs patched, both run here.

## Verdict: ACCEPT

No pristine-right -> patched-wrong cell on 153 new attack cases, on the implementer's 45 grid cells or on the
2075-case probe set (every probe case whose sources contain `[A-Za-z_][A-Za-z0-9_.]*'\(` plus the implementer's
three lists): 226 toward golden, 0 away. Every headline number reproduced. `R11U506_OFF=1` is byte-identical to the
true pristine on every database measured (2075 probe, 7 tools/probe grid cases, 12 VX cases, 8 Surelog, 60
uhdm2rtlil). No source change.

Sources re-read: third_party/Surelog/src/DesignCompile/CompileExpression.cpp:3254-3326 (bare value parameter:
`component->getParameterMap()` at :3276, `compileExpression(..., Reduce::No)`, the `[P - 1 : 0]` range),
:3327-3421 (`Cfg.M'(x)`: dotted whenever the base is a value parameter, an instance up to 8 levels holds its value,
or compileTypespec answered null / struct / union / unsupported); CompileHelper.cpp:197-213 (an import copies the
package's parameters into the importing scope unless the scope declares the name itself).

## Reproduction (true pristine vs patched)

| set | rows | pristine -> patched | claimed | note |
|---|---|---|---|---|
| implementer grid in tests/probe (r11u506repro) | 38 | EQUAL 4 -> 40 (36 N>E), NOT_EQUAL 34 -> 0, STRICT 0 -> 2 (d01, d04) | 36 E + 2 S; OFF: 4 E, 34 N | reproduced |
| probe cluster (cl_probe.txt) | 93 | 42 moved: N>E 38, N>S 4; 51 stay N | 42 (38 + 4) | reproduced |
| probe boundary (boundary.txt) | 294 of 300 | N>E 2; E 264, S 18, N 13 -> 11 | 2 moved | 6 rows are cases of passes 505/508, absent at this base |
| probe castnames.txt | 816 of 817 | 43 moved: N>E 41, N>S 2 | 43 (41 + 2) | 1 row (v11u508repro) absent at this base |
| probe, every cast-bearing case + the lists + both passes' cases | 2075 | EQUAL 1446 -> 1656, STRICT 121 -> 137, NOT_EQUAL 508 -> 282; 226 toward, 0 away | — | the 692 cases outside every list: 0 moved |
| Surelog Earlgrey_0_1, Kmac, Rggen, StructParamFieldRange x 2 modes | 8 | Kmac d/t CMP_NOTEQUAL -> CMP_EQUAL; 6 stay CMP_NOTEQUAL | Kmac both | reproduced (fence check: none of the 4 names fenced) |
| uhdm2rtlil cluster x 2 modes | 26 | 18 CMP_NOTEQUAL -> CMP_EQUAL: the 9 named tests both modes | 9 x 2 | reproduced |
| uhdm2rtlil 20 random rows x 2 modes (uhdm2rtlil_rnd20.txt) | 40 | verdicts identical; 34 databases (6 SLANG_REJECT) byte-identical | — | |
| sv-tests sv30.txt | 30 | verdicts identical (EQUAL 18, STRICT_NOTEQUAL 3, DIFFERENT 1, BOTH_REJECT 6, SLANG_ONLY 1, SURELOG_ONLY 1) | identical | reproduced |

Of the 309 probe databases the law changes, 226 move verdict, 82 stay NOT_EQUAL (their first divergence moves off
this law's `logic_typespec` head in 52, stays the same object in 17, moves to a fold constant/operation in 13) and
1 stays EQUAL with different bytes (VC/c16_func_arg, both equal under both comparators).

## Switch-off identity (true pristine vs patched with the switch set; same work-directory path, old output deleted)

| set | R11U506_OFF=1 | one switch alone (identical to pristine / identical to law) |
|---|---|---|
| probe set, 2075 cases | 2075 of 2075 | — |
| grid G = 38 implementer + 141 attack + 20 random probe cases (probe_rnd20.txt) = 199 | 199 of 199 | PARAMCASTTS_OFF 151 / 65, DOTCASTTS_OFF 62 / 176, CASTNOPTS_OFF 43 / 189, CASTMASK_OFF 42 / 182, PKGREFRHS_OFF 42 / 189 (law vs pristine: 42 identical); the 20 random cases 20 of 20 under every switch |
| implementer's 7 tools/probe cases (B b13 b18 b22 b25 b28 b32, D d06) | 7 of 7 | — |
| attack batch VX, 12 cases | 12 of 12 | — |
| Surelog 4 tests x 2 modes | 8 of 8 | — |
| uhdm2rtlil 33 tests x 2 modes | 60 of 60 databases (6 SLANG_REJECT) | — |

Every switch is live (each one alone changes 10 to 134 of the 199 databases against the law binary).

## Attack grid (tests/probe/v11u506repro/cases, 126 judge-equal; tools/probe/v11u506repro/cases, 27 residues)

Golden = Surelog v1.88. E = EQUAL, S = STRICT_NOTEQUAL, N = NOT_EQUAL; pristine > patched.

| group | axis | cases | cells |
|---|---|---|---|
| VT | parameter type and width: integer, logic [7:0], logic [31:0], bit [5:0], shortint, longint, byte, logic signed [7:0], bit, int unsigned hex; widths 1, 32, 33, 64, 65, 100, wider than the destination; untyped sized default, untyped body parameter, body localparam logic, header localparam, `$clog2` default, two parameters, long upper-case name, the name also used in the port ranges | 25 | N>E 25 |
| VC | contexts: always_ff, always_comb, always @* if, concatenation, ternary arm and condition, `W'(W'(a))`, `W'(int'(a))`, `int'(W'(a))`, `signed'(W'(a))`, sum, shift, case selector, for loop, task, function argument, function local, initial, replication, part-select operand, `~`, reduction, comparison, net declaration assignment, variable initializer, named begin in always_ff and in a function, multiplication, parameter initializer, packed range, port connection, parameter override, localparam fold, index | 34 | E>E 2, N>E 28, N>S 2, N>N 2 |
| VG | generate: for, case, if-else, nested if, unnamed if, generate-local localparam, genvar width, always in generate, module function called from generate, two-iteration for | 10 | E>E 8, N>E 1, N>N 1 |
| VP | packages: explicit header import, two packages, function-local import, package-to-package import, package localparam in a package function, package parameter initialized by a cast, function called through an import, module parameter shadowing an imported one, file-scope import used in a module function, two package functions, package and module listing the same cast, `$unit` parameter, package task | 13 | E>E 1, N>E 9, N>N 3 |
| VI | interface function, interface always_comb, program, class parameter in a method, class localparam, class method reaching a package parameter, interface-port `bus.W'(a)`, module-local parameterized class | 8 | E>E 1, N>E 4, N>N 3 |
| VO | two instances with different W, positional override, defparam, fold with two overrides, parameter passed down a chain | 5 | N>E 5 |
| VS | masking and sign: `-8'sd3`, `8'sd127`, W = 1, 16 (no mask), 32, 33, 63, 64, 65, unsized `'1`, decimal, x/z literal, wider than the literal, `-1`, parenthesized sum, narrower destination, signed port operand, parameter operand, negative parameter operand, always_comb fold | 20 | N>E 13, N>N 7 |
| VD | dotted `Cfg.M'(x)`: always_ff, function, generate for, generate case, concatenation, ternary, nested inside a bare cast, two members, always_comb fold, three-level `Cfg.sub.M`, imported package localparam base, module localparam struct base, two instances with different overrides, package function, interface, width 1 fold, function in generate-if of an overridden child | 17 | N>E 7, N>S 6, N>N 4 |
| VN | § paramSizeCastNoParamTs506 boundary: computed parameter cast only in a module function, only in a module-local class, default-less parameter, bare then paren cast, paren then bare, only in generate, computed body localparam in always, two instances, interface | 9 | E>E 1, N>E 5, N>N 3 |
| VX | interface-port dotted fold, generate-local struct localparam base, dotted cast in a parameter default, enum-typed width parameter, package function under a file-scope import, interface computed localparam, `logic [3:0]` parameter valued 15, package parameter initializer cast plus module cast, dotted cast in a task, dotted fold wider than the destination, `W'(V)` with V wider than W, two modules both declaring W | 12 | N>E 8, N>N 4 |
| total | | 153 | 113 toward (105 N>E, 8 N>S), 0 away, 13 E>E, 27 not equal on both |

All 13 E>E cells are byte-identical pristine vs patched except VC/c16_func_arg (equal on both).

## Residues (patched binary, first differing object, LHS golden; ranked by cases)

1. Fold of a size cast whose operand is negative, signed, x/z, unsized or wider than 64 bits (VS s01 s02 s09 s10
   s12 s14 s19, 7 cases; the implementer's R7 b32): golden keeps the elaborated cont_assign `W'(...)` unfolded
   (operation 67) or folds to another constant than ours. § paramSizeCastMasks506 handles only the unsigned
   literal tree below 64 bits.
2. Strict `fullname` of the width ref_obj (VC c10, c24; VD d05 d06 d07 d08 d11 d12: 8 STRICT_NOTEQUAL; the
   implementer's R1 d01, d04): golden has the elaborated full name where ours has none (net declaration
   assignment c24) and none where ours has one (`signed'(W'(a))` c10, the dotted hier_path in cont assigns).
3. Size cast emitted outside the cast arm of emitExpr: a packed range `logic [W'(7):0]` (VC c30, ours
   unsupported_typespec) and a port connection `.x(W'(a))` (VC c31, ours integer_typespec): golden builds the
   logic_typespec there too.
4. A top module and a child instance that both declare `W` (VX x12): the top's ELABORATED cast binds the child's
   `W` (stale scope of § castSizeElabScopeBind57, ours int_typespec (W) at the child's parameter, UINT:4);
   § paramSizeCastLogicTs506 abstains correctly on the foreign home and the old § castTgtDefaultIsLiteral arm takes
   the wrong parameter. Present in pristine (same object), not this law's change.
5. Paren spelling `(W)'` beside a bare `W'` (VN n04, n05; the implementer's R2): golden int_typespec (W) at the
   paren cast.
6. Generate scopes: a generate-local localparam as width (VG g06) and a generate-local struct localparam as
   dotted base (VX x02): golden builds the logic_typespec (the generate block's component holds its own
   parameters); the bare law abstains in every generate scope. A dotted cast in always_comb inside a generate-if of
   an overridden child (VD d17): ours unsupported_typespec (Cfg.VLEN).
7. Package scope: a package function under a FILE-scope import of another package (VX x05): golden
   unsupported_typespec (W) (the import is not copied into the package's map), ours the law's logic_typespec
   (pristine had another wrong logic_typespec at the same object: the law's predicate over-reaches here,
   `hs.kind == Package` without checking that the import is inside the package); dotted cast in a package
   function (VD d14, golden LHS null); package parameter initialized by `W'(lit)` (VP p06, golden extra
   ref_typespec on the folded constant).
8. Single cases: three-level `Cfg.sub.M'(a)` (VD d10, law abstains, golden logic_typespec); struct-pattern
   override of a dotted base (VD d13, the implementer's R8); class parameter in a class method (VI i04, head moved
   on to the class_typespec of the variable); class method reaching a package parameter (VI i06, golden
   unsupported_typespec, identical pristine/patched); interface-port `bus.W'(a)` (VI i07, VX x01: pre-existing
   interface_typespec head, identical); function-local import (VP p03, golden `begin` head); module parameter
   shadowing an imported one (VP p08, module_inst head); computed parameter cast in a module-local class (VN n02,
   head moved from the parameter typespec stamp to the cast's unsupported_typespec).

## Files

- tools/probe/v11u506repro/probe_set.txt: the 2075 probe cases of the stage-4 run; probe_rnd20.txt,
  uhdm2rtlil_rnd20.txt: the random rows.
- tools/probe/v11u506repro/tools/: gen.py, gen2.py (the attack cases), probeset.py (the cast-bearing set; fenced
  paths dropped by word boundary before any file is opened), runp.sh, rung.sh (the probe and corpus drivers; they
  source this verifier's scratch env file), cmpcsv.py, heads.py.
