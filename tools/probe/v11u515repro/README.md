# v11u515 — verification of pass 515 (§ paramFoldRetTs515)

Base 74db0c453 (v1.88 matrix). Implementer patch /tmp/r11u515.patch (r11u515), applied clean; verified
patch /tmp/r11u515.verified.patch = `git diff 74db0c453` of this tree. Binaries: pristine = the master's
pris_74db0c453.bin; implementer = this tree with the patch alone; verified = this tree (frozen copies; Release,
in-tree deps). Verdict = uhdm-cmp, then uhdm-strictcmp, golden = Surelog v1.88 (`-parse -nobuiltin -nocache
-sv dut.sv -mt 0 -mp 0`, the check_probe.py arguments).

## Verdict: ACCEPT-WITH-FIX

The implementer's numbers reproduce: grid P 9 NOT_EQUAL -> EQUAL (p01 p02 p03 p06 p07 p08 p09 p13 p15), p04 p05
STRICT line, p10 p11 p12 p16 unchanged; CA every cell kept its pristine verdict; uhdm2rtlil func_tern_hint d/t and
Surelog RepeatStmt d/t, FuncStatic d/t -> CMP_EQUAL strict equal; R11U515_OFF byte-identical to pristine.

One break (pristine EQUAL, implementer NOT_EQUAL): A a47, a `defparam a.P = 11` on `parameter P = f(3)`. slang
keeps the default initializer and sets the defparam's value (third_party/slang/source/ast/symbols/ParameterBuilder.cpp:276-285),
so the replay folded the call and the law typed the defparam's constant with f's return type (size 4). Two
wrong objects on wrong cells, same mechanism: the fold was keyed by the parameter's location only, so every
instance of a definition took the first instance's fold. `child #(.P(200))` beside a default `child` (a15, a44) got
the default instance's typespec on the override's 200; `child #(.W(12))` (a01, a43) took `W=4`'s width.

## Verifier clauses (all `fixOn(515, ...)`; R11V515_OFF gives the implementer's bytes)

| clause | switch | site | rule, golden cases |
|---|---|---|---|
| instPath | R11V515_INSTPATH_OFF | src/TaskFuncEmit.cpp `foldsAt515` | the fold is looked up by parameter location AND elaborated scope (`work@` + slang hierarchical path of the parameter's instance or generate block, matched to the scope's full name). An instance whose parameter took an override has no fold, and keeps its untyped value. A a01 a15 a43 a44 (elaborated tree now right), a37 a24 |
| defparam | R11V515_DEFPARAM_OFF | src/TaskFuncEmit.cpp `Trig497::handle(ParameterSymbol)` | a parameter in the instance body's `hierarchyOverrideNode->paramOverrides` (defparam) is not recorded. A a47 (the break), a49 |
| caFold | R11V515_CAFOLD_OFF | src/ModuleEmit.cpp emitContAssigns, the "CONST-FUNCTION-initialized params keep the def CA share" guard | the implementer's first residue. v1.88: when evalFunc finishes, the untyped parameter holds its constant, and writeCont_assign reduces `assign y = P;` to a fresh elaborated cont_assign with adjustSize's copy (third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2251-2281). For a parameter of an instance body (not a package) that is untyped, not overridden and whose whole initializer is one non-system call, the guard no longer blocks the fold. The implementer's CA copy-typing loop then types the copy. r11u515 CA p01 p02 p03 p06 p07 p08 p09 p13 p15, C c02..c97 (26 cells) |
| caDefparam | R11V515_CADEFPARAM_OFF | same guard | a defparam'd instance parameter folds too, untyped (golden: the defparam value at the default's span, size = Lhs width). C c47 c49 c98 |

## Attack grid (98 cases; EQUAL ones in tests/probe/v11u515repro/cases/{A,C}, the rest in tools/probe/v11u515repro/cases)

