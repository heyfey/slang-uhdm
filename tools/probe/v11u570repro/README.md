# v11u570repro: verification of pass 570 (§ leftoverSrcMemberTs570, § patNestedMemberReadInPlaceTs570)

Verdict: **ACCEPT-WITH-FIX**. § leftoverSrcMemberTs570 is accepted as it is.
§ patNestedMemberReadInPlaceTs570 typed the nested constant in place when the
override at the instance is a package-qualified name (`#(.P(pk::CFG))`),
where golden leaves it bare (or types it with another typespec); the fix
§ patNestedReadQualOverride570v (`R11V570_QUALOVERRIDE_OFF`) makes the law
abstain there.

Base 2bc4eb997 (d27a84952 plus the verified patch of pass 567). Matrix slang
v12.2, Surelog / UHDM v1.92, uhdm2rtlil v0.71. Direction in every diff:
LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours. The implementer's patch
applied as it is; the rebuilt binary is byte-identical to the implementer's
frozen binary (same md5).

## Reproduction

- The implementer's seven tests/probe cases (FL fl01 fl03 fl04 fl05, NG ng01
  ng03 ng05) are EQUAL on the implementer's binary and on the verified one.
- The implementer's 42 probe movers of law 1 (30 conversions, 12 changes to
  STRICT_NOTEQUAL) reproduce on the verified binary (gate below).
- Switch-off identity: on 126
  sources (every probe mover of the implementer's gate, every case of
  r11u570repro and v11u570repro in tests/probe and tools/probe), the verified
  binary with `R11U570_OFF=1`, and with `R11U570_LEFTSRCTS_OFF=1
  R11U570_NESTEDMEMBERTS_OFF=1`, writes pristine's bytes; with
  `R11V570_QUALOVERRIDE_OFF=1` it writes the implementer's binary's bytes.
  0 mismatches.

## Law 2: what decides the nested constant's typing

The implementer's predicate was "the struct parameter is overridden at the
instance". A grid over the override's form and the read's form
(cases/Q, cases/N; golden's instance param_assign Rhs read object by object)
shows a second axis:

| override at the instance | read `P.a.b` in a localparam | golden nested operation | golden nested constant |
|---|---|---|---|
| bare name (`#(CFG)` imported, `.P(Q)` parent parameter, `.P(LP)` module localparam) | in an expression (`/ 2`) | typed `work@top.u`, size 64 | typed with `b`'s member typespec (the law's stamp) |
| bare name | the whole initializer | as above | typed with `b`'s member typespec, size 32 (ours 64: residue q5) |
| package-qualified (`.P(pk::CFG)`, `#(pk::CFG)`) | in an expression | typed by an unnamed ref, no size (ours `work@top.u`, size 64: earlier divergence on both binaries) | **bare** (the law typed it: x1 x4 x5, N nb01 nb02 nb05 nb07 nb14, Q q2 q4 q7) |
| package-qualified | the whole initializer (`P.a.b`, `(P.a.b)`) | as above | typed with the reading localparam's (or parameter's) declared typespec (`int unsigned` at the localparam), size 32; the law wrote the member's typespec (Q q1 q3 q8 q9 q10, N nb09 nb11 nb12) |
| not overridden | any | bare | bare (implementer's ng02 ng07 ng09) |

So the instance's Rhs is a different object depending on the override's
form: with a package-qualified name it is the clone of the package value
(span of the package localparam, CompileExpression.cpp getValue's
package arm :1116-1160 expands and clone_tree's the package's param_assign
Rhs), which the depth-two walk does not reach with its positional constant
arm; with a bare name it is the override expression's own operation (span of
the override, x3 `12:10`). The exact call path that names the refs
`work@top.u` was not traced; the rule is measured, and only the qualified
side is fixed here (the law abstains); the qualified-whole-initializer
typing with the localparam's typespec is a residue.

Fix § patNestedReadQualOverride570v (src/ModuleEmit.cpp, in the scan of
§ patNestedMemberReadInPlaceTs570): the law abstains when the instance
parameter's initializer (the override expression) is a `::`-scoped name.
Switch `R11V570_QUALOVERRIDE_OFF` (or `R11V570_OFF`). Cells:

