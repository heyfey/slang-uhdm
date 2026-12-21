# Pass 765, verifier (v11u765repro): ACCEPT-WITH-FIX

Base: f7941e39d (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4); the
implementer's patch moved onto it by the master. Direction everywhere: LHS,
`<`, golden = Surelog v1.96; RHS, `>` = ours.

## Verdict per law

| Law | Switch | Verdict |
|---|---|---|
| § ovrArgSharesOverrideRhs765 | R11U765_OVRARGSHARE_OFF | ACCEPT-WITH-FIX: the clause "the struct parameter's initializer reaches an explicit cast" was wider than golden (golden folds the chain for 10 of 16 cast forms, the law fired on all 16); narrowed by the fix below |
| § castTargetUnfolded765v | R11V765_CASTTARGET_OFF (also R11V765_OFF) | the fix: the cast keeps the chain unfolded only when its target is a packed struct or union, `byte`, or a `signed'` cast |

## 1. The rows and the merge (reproduced on the moved patch and on the verified binary)

| Row | Mode | base (uhdm-cmp / strict) | rebased | verified |
|---|---|---|---|---|
| ClogParam | default | equal / STRICT_NOTEQUAL depth | equal / STRICT_EQUAL 207 | equal / STRICT_EQUAL 207 |
| ClogParam | testflags | equal / STRICT_NOTEQUAL depth | equal / STRICT_EQUAL 116 | equal / STRICT_EQUAL 116 |
| ClogOfParamOfInstanceInitializedByStructMember | default | equal / STRICT_NOTEQUAL depth | equal / STRICT_EQUAL 207 | equal / STRICT_EQUAL 207 |
| ClogOfParamOfInstanceInitializedByStructMember | testflags | equal / STRICT_NOTEQUAL depth | equal / STRICT_EQUAL 117 | equal / STRICT_EQUAL 117 |

The verified binary writes the rebased binary's bytes on all four. The 43
implementer cells: 15 convert per mode, 4 stay equal (19 equal cases, both
modes), 22 move per mode; R11U765_OFF and R11U765_OVRARGSHARE_OFF give the
base's bytes on all 43 cells in both modes and on the four rows.

## 2. The predicate, condition by condition (golden pairs)

| Condition | Kind | Golden evidence |
|---|---|---|
| elaborated view, one-argument system call reading a parameter that resolves to a struct member | the older site's own condition (not this law's) | the definition view has no override; golden's definition call holds `ref_obj Depth` in every cell |
| not `$bits` | B | A/a01 / B/b01: golden folds `$bits` to UINT:32 |
| `$typename` | residue | S/s16: golden writes `$typename` with NO argument in both views (the definition view too, where base and patched write `ref_obj Depth`); another cause; the law's share replaces the base's 5-object copy there |
| a NAMED actual | B | A/a01 / C/c06: golden drops the positional override (Depth stays 999: Surelog record below) |
| the struct parameter's initializer is a cast | B, NARROWED by § castTargetUnfolded765v | golden keeps the chain unfolded (shares) for a cast to a packed struct, an alias of it, a packed union, `byte`, `signed'`; it FOLDS (Depth a constant, no call argument at all) for `int'`, `N'`, `W'`, `longint'`, `integer'`, `shortint'`, `unsigned'`, a logic or bit vector typedef, an enum (Y/y01-y16, both modes alike); UHDM ExprEval.cpp `case vpiCastOp` folds to int, longint, bit, shortint, integer, logic and enum typespecs |
| pattern, literal, concatenation initializer | B | a01 / a03, a14, a13: golden folds |
| through another struct parameter | B | a12 / a15 |
| our Rhs is the unfolded hier_path | B on a04 (golden folds a constant override) and a GUARD on our state elsewhere | abstains where ours folds or differs although golden shares: A/a02, V/v14 (untyped two-localparam chain), V/v17 (override relayed through a middle module: the Earlgrey shape) |

The implementer's account (a non-constant named override is the instance's
complex value, handed uncopied to every reader compiled in the instance) holds
for parameter initializers and for statements (V/v06 continuous assignment and
V/v07 always block: golden has no copy there), not for every reader: golden
COPIES at the reader's own span, parented at a param_assign, for a dimension
(V/v02, k01), a grandchild's port actual (V/v08) and override (V/v09), and
inside a generate scope (one copy per call, parented at the call: C/c04, C/c05,
G/g01-g05, V/v10, V/v19). Those readers are outside this law.