A = P read by a generate condition (the implementer's P shape); C = the same functions with `assign y = P;`, plus
c90-c98 (narrow/wide Lhs, child-instance net, `P + 1`, part-select Lhs, generate-scope CA, int Lhs, variable Lhs,
defparam). Axes: `f =` vs `return expr` vs `return local`, own name then `return`, int/integer/byte/bit/int
unsigned/logic scalar/64/100-bit/signed/typedef/struct/enum/real/string returns, for loop, nested call, recursion,
$unit and package (imported) functions, static functions, interface, generate loop instances, two-level
hierarchy, width-parameterised return type over two instances, `#()` overrides, defparams, parameter-valued
arguments, signed/ranged parameter abstains, class static call, class-local parameter.

| pristine | implementer | verified | A | C | cases |
|---|---|---|---|---|---|
| EQUAL | NOT_EQUAL | EQUAL | 1 | 0 | a47 (the break) |
| NOT_EQUAL | EQUAL | EQUAL | 27 | 3 | a02 a03 a05 a08 a09 a10 a12 a13 a17 a18 a19 a20 a21 a24 a25 a26 a30 a31 a32 a33 a36 a37 a38 a39 a41 a45 a46; c20 c93 c94 |
| NOT_EQUAL | NOT_EQUAL | EQUAL | 2 | 29 | a34 a49; c02 c03 c05 c09 c10 c12 c13 c17 c18 c19 c24 c25 c30 c31 c32 c33 c37 c39 c41 c45 c46 c47 c49 c90 c91 c92 c96 c97 c98 |
| NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | 19 | 17 | residues below |
| EQUAL | any | not EQUAL | 0 | 0 | no break left |

Implementer's 32 cases on the verified binary: P as claimed (10 EQUAL, p04 p05 STRICT line, p10 p11 p12 p16
NOT_EQUAL); CA 12 EQUAL (p01 p02 p03 p05 p06 p07 p08 p09 p11 p13 p14 p15), p04 STRICT line, p10 p12 p16
NOT_EQUAL. The 13 judge-equal CA cases moved to tests/probe/r11u515repro/cases/CA with LAW files.

## Residues, ranked (first differing object, golden vs ours; none is a pristine-right cell)

1. int-returning function whose value is a product (a04 a40 `return t` / `return x*2`; c04 c38 c40): golden
   INT (vpiConstType 7), ours UINT; in the CA form ours shares P's constant (size 32) where golden copies it at
   the Lhs width (8). `f = x*2` (a38) and `x + 1` (p03, a39) are equal: the constant type follows Surelog's
   reduce of the stored expression, not the declared type.
2. CA in a generate scope reading a module parameter (c95 `if (1) begin : g assign y = P; end`): golden types the
   copy with `ref_typespec (work@dut.g)`, size 8 at the reference span; ours UINT size 64 untyped.
3. Recursion (a11, c11): the first diff is the in-body `return 1` constant typed by the return type
   (§ evalFuncLocalLitTs497's face; the replay does not reach recursion). P is typed right.
4. typedef'd return (a06, c06): the elaborated tree is equal; the weakly-referenced tail differs (golden lists the
   evalFunc intermediate constant and a `w_t` clone carrying vpiTypedefAlias; ours a clone with vpiInstance).
5. Width-parameterised return over instances (a01 c01 a43): the elaborated values and widths are now right; the
   remaining diff is `vpiOverriden:1` on the overridden W (pre-existing on both binaries) and the tail.
6. Overrides, pre-existing on all three binaries: a15 a35 a44 c15 c44 (override constant size 64 vs ours 32),
   a16 c16 (`#(.P(300))` into an 8-bit Lhs: golden masks to 44, ours 300), a48 c48 (override actual is a call:
   size 32 vs 4).