| case | pristine | implementer | verified |
|---|---|---|---|
| Q/x1 N/nb01 nb02 nb05 nb07 nb14 Q/x4 x5 q2 q4 q7 (qualified, expression) | NOT_EQUAL, constant bare (right) | constant typed (wrong) | bare (pristine's bytes) |
| Q/q1 q3 q8 q9 q10 N/nb09 nb11 nb12 (qualified, whole initializer) | NOT_EQUAL, bare (wrong) | member typespec (wrong: golden has the localparam's) | bare (pristine's bytes) |
| N/nb16 (= Q/x3), r11u570 NG ng01 ng05, N/nb15, Q/x2 q5 q6, N/nb04 nb13 (bare-name override) | NOT_EQUAL | typed (golden's) | typed, unchanged |

No verdict moves (every qualified cell is NOT_EQUAL on all three binaries,
earlier at the nested operation's ref); the fix removes a wrong stamp that a
later fix of the nested operation would have exposed as a regression.

Other law-2 axes, all NOT_EQUAL on both binaries at an earlier object
(cases/N): defparam (nb03; the law does not fire), a literal-pattern
override (nb06; named operands, the law does not fire), depth three (nb08;
the law does not fire on `P.a.b.c`), a read in a range and a continuous
assignment (nb10; not a parameter initializer, the law does not fire), a
generate loop (nb05), a type parameter beside (nb07).

## Law 1: where it fires

Grid cases/L (struct typedef'd in a package and aliased, an anonymous caller
struct, a nested member `r.X.Y = c.X.Y`, an enum, a packed array, a packed
union, a typedef'd vector member, `r = c`, `r.W = c.W + 1`, two struct
arguments, a cast-pattern actual, a `default:` pattern, a parameter
override, the function in the module, two callers, a read under `if`, a
signed source member, an interface parameter, a localparam plus generate
condition, unpacked structs, caller struct types that do not match the
formal's):

| result | cases |
|---|---|
| NOT_EQUAL -> EQUAL | la04 la07 la11 la12 la13 la14 la17 la19 lb01 (tests/probe) |
| NOT_EQUAL on both, the law's stamp golden's at its object | la03 (golden names the ref `pk`, ours empty: the leftover's parent operation is missing on both binaries, so the law takes the typedef fallback), la15, la18, lb02 |
| NOT_EQUAL on both, the law does not fire | la01 la02 la05 la06 la08 la09 la10 la16 la20 lb03 |
| NOT_EQUAL on both, the law types an object golden does not have | lb04 (the caller struct is another type with a member of the read name: golden writes no leftover on the member at all, ours does on both binaries; the law types that extra object) |

No pristine-right, patched-wrong cell.

### Byte scan: law 1 on against law 1 off

The implementer's gate databases (binary md5 80152299…, identical to the
rebuilt patched binary) against a sweep of the same binary with
`R11U570_LEFTSRCTS_OFF=1` (probe, surelog, uhdm2rtlil, sv-tests; fenced
rows excluded by the harness and every listing filtered through
scripts/fence.py):

- probe: 71 of 37697 databases differ. 45 are the verdict movers (the
  implementer's 42 plus fl01 fl04 fl05). Of the other 26, 5 write
  dump-identical databases on and off and the same bytes when rerun alone
  (serialization noise of the sweep: r11u199verify N n03, r11u307repro NR
  r09 r26, v11u232repro NX nx08, v11u291repro VA va06, v11u307repro VD
  vd23), and 21 are real stamps without a verdict change (r11u109repro
  grid f1 b01-b04 c01-c06, r11u167repro rs r11, r11u180repro S s01,
  r11u195repro S s01, r11u232repro OL ol12, r11v167repro fb b06,
  v11u232repro LX lx00-lx04). Sample: r11u109 f1 b01 (golden's leftover
  `XLEN` 11:50 typed with `user_cfg_t.XLEN`'s int_typespec 3:27: the law
  writes that typespec; golden's ref is unnamed, ours `cfg_pkg`, the
  full-name residue below); v11u232 LX lx00-lx04 move 9830 -> 9506 diff
  lines against golden.
- surelog: 6 rows differ, FuncStructVal and the two targets
  StructParamFuncBodyFieldCompare, StructParamPatternInitCast, both modes.
  FuncStructVal (CMP_NOTEQUAL on both, earlier at a decompile): sampled
  leftovers 71:16, 79:14, 82:12 are typed with the bit_typespecs 180:5,
  196:5, 202:5, exactly golden's at those objects.
- uhdm2rtlil: 1 row differs (lrm_nested_module), dump-identical: noise.
- sv-tests: verdicts identical with the law on and off (0 changes against
  the baseline both ways). Byte attribution not done: a sv-tests database
  embeds its work directory's path (the generated builtin.sv), so all 83
  kept databases differ between two work directories, and a path-normalized
  dump comparison of the 22 kept slang databases was stopped at rsd (its dump
  ran over 20 minutes). Not proven either way at the byte level.

With the switch set, the probe stage reads the baseline on every row but
the cases of this pass (the 42 movers back to their baseline status).

## The 12 rows moved to STRICT_NOTEQUAL

| family | strict difference left | caused or uncovered |
|---|---|---|
| r11u151struct D e02, r11u167repro pc c10 | fullname(22): the law's ref_typespec, golden `work@top`, ours empty | the law's own object: its full-name rule (the enclosing pattern operation's ref's name) does not cover a module-held caller |
| r11u151struct D e07 | fullname(10): the law's ref, golden empty, ours `pk` | the law's own object, same rule |
| r11u242repro F f05 | fullname(18): the law's ref, golden `cp`, ours empty | the law's own object, same rule |
| r11u242repro F f03 | value(28) (constant UINT 2147483648 golden, 0 ours) and fullname(24) (`up`) | value uncovered (the copied element's value, pre-existing); the full name is the law's rule |
| r11u173verify fb b04 b05 b08 b10, r11v167repro fb b04 b07 | fullname of a `ref_obj` / `bit_select` `Length` (`<in>cfg_pkg::cfg_t.Flag.Length` golden, `cfg_pkg::build_config::Length` ours) | uncovered: not the law's object |
| r11u167repro fs f04 | depth(1): golden's walk meets parameter `Base` where ours meets package `cfg_pkg` | uncovered: not the law's object |

Before the law these rows failed uhdm-cmp at the missing typespec, so every
strict field is new information; none of them is a wrong typespec (actual)
written by the law. The ref full-name rule of law 1 is a residue for a later
pass.

## Residues (ranked)

1. Law 1's ref full name (e02 c10 e07 f05 f03, la03): golden names the
   leftover's ref after a scope (`work@top`, `cp`, `up`, `pk`) or not at all,
   by a rule not decoded.
2. Law 2, qualified override with the read as the whole initializer (Q q1
   q3 q8 q9 q10, N nb09 nb11 nb12): golden types the nested constant with the
   localparam's declared typespec, size 32.
3. Law 2, qualified override: golden's nested operation carries an unnamed
   ref and no size; ours names it `work@top.u` with size 64 (both binaries).
4. Law 2, bare-name override and whole-initializer read (Q q5): the
   constant's size is 32 in golden, 64 in ours.
5. lb04: a leftover golden does not write (caller struct of another type).

## Gate on the verified binary

Full gate (`tests/sweep.sh`, five stages) on the verified binary (md5
6af2b8fc0ad459a07d1ca06147660e3a): exit 0.

- probe: regressions=0 conversions=31 changes=12 only-fresh=61. Pass 570:
  the implementer's 30 conversions and 12 changes NOT_EQUAL ->
  STRICT_NOTEQUAL (law 1), every one listed in its README; new rows: 7
  r11u570repro and 11 v11u570repro cases, all EQUAL. Pass 567 (in the base,
  not yet in the baselines): CONVERSION r11u424repro UI/ui11 and its 43 new
  r11u567repro / v11u567repro rows.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=4 (ibex_ex_block, ibex_prefetch_buffer,
  both modes: pass 567's).
- downstream: regressions=0.
- sv-tests: regressions=0 conversions=0 changes=0.

No independent check of law 2's fix beyond this verifier.
