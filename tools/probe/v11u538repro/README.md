# v11u538: adversarial verification of pass 538 (r11u538)

Base 1254ec2e8 (the v1.88 matrix, passes 494-537), with the implementer's patch applied.
Every number below was measured on that base. Pass 539 (004a09789) landed while this pass ran.
Nothing here was re-measured on 004a09789, and the landing chain re-gates the patch.
Direction in every note: golden = Surelog v1.88 (LHS), ours = RHS.

## Verdict: ACCEPT-WITH-FIX

No cell went from pristine-right to patched-wrong at the case level. Four cells were wrong in
both binaries and were fixed here, because each one is the law's own object read wrong:

| fix | switch | what was wrong | cases |
|---|---|---|---|
| § defparamNegValueKind538: the left operand's kind | R11V538_DPLEFTKIND_OFF | Surelog's binary arithmetic (LValue::plus/minus/mult/div/mod, Value.cpp:1403-1580) takes the type of its LEFT operand. So `-5 * 2` and `-2 - 3` are Integer (golden INT:-10, INT:-5); the shipped law wrote a 64-bit-wrapped UINT. The rule now follows the left operand through parentheses and + - * / % down to a unary minus. | e17, e32, e41, e42, e44 |
| § defparamNegValueKind538: the width mask | R11V538_DPMASK_OFF | The wrapped UINT is also masked to a TYPED parameter's width (`int P`, `0 - 5`: golden UINT:4294967291; the shipped law gave 18446744073709551611). There is no mask at 64 bits (longint, e43). | e16, e40 |
| § unpArrOvParentClone538 / § structOvParentFlat538: the span past a generate scope | R11V538_GENSPAN_OFF | A child instantiated inside a generate scope (the parent found past a dropped path component) keeps the parent Rhs's span (the parent's `p::` prefix), not the actual's span. | a14, a21, a33, a34 |
| § unpArrOvParentClone538: the typespec of the clone | R11V538_OVPARTS_OFF | A clone whose parent Rhs has no typespec (the parent overridden by a literal pattern) gets a ref_typespec named after the child, onto the parent parameter's typespec. | a17 |

Every fix sits inside the law's existing guard, so `R11U538_OFF` still drops everything.

## Reproduction (verified binary against the 1254ec2e8 control rows)