7. Abstains and other faces: a27 c27 (`localparam signed P`), a28 c28 (`localparam [3:0] P`), a22 c22 (real), a23
   (string), a29 c29 (`C::f(3)`: golden keeps the func_call), a07 c07 (struct return: golden keeps `f(3)`
   unfolded), a14 (an unrelated cont_assign constant size 64 vs 8 in the interface's generate block), a42 (generate-
   loop parameter: the implementer's p12 face), c08 (enum CA: golden copy size = Lhs width 8, ours 2).
8. The implementer's residues p10 (call under an operator), p11 (package parameter in a generate condition), p12
   (generate-scope parameter), p16 (signed -1) stand; the CA residue is fixed (caFold).

## Every verifier edit (for the merge with § evalFuncParamFoldSize516)

src/TaskFuncEmit.cpp, all at § paramFoldRetTs515's site, four hunks, no change to the implementer's lines except
the lookup:
1. `Trig497::handle(const ParameterSymbol&)` (src/TaskFuncEmit.cpp:11152-11168): `dp515` (R11V515_DEFPARAM_OFF),
   one more condition on the implementer's `pas.emplace_back`.
2. after `folds515` (src/TaskFuncEmit.cpp:11323-11343): `path515v`, the map `foldsAt515` keyed by
   (location key, scope full name), the lambda `scopePath515`.
3. in the replay loop, after `folds515.emplace` (src/TaskFuncEmit.cpp:11381-11385): the same entry into `foldsAt515`.
4. in the param_assign post-pass (src/TaskFuncEmit.cpp:11777-11785, 11799): a local copy `fw` of the found entry,
   replaced by the `foldsAt515` entry of this scope when `path515v` (no entry: skip); `ownerTs` and `who` read `fw`.

src/ModuleEmit.cpp (src/ModuleEmit.cpp:49927-49972), emitContAssigns' untyped-param arm, inside the lambda of the
"CONST-FUNCTION-initialized params keep the def CA share" guard: an early `return false` for the law's shape
(R11V515_CAFOLD_OFF) and for a defparam'd instance parameter (R11V515_CADEFPARAM_OFF). The implementer's CA
copy-typing loop then types the folded copy unchanged.

## Switch-off identity

- R11U515_OFF=1 on the verified binary vs pristine: byte-identical on the 98 attack cases and the implementer's
  32, and on 58 databases from 20 random uhdm2rtlil names (both modes) + 20 random probe cases (seed 515), same work
  directory, old output deleted first.
- R11V515_OFF=1 on the verified binary vs the implementer's binary: byte-identical on the same 130 cases and the
  same 58 databases.

## Gate (verified binary vs the HEAD control rows)

Verified binary vs the master's HEAD control rows (scratchpad v515/*.csv). Fenced names were dropped from the
Surelog-suite, uhdm2rtlil and sv-tests lists by word boundary before dispatch.

| stage | rows | moved away | moved toward |
|---|---|---|---|
| probe (tests/probe, check_probe.py) | 33667 common + 87 new | 0 | 0; new: r11u515repro 22 EQUAL + 3 STRICT_NOTEQUAL (P p04 p05, CA p04: line), v11u515repro 62 EQUAL |
| uhdm2rtlil, both modes | 3066 | 0 | 2: func_tern_hint d/t CMP_NOTEQUAL -> CMP_EQUAL strict equal |
| Surelog suite minus fenced, both modes | 1758 | 0 | 4: RepeatStmt d/t, FuncStatic d/t CMP_NOTEQUAL -> CMP_EQUAL strict equal |
| sv-tests | 2346 | 0 | 2: chapter-13/13.4.3--const-function.sv, hdlconvertor_std2017_p328.sv DIFFERENT -> EQUAL strict equal. generated/rsd/rsd.sv control TIMEOUT -> SURELOG_CRASH (= results/golden_svtests.csv; Surelog side, machine load) |
| downstream (uhdm2rtlil plugin, --jobs 2, EQUIV_MEM_GB=6) | 1533 | 0 | 0 (IDENTICAL 1318, EQUIVALENT 88, DIVERGENT 37, STATUS_DIFF 22, SLANG_REJECT 66, SURELOG_FAIL 2) |

Converted rows to promote: uhdm2rtlil func_tern_hint default/testflags, Surelog RepeatStmt default/testflags,
FuncStatic default/testflags, sv-tests chapter-13/13.4.3--const-function.sv and
generated/hdlconv_std2017/hdlconvertor_std2017_p328.sv. Of these, the two sv-tests rows were not in the implementer's
claim (it ran no sv-tests stage; whether they convert on the implementer's binary alone was not measured). No
uhdm2rtlil or Surelog-suite row converted beyond the implementer's six.
