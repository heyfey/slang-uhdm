# Pass 718 (r11u718repro): a package function's typedef local in a folded parameter; a BIN value named by another parameter

Implementer pass. No independent verifier has run yet (the verifier of
pass 718 follows). Base 428a4b48b. Direction everywhere: LHS, `<`, golden
= Surelog v1.96; RHS, `>` = ours.

## Verdict

uhdm2rtlil `const_func_case_chain` converts in both modes (CMP_EQUAL,
strict equal; 33/31 -> 24/24 object keys, the 24 being golden's evaluator
objects in its weakly referenced tail). Two laws:

| law | switch | site |
|---|---|---|
| § foldBindsLocalTdClone718 | `R11U718_FOLDLOCALTD_OFF` | src/TaskFuncEmit.cpp (`foldLocalTdClone718`, called from uhdm_main.cpp after `stampFollow691`; recorded at the typedParamFoldTs519 and paramFoldRetTs515 binds) |
| § binNameFollows718 | `R11U718_BINNAME_OFF` | src/TaskFuncEmit.cpp (Trig497 parameter handler, the binPa575 fixpoint, the narrower abstention in the paramFoldSelBin575 rewrite) |

`R11U718_OFF` drops both. With both switches set the binary writes the
base's bytes on every cell of the grids (58 default-mode and 53
elaborated-mode cells, `cmp` against the base binary's database).

## Table by cause (the five target rows, both modes)

Distances are object keys golden and ours do not share (`all`, `vis` =
without the parent part of the key), default mode / testflags mode.

| row | what differs (first divergence first) | cause | taken | before | after |
|---|---|---|---|---|---|
| const_func_case_chain (u) | (1) the elaborated `CONV_INT` constant binds `pk::ifmt_logic_t`; golden binds a clone of the function local's `ifmt_logic_t` copy whose alias is a clone of the package typedef named `ifmt_logic_t` | the fold read the local's typespec before the local was re-typed to its listing copy (the ground of evalStampFollowsLocalTs691); typedParamFoldTs519 saw the parameter's own typespec and did nothing | yes: § foldBindsLocalTdClone718 | 33/31, 33/31 | 24/24, 24/24 CONVERTS |
| const_func_case_chain (u) | (2) the override `m.ICFG` is `UINT:15`, its own copy apart from `assign o = ICFG`; golden `BIN:1111` `4'b1111` shared with the assignment | the BIN form of paramFoldSelBin575 stopped at the parameter that folded the call; a parameter whose value names it kept slang's integer | yes: § binNameFollows718 | | |
| loopvar_param_struct_elem_guard (u) | one object: the elaborated module's import copy of `p::Info` (a packed array of packed structs, a named assignment pattern) is an unlocated `24'd9248880` constant; golden keeps the pattern operation (reordered, tag references named `work@dut`, a reference to the parameter's packed_array typespec). Nothing else differs in either view. | the elaborated view folds an assignment-pattern value of a typed parameter (ParamEmit.cpp, the `isPattern && typedParam` arm under the comment "An assignment-pattern default ('{0,1}) folds to a based-decimal", writing `<w>'d<v>` with no const type and no typespec); pkgElabFoldGap649v abstains there and leaves that fold. The same fold hits a module's OWN parameter of that type (cell L/l13, CMP_FAIL on the base); a single packed struct keeps its flat pattern (l07, STRICT_EQUAL on the base); no import at all is equal (l14). | no: a law over every elaborated pattern value of a packed array of packed structs (own and imported), beyond this pass; cells tools/probe/r11u718repro/cases/L l03 (wildcard import, CMP_FAIL), l07 (one packed struct, STRICT_EQUAL on the base), l13 (the module's own parameter, CMP_FAIL), l14 (no import, STRICT_EQUAL) | 121/119 both | same |
| ParamUnpacked2DDefault (s) | definition view: `ret` (`map_t ret = '0;`, map_t a typedef of a typedef with packed dimensions) is a `ref_var` in golden and `ret[...] = ` in the second loop binds an implicit module net `work@dut.ret`; the second loop variable's `int_typespec` is the first loop's (20:10) in golden. Elaborated view: `IdMap`'s `'{default: {32'b0, 32'b0}}` is expanded into nested `array_expr`s with 64-bit BIN leaves of size 32; `build_map()` folds to a 64-bit `BIN` (value `0x3210321032103210`, the LRM value) typed by a `map_t` copy | four causes: the ref_var/implicit-net quirk, the shared loop typespec, the `'{default:}` expansion of a 2-D unpacked parameter, the replay of a packed-array-of-typedef local with element writes | no (read to the first four; no scratch build) | 79/67, 93/75 | same |
| param_2d_unpacked_default_map (u) | the same four causes in a `remap` child instantiated twice (one default, one override) | as above | no | 128/112 both | same |
| struct_param_member_bit_select (u) | the elaborated package's `CFG_FN = build(CFG)`: golden substitutes the argument `CFG` by its flat pattern value (`operation` op 75 of the member constants), ours keeps `ref_obj p::CFG`; the elaborated package's `Tab` member constant is a 32-bit BIN in golden where ours keeps the concatenation; the elaborated module then differs at `CfgFn`'s default reading `p::CFG_FN` (pass 715's ground: the definition listing of a parameter whose default reads a built package struct parameter) | the call argument substitution of a package struct parameter in the elaborated package; the member fold; pass 715's listing | no | 151/137 both | same |