| stage | run | moved toward golden | moved away |
|---|---|---|---|
| probe, full (35613 cases, 57 new) | EQUAL 32570, STRICT_NOTEQUAL 2137, NOT_EQUAL 906 | 0 existing rows changed; the 57 new cases are 55 EQUAL and 2 STRICT_NOTEQUAL (u06 fullname, as claimed; a03 type) | 0 |
| uhdm2rtlil (1533 tests x 2 modes) | 0 rows changed | 0 | 0 |
| Surelog suite (879 tests x 2 modes, the fenced names dropped) | 0 rows changed | 0 | 0 |
| sv-tests (2346) | EQUAL 1936, DIFFERENT 5 | 0 | 0 |
| downstream (1533) | IDENTICAL 1372, EQUIVALENT 63, DIVERGENT 21, STATUS_DIFF 9, SLANG_REJECT 66, SURELOG_FAIL 2 | ibex_core, ibex_cs_registers, ibex_lockstep EQUIVALENT -> IDENTICAL (as claimed); local_param_shadows_import STATUS_DIFF -> EQUIVALENT (not claimed: an unpacked array of structs defaulted to `p::CoproCompInstr` and relayed `.CoproInstr(CoproInstr)`, the law's shape; its database rows stay CMP_NOTEQUAL decompile in both modes) | 0 |

The implementer's grid (23 cases): every cell reproduces as their README states.
The implementer's 18 gate cases: 17 EQUAL, 1 STRICT_NOTEQUAL (u06 fullname).
The downstream verdicts stay as claimed; ibex_top and ibex_top_tracing remain EQUIVALENT.

## Attack grid (pristine 1254ec2e8 / verified; cmp then strict; `=` equal, `!` not)

The pristine binary is wrong on every attack cell except the controls a35 and d02/d06/u15.
The grid below gives the verified binary's verdict.

| group | case | verified | law (switch that changes the bytes) |
|---|---|---|---|
| dp | e12 -5 on signed [7:0], e13 `-X`, e14 `-(5)`, e15 `-8'sd5`, e18 two setters in one defparam, e19 nested path, e20 untyped, e21 integer, e23 `-'sd5`, e25 bit signed [3:0], e26 generate path, e27 `-$clog2(8)`, e28 `(-5)`, e34 `-5.0` into int, e35 two instances one defparam, e37 localparam dependent, e38 `-X` with X unsigned [3:0] | == | DPNEGVAL |
| dp | e16 `0 - 5` int, e17 `-5 * 2`, e32 `-2 - 3`, e40 `0 - 5` signed [7:0], e41 `(0 - 5) * 2`, e42 `-2 - 3` untyped, e43 `0 - 5` longint, e44 `-9 + 2` | == after the fixes (e16, e17, e32 were wrong in the shipped patch) | DPNEGVAL |
| pk | a08 two instances, one overridden `p::B`; a09 three-level relay; a15 instance array; a16 parent instantiated twice with different overrides | == | PKGARRREF (+OVPARENTCLONE) |
| pk | a14 generate relay, a33 two nested generates, a34 generate loop, a17 parent overridden by a literal | == after the fixes (a14 was =!, a17 was !!) | PKGARRREF, OVPARENTCLONE |
| pk | a31 generate relay of a literal default | == | OVPARENTCLONE |
| pk | a19 positional struct, a20 localparam relay, a26 two instances `p::S`/`p::T`, a21 struct in a generate | == (a21 was =! before the fixes) | OVPARENTCLONE, STRUCTOVFLAT |
| pk | a03 array of struct, positional | =! type: the child's `P[1]` bit_select is folded to a constant, not this law's object | PKGARRREF |
| pk | a35 struct relay with a literal parent default (control) | == in both binaries | none |

Residues: wrong in both binaries; cases under tools/probe/v11u538repro/cases. They are ranked by how close each one is to the law:

1. Unary-minus defparam into an UNSIGNED parameter (e10 `int unsigned`, e11 `logic [7:0]`, e24 `-32'd5`), and a unary minus whose value is positive (e31 `-(-5)`), and `-'h10` (e33). Golden is `INT:<value of the expression>`, whatever the parameter's sign. The law requires slang's converted value to be negative and signed, so it abstains here.
2. A defparam together with an instance override (e36): golden INT:-4. The defparam arm runs only when the parameter is not overridden.
3. A defparam of a 64-bit literal (e29, e30): slang truncates `-5000000000` to 32 bits (decompile -705032704); golden keeps -5000000000.
4. `defparam u1.P = N` with `N = -9` (e39): golden keeps the default (UINT:1). Our value is right in kind but not in Surelog's quirk.
5. A localparam in a generate scope defaulted to `p::B` (a32): the law does not reach generate-scope parameters; ours keeps the ref_obj.
6. Unsized or int pattern elements in the cloned tree (a07, a28): golden sizes them at the element width (32, 8); our package listing has 64.
7. A select of the parameter in a module expression (a02, a24, a25, a30): golden substitutes the package constant; ours folds it or keeps the bit_select. This is not this law's object.
8. Package listings that are not this law's: a04 packed element typespec, a05 multi-dimensional ranges, a06 index keys, a11 `B = A` alias (the law abstains: the Rhs is a ref_obj), a12 expression elements, a18 nested struct (STRUCTOVFLAT abstains on a non-constant leaf), a23 enum elements (ref_obj vs constant), a29 `default:` element.
9. e22 (a negative parameter in a range): the first difference is the range constant's INT kind, outside the param_assign.

## Switch-off identity

The .uhdm md5 was taken with the same output path for every run, and the old output was deleted first.

- The 88 grid sources (the implementer's 23 plus 65 attack sources): `R11U538_OFF=1` = pristine on 88 of 88. The four `R11U538_*_OFF` switches together = pristine on 88 of 88. `R11V538_OFF=1` = the implementer's binary on 88 of 88. Each byte change is undone by the switch of its law: DPNEGVAL alone on every dp/dfp case, PKGARRREF/OVPARENTCLONE/STRUCTOVFLAT on the pk/uar cases as the attack grid lists.
- 20 random probe cases: full = OFF = pristine, and `R11V538_OFF` = the implementer's binary, on 20 of 20.
- 20 random uhdm2rtlil rows x 2 modes (38 databases, one SLANG_REJECT): pristine = OFF = all four switches = full on 38 of 38.

`grid2.sh <pristine> <patched> <workdir> <case dir>...` reproduces the attack grid (run it under the heavy lock).