Narrower than golden (golden shares, the law abstains with the base's bytes):
a two-call operation `$clog2(A) + $clog2(B)` (V/v04), a two-argument call
`$countbits` (S/s10: the base folds the call), an unpacked struct (V/v15), a
packed union member (V/v16), a conditional of casts (X/x06), a nested cast
`int'(info_t'(10))` (Y/y13: slang binds the nest as ONE conversion of type
`int`, ConversionExpression.cpp 399-403), plus the implementer's a02, a05, a08,
b05, b12, b14.

## § castTargetUnfolded765v (the fix; R11V765_CASTTARGET_OFF)

Site: the cast test inside § ovrArgSharesOverrideRhs765 (src/ParamEmit.cpp,
emitParameters). The struct parameter's explicit conversion counts only when
its target is a packed struct or packed union, `byte`, or the cast is
`signed'` (SignedCastExpression with the `signed` keyword). Pairs (one
line apart; the typedef cells share the name `u_t`):

| Clause | share (golden) | fold (golden) |
|---|---|---|
| struct vs int | Y/y01 | Y/y02 |
| struct vs N' | Y/y01 | Y/y03 |
| struct vs W' | Y/y01 | Y/y16 |
| struct vs longint | Y/y01 | Y/y14 |
| struct vs integer | Y/y01 | Y/y15 |
| signed' vs unsigned' | Y/y04 | Y/y05 |
| byte vs shortint | Y/y06 | Y/y09 |
| union typedef vs logic typedef | Y/y08 | Y/y07 |
| struct alias vs bit typedef | Y/y11 | Y/y12 |
| union typedef vs enum | Y/y08 | Y/y10 |

Abstention: Y/y13 (golden shares, slang loses the inner cast). Before the
fix the law fired in all ten folding cells (and X/x01, X/x02): it wrote no
new object there (it took away the base's copy where golden has no argument
object at all), but its rule claimed a share golden does not make. With the
fix those 13 cells per mode keep the base's bytes. Switch-off identity:
R11V765_CASTTARGET_OFF=1 and R11V765_OFF=1 each give the rebased binary's bytes
on all 114 cells in both modes.

## 3. Item 3: k01 (master's held-out cell), by object identity

- Golden holds no hier_path under any `$clog2` call; the base holds one copy
  per localparam reader (Aw, Bw, Ww per instance), the pass none.
- Two readers of one parameter: in golden u0, `Aw`'s and `Bw`'s arguments are
  both back-references to the ONE `hier_path Info.x 14:19` (idlist id 124, the
  Depth param_assign's Rhs, the only such object of u0); ours prints the same
  back-references to its only `hier_path Info.x 14:19` (id 146). u1: golden
  760, ours 206. Same identity in both modes.
- The dimension `logic [$clog2(Depth)-1:0]`: golden writes one copy per
  instance at 5:18 (`Info.x` for u0, `Info.y` for u1), each parented at the
  instance's Depth param_assign. Ours, base and patched alike: one per
  instance, both `Info.x` (u1 reads the wrong member), parented at the
  operation. Residue of the dimension reader (another emitter road); minimal
  cell V/v02_dim_only (base = patched bytes). The rise of golden keys the
  patched lacks (go 12 to 15) is the base copies' children (`ref_obj Info
  13:31 ^hier_path Info.y`...) that coincided with the keys of golden's
  dimension object: the object is missing on the base too.

## 4. Item 4: k02 and the generate scopes

In golden (elaborated view) the instance inside `if (1) begin : g` holds THREE
distinct objects: the Depth param_assign's Rhs (594), a copy under `$clog2`
(601) and a copy under `$countones` (608), each parented at its own holder.
Ours holds three distinct objects with the same keys (227, 234, 241). No
object is reachable from two calls. Every generate cell (C/c04, c05, G/g01-g05,
V/v10) reads the same: per elaborated instance one param_assign object plus
one copy per call, parented at the call; ours writes the same structure, and
the only `idnew` keys are the pre-existing span of the override in a generate
scope (ours the actual's 11:21 / 12:21 / 13:23, golden the localparam's
9:23 / 10:23; the base's param_assign object has the same span). k02's
remaining difference (golden three `hier_path Cfg.n 15:26 ^param_assign`, ours
one) is on the base too.

## 5. Attack grid (71 cells, both modes, under cases/ here and tests/probe/v11u765repro/cases)

Axes the implementer held fixed and their cells: a header parameter
`#(parameter int Depth)` (V/v03; none of the 43 had one); two readers and two
parameters (V/v01, v05); a sum of two calls (V/v04); a reader in a continuous
assignment and in always_comb beside the localparam (V/v06, v07); a grandchild
port actual and override (V/v08, v09); a generate-for of two iterations with an
unsized `'hA` (V/v10), of three with a header parameter (G/g01); generate-if
with the block's localparam and a sized `8'd20` (G/g02), generate-case (G/g03),
two calls in a generate-for (G/g04), generate-if inside generate-for (G/g05);
an interface as the child (V/v11); the child parameter `int unsigned`,
`logic [7:0]` (V/v12, v13); two localparams `A = Info.x; B = A` (V/v14); an
unpacked struct, a union (V/v15, v16); a relay through a middle module
(V/v17); the struct parameter in a package (V/v18); the reader in a child's
generate block (V/v19); a second member of a two-member struct (V/v20); a
sized cast operand (V/v21); a localparam struct (V/v22); `parameter int N`
(V/v23); sixteen system functions (S/s01-s16); the cast's form (X/x01-x08) and
target (Y/y01-y16); an override of the struct parameter itself (X/x09 a
pattern over a cast declaration: golden folds, the law abstains; X/x10 a cast
over a pattern declaration: golden shares, the law shares; X/x11 no override).

Verified binary, 114 cells (43 + 71) in both modes: our binary exits 0 on all
228 runs, no tool dies by a signal; the law fires in 69 cells per mode; 27
(default) and 28 (elaborated) of them read STRICT_EQUAL (none was before). In
every fired cell the count of hier_path objects under a call equals golden's
except V/v08 (golden's is the port actual's copy, another reader) and S/s16
(`$typename`). Object scan (all objects, golden / base / patched): no unreached
object new, no reached key above golden's and the base's count except the
generate-scope span keys above; the cells where the patched lacks more golden
keys than the base (k01, k02, G/g02, V/v08, V/v09, X/x10) lose only the base
copies' children that coincided with keys of a golden object missing on the
base too (named per cell above). `--parent 3` on the 84 cell-mode runs that
`uhdm-cmp` reads equal on the base: the count falls in 55 and rises in none
of content (V/v06 default reads 2 to 3 only because the base's walk stopped at
the copy before reaching the continuous assignment; base and patched dumps
are identical there). The rows' one remaining parent difference is the
implementer's named one (the override's int_typespec, golden parented at the
top's parameter, ours parentless), untouched.

Equal cases moved to tests/probe/v11u765repro (STRICT_EQUAL both modes on the
verified binary): S/s14, V/v03, v07, v11, v12, v13, v20, v21, v22, v23, X/x07,
x11, Y/y01.

## 6. Surelog records (internal, not filed), reproduced on the pinned v1.96

- C/c06: `child #(N) u` with `localparam int N = Info.x;`, `Info =
  info_t'(10)`: golden `work@top.u.Depth` param_assign holds a constant
  UINT:999 (no vpiOverriden), `Aw` UINT:10 (= $clog2(999)). IEEE 1800-2017
  23.10.2.1: an ordered parameter value assignment overrides Depth: 10, Aw 4.
- B/b16: the same named override and `if (Depth > 4) begin : g ... end else
  begin : h ... end` in the child: golden's elaborated `work@top.u` holds
  `gen_scope work@top.u.h`; with Depth = 10 the LRM (27.5) selects `g`.
- No LAW case and neither row stands on them (c06 and b16 are residue cells;
  the rows have no positional override and no generate-if).

## Residues

- the dimension reader (V/v02, k01), the grandchild port actual and override
  (V/v08, v09), the reader in a child's generate block (V/v19): golden copies
  at the reader's span; ours unchanged by the pass.
- `$typename` without argument (S/s16); `$signed`/`$unsigned` call end column
  (b02, b_sys_unsigned); a continuous assignment reader (b10, V/v06).
- the override's span in a generate scope (c04, c05, G/*, V/v10).
- the narrower-than-golden cells listed in section 2.

## Movers predicted before the gate (verified binary)

- surelog: ClogParam default and testflags convert; nothing else.
- uhdm2rtlil: ClogOfParamOfInstanceInitializedByStructMember default and
  testflags convert; nothing else (their database bytes move; the downstream
  verdict is the master's to read).
- probe: only-fresh = the 19 cases of r11u765repro and the 13 of v11u765repro;
  no committed case moves.
- svtests: none.
- Earlgrey_0_1, BlackBePipeInt (both modes) and
  genvar_param_slice_by_struct_array_member stay EQUAL.

## Gate (verified binary, md5 472809d1; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`), exit 0

- probe: regressions=0 conversions=0 changes=0 only-fresh=32 only-committed=0
  (the 19 cases of r11u765repro and the 13 of v11u765repro).
- surelog: regressions=0 conversions=2 (ClogParam default, testflags:
  STRICT_NOTEQUAL differ:depth(1) -> CMP_EQUAL).
- uhdm2rtlil: regressions=0 conversions=2
  (ClogOfParamOfInstanceInitializedByStructMember default, testflags).
- svtests: regressions=0 conversions=0 changes=0.
- Every mover was predicted; none unpredicted. Earlgrey_0_1, BlackBePipeInt
  (both modes) and genvar_param_slice_by_struct_array_member (both modes) read
  EQUAL. Downstream not run (the master's landing gate).
- Content scan against the control sweep of f7941e39d (strict comparator
  built against UHDM v1.96): 59816 pairs with different bytes: 59778
  STRICT_EQUAL, 2 RAW_STRICT_EQUAL (r11u123canon arms/t07_nested_struct_dag16
  and the sv-tests tnoc row: the known noise of every scan), 32 ONLY_SWEEP (the
  19 + 13 cases of the pass) and 4 STRICT_NOTEQUAL: the four target rows
  (ClogParam and ClogOfParamOfInstanceInitializedByStructMember, both modes),
  each now STRICT_EQUAL to golden. No open row moved; the two uhdm2rtlil target
  rows are the only uhdm2rtlil rows whose bytes moved.
- Before the gate: the 663 cases of the neighbouring passes (r/v 574, 586,
  675, 760, 761) in both modes: the verified binary writes the base's bytes on
  all of them, exit 0.

## Landing check (master, land-change 1a)

The verified patch stands on the head it is landed on (the head
gained pass 763 since the verifier's base; `src/ParamEmit.cpp`
merged without a conflict and its change equals the verifier's
tree line for line). On the landing binary, against the control
binary of the head, both modes, every run of our binary exits 0
and no Surelog log of a cell holds an error:

- The 32 equal cases of this pass (implementer's 19, verifier's
  13): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master. `landing/z01` (two readers of
  the overridden parameter, a dimension reader, two instances, a
  struct of two members) and `landing/z02` (the struct parameter
  imported from a package, one override at the top and one in a
  generate block) stay not equal and move nearer golden in both
  modes (order-free distance 168 to 88 and 138 to 96 dump lines in
  the parse view, 178 to 96 and 276 to 200 elaborated). No key
  stands above golden's and the control's count and no object is
  new. Read by keys, three (z01) and two (z02) child keys of
  golden's fall below the control's count: the control's copies
  under the calls, written at the reader's span, held children
  whose keys equal those of objects of golden the control lacks as
  well (z01: the dimension's own copy; z02: the right side of the
  generate scope's param_assign and its second listing; the
  member path at 15:26 stands once in the control and once in the
  landing binary against three times in golden). The law removes
  the copies golden does not hold; the objects golden holds there
  are the residues the verifier names (items 3 and 4).
- 47 held-out cells of passes 745 to 763 and seven pair cells of
  pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. Conversions: ClogParam of the Surelog suite and
ClogOfParamOfInstanceInitializedByStructMember of the uhdm2rtlil
suite, both modes, STRICT_NOTEQUAL `differ:depth(1)` to CMP_EQUAL
with the strict comparator equal; promoted. The downstream verdict
of the uhdm2rtlil row stays IDENTICAL. The 32 new probe cases read
EQUAL. Content scan against the control sweep of the head: the four
converted lines and the new cases. The 156 UVM rows and seven
generated rows of sv-tests are listed as strictly equal with other
bytes: each differs from the control's file in one byte, a digit of
the sweep's work directory in the path of the built-in classes'
file; no content moved.