Only const_func_case_chain was taken to its end. For the other four the
chain was read to the causes above on the cells
`$SCRATCH/cells/t/*` (copies of the rows) without scratch builds that
remove them: the loopvar row has the one cause and no other; the two 2-D
rows and the struct row have three or more each.

## § foldBindsLocalTdClone718

Golden's rule, as a property of the source: a parameter whose value is a
call of a package function, where the value the function returned was
stored under a LOCAL of the function typed by a typedef of the function's
own package, binds a clone of the local's listing copy (`v_t`, alias ->
`pk::v_t`), and the clone's alias reference points at a clone of the
package typedef named by its bare name (`v_t`, no alias). The local's copy
is what evalStampFollowsLocalTs691 re-points the body's stamps at after
the replay; the fold had read the local's typespec before that re-typing,
so ours bound `pk::v_t` (or the parameter's own typespec, the same
object).

Grid G (tools/probe/r11u718repro/cases/G residues, tests/probe/r11u718repro/cases/G cases):

| cell | shape | base | patched (both modes) |
|---|---|---|---|
| g01 | `localparam pk::v_t X = pk::f(3)`, local `v_t r; r = n + 1; return r;` | CMP_FAIL | STRICT_EQUAL |
| g02 | g01 read by `assign o = X` | STRICT_EQUAL | STRICT_EQUAL (binParamContShares710 / sharedCa path untouched) |
| g03 | the call in `assign o = pk::f(3)` | CMP_FAIL | CMP_FAIL (abstains: golden's alias is `pk::v_t` under `work@top.v_t`) |
| g04 | `return n + 1` (no local) | CMP_FAIL | CMP_FAIL (abstains: golden binds an alias-less `v_t`) |
| g05 | untyped `localparam X` | CMP_FAIL | STRICT_EQUAL |
| g06 | a local of ANOTHER package's typedef | CMP_FAIL | CMP_FAIL (abstains) |
| g07 | `localparam logic [3:0] X` | CMP_FAIL | STRICT_EQUAL |
| g08 / g16 | two / three instances of a module holding X | CMP_FAIL | STRICT_EQUAL |
| g09 | generate-for of three, `pk::f(i)` | CMP_FAIL | STRICT_EQUAL |
| g10 | X relayed to a child by `.P(X)` | CMP_FAIL | STRICT_EQUAL |
| g11 | `$unit` typedef and function | CMP_FAIL | CMP_FAIL (other cause first) |
| g12 | wildcard import in the module header, bare `f(3)`, `v_t X` | CMP_FAIL | STRICT_EQUAL |
| g13 | `parameter` instead of `localparam` | CMP_FAIL | STRICT_EQUAL |
| g14 | `logic [7:0]` typedef, value 201 | CMP_FAIL | STRICT_EQUAL |
| g15 | the local written `logic [3:0]` (pair of g01) | STRICT_EQUAL | STRICT_EQUAL |
| g17 | generate-if | CMP_FAIL | STRICT_EQUAL |
| g22 | `typedef int unsigned u_t` | STRICT_NOTEQUAL name | same (abstains: not a logic typespec) |
| g24 | `typedef logic [1:0][3:0] v_t` | CMP_FAIL | same (abstains) |
| g25 | the local written by a select (`r[1] = n[0]`, a BIN value) | CMP_FAIL | STRICT_EQUAL |
| g26 | `logic signed [7:0]`, negative value | CMP_FAIL | STRICT_EQUAL |
| g27 | a static (non-automatic) local | CMP_FAIL | STRICT_EQUAL |
| g28 | a module function with a module typedef | CMP_FAIL | same (other cause first) |
| g29 | two parameters folded from the same function | CMP_FAIL | STRICT_EQUAL |
| r11u713 F f08, f10, f11 | pass 713's minimal cells | CMP_FAIL | STRICT_EQUAL |

Coverage: of the cells where golden binds the clone (g01 g05 g07 g08 g09
g10 g12 g13 g14 g16 g17 g25 g26 g27 g29, f08 f10 f11: 18 cells), the law
reproduces it in 18. No cell has an object key golden and the base both
lack (idnew empty in every cell, both modes).

## § binNameFollows718

Golden's rule: a parameter whose value is the bare name of a parameter
(an instance's override `.P(X)`, its own initializer `localparam Y = X`,
`parameter Q = P`, a package parameter `pk::X`) whose value is the BIN
constant paramFoldSelBin575 writes (a call whose last store of the
function's value was a select write) holds that BIN form too
(`4'b0111`, BIN, the value's width), and a single `assign o = P` in its
scope shares it (binParamContShares710). A whole-write UINT value stays
UINT (h02) and an operation over the name stays UINT (h10, h29).

Grid H:

| cell | shape | base | patched (both modes) |
|---|---|---|---|
| h01 | `.P(X)`, X from `r[i] = (i < n)` | CMP_FAIL | STRICT_EQUAL |
| h02 | X from a whole write (pair) | STRICT_EQUAL | STRICT_EQUAL |
| h03 | child with no reading assign | CMP_FAIL | STRICT_EQUAL |
| h04 | wider child `[7:0]` (golden keeps width 4) | CMP_FAIL | STRICT_EQUAL |
| h05 | untyped child | CMP_FAIL | STRICT_EQUAL |
| h06 / h12 | two / three instances | CMP_FAIL | STRICT_EQUAL |
| h07 | relay to a grandchild | CMP_FAIL | STRICT_EQUAL |
| h08 / h13 | generate-for / generate-if of instances | CMP_FAIL | STRICT_EQUAL |
| h09 | the call written in the override | CMP_FAIL | same (abstains) |
| h10 | `.P(X + 0)` (pair) | STRICT_EQUAL | STRICT_EQUAL |
| h11 | narrower child `[1:0]` | CMP_FAIL | same (abstains: golden's decompile is `11`) |
| h14 | X a `parameter` | CMP_FAIL | STRICT_EQUAL |
| h15 | two assigns read P in the child | CMP_FAIL | STRICT_NOTEQUAL (BIN right; the sharing is binParamContShares710's abstention) |
| h16 | `parameter Q = P` in the child | CMP_FAIL | STRICT_EQUAL |
| h17 | `localparam Y = X; .P(Y)` | CMP_FAIL | STRICT_EQUAL |
| h18 / h22 / h23 / h24 / h27 / h28 | widths 8, 1, 33, 64, 32 (all ones), 8 (zero) | CMP_FAIL | STRICT_EQUAL |
| h19 | `.P(pk::X)`, X a package parameter | CMP_FAIL | CMP_FAIL (the child is right; the package listing differs at another cause) |
| h20 | `localparam Y = X` in a generate-for of three | CMP_FAIL | STRICT_EQUAL |
| h21 / h29 | `localparam Y = X` read by an assign / `Y = X + 0` (pair) | CMP_FAIL / STRICT_EQUAL | STRICT_EQUAL / STRICT_EQUAL |
| h25 | `logic signed [3:0]` child | CMP_FAIL | STRICT_EQUAL |
| h26 | `int` child | CMP_FAIL | CMP_FAIL (the elaborated view is equal; the definition view's `int` typespec differs at vpiSigned on the base already) |

Coverage: of the cells where golden writes the BIN form at a named
parameter (all but h02 h10 h29), the law writes it in every one except
the abstentions h09 and h11. No idnew key in any cell. `go_n` is one
above `go_p` in every H cell that converts: golden's evaluator constant in
its weakly referenced tail carries a `ref_typespec ^constant` that the
base matched by key with its surplus copy of the assignment's constant;
that copy is gone (shared, as golden), so the key count falls by one.
Neither binary writes golden's tail constant itself.

## Residues (tools/probe/r11u718repro/cases)

G g03 g04 g06 g11 g22 g24 g28; H h09 h11 h15 h19 h26 (first differing
object in the tables above).

## Surelog bugs

None found: golden's values here are the LRM's (const_func_case_chain
`4'b1111`; the 2-D rows' `build_map()` fold `0x3210321032103210` is the
LRM value).

## Gate

Predicted movers: const_func_case_chain (uhdm2rtlil, both modes) converts;
no other row is expected to convert; open rows that fold a package
function whose return local is typed by a typedef of its own package, or
that name a BIN-folded parameter, may move toward golden (content scan).

Gate on the frozen final binary, stages probe, surelog and uhdm2rtlil
(`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`), exit status 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=41 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    CONVERSION const_func_case_chain default CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION const_func_case_chain testflags CMP_NOTEQUAL -> CMP_EQUAL

The 41 fresh probe cases are this pass's, all EQUAL and strict equal. The
movers are the prediction. The sv-tests and downstream stages were not
run (no sv-tests row is a target; the verifier's and the master's gates
read them); no sv-tests row is predicted to move.

Content scan of the gate against the control sweep of the base: 45 pairs
moved. 41 are this pass's new probe cases (ONLY_SWEEP), two are
const_func_case_chain (both modes, the conversion), and two are the open
Surelog row Tnoc (both modes): `tnoc_fabric`'s generate localparam
`bit [4:0] ACTIVE_PORTS = get_active_ports(y, x)` (select writes, a BIN
fold) is relayed by `.ACTIVE_PORTS(ACTIVE_PORTS)` to `u_router`, whose
parameter value moves from `UINT:21` to `5'b10101` BIN (binNameFollows718).
Golden writes `5'b10101` BIN there and no `UINT:21` anywhere: the move is
toward golden. Its key distance is unchanged (1097091/933017 default,
1097062/933000 testflags: a value, not a key). The gate started after the
checkout-path change, so no row moved by the path alone.
