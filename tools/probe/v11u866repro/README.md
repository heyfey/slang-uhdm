# Pass 866, verifier (v11u866repro)

Base: the master's scratch commit 7989f11842 (the pushed head 092da8b50b plus
pass 864 as its implementer delivered it). Pins slang v12.3, Surelog/UHDM v2.3,
uhdm2rtlil v0.71.5. Direction in every diff: LHS, `-`, `<`, golden = Surelog;
RHS, `+`, `>` = ours. Every run of our binary takes the accept options. Cells
are judged both views, by the strict comparator after uhdm-cmp, by the object
keys of idlist23 (kind, name, line:col, parent: golden / base / patched;
"novel" = a key above both golden's and the base's count) and, where a cell
moved and stays not equal, by the fields at the moved object (the port's
high connection, the override's Rhs: golden / base / patched).

## Verdict

| law | verdict | site | written twice? |
|---|---|---|---|
| § stubActualConnWindow866 | ACCEPT-WITH-FIX | stubActualExpr866 (window) and the reduce in stubConnPorts307 | the window's five saves and restores were a COPY of the known arm's five guards: now one guard, `ConnWindow866v`, constructed by both writers (refactor, no switch; bytes the implementer's). The bare-name folds (connNamedConstFold866) and the concatenation fold (hcConcatFolds866) are the known arm's own functions. The known arm's other folds between emitExpr and the reduce (§ connTernConstArm710, § hcBareBoundPaClone809's part-select bound fold, the concatenation / replication folds of a known port) are NOT called by the stub: where they decide, the stub abstains (law 2 and the fix below) |
| § stubReducedActualWritten866 | ACCEPT-WITH-FIX | stubActualWrites866 | one predicate; the fixes add three named abstentions (below) |
| § stubOverrideParamRead866 | ACCEPT-WITH-FIX | value858 in emitUnknownInsts858, reads paramReadConst866 | the read is ONE function with the known connection's (paramReadConst866 is § connActualParamFold's own read, moved out). It had no trust test: now pass 863's trust test, shared (below) |
| § stubOverrideBinValue866 | ACCEPT | value858 | YES, a second encoder: golden writes the same override value at an unknown and at a known (untyped) instance in 33 of 40 forms (table below), and our known writer (the param_assign of the child's ParameterSymbol in ParamEmit) is golden's in 38 of 40; the stub cannot call it (it is keyed on the child's ParameterSymbol, which an unknown module does not have). The law is right where it fires and abstains on the 7 forms the known writer gets right and it does not: residues V |

## Fixes (all switched, `R11V866_*`)

1. § stubConstOperandAbstains866v (`R11V866_CONSTOPND_OFF`): an operand that
   reads no net or variable under a conditional's condition, an explicit cast,
   `$signed` / `$unsigned`: golden reduces (the taken arm; one constant), the
   window wrote the operation. Break cells before the fix (novel objects):
   `P ? a : c`, `1 ? a : c` (4 novel keys each), `$signed(P)`, `$unsigned(PV)`
   (2 each), `4'(P)` (4). Now abstain: the base's bytes.
2. § stubUdpTailOpAbstains866v (`R11V866_UDPTAILOP_OFF`): on the udp road a
   terminal after the first that is a binary, unary, conditional or
   concatenation: golden keeps the FIRST OPERAND alone (`foo u1(b, P + 1)`:
   `ref_obj P` in the definition view, the folded 3 at P's span in the
   elaborated one); the window wrote the operation (3 novel keys in each of
   u2 second_parexpr, second_litexpr, second_litpar, third_parexpr, u3 s_neg
   2, s_tern 3, s_catlit 3). The first terminal is written whole (w19, u2
   first_*: equal) and so is a named actual.
3. § stubParamConstTrusted866v (`R11V866_PACONST_OFF`): the stub reads a bare
   parameter's constant (whole actual, bit-select index, replication count,
   named override) only where pass 863's trust test passes. The test is now
   ONE function, `paramConstTrusted863v` (TypeEmit.cpp), extracted from
   `boundReadsParamConst863` byte for byte (pass 863's bound calls it); the
   stub adds three shapes the bound does not need (the bound copies
   design-final, the stub at emission): a sized decimal of another width
   than its type (§ boundLitSize863v's shape), an unsized based literal at
   the end of the chain, an overridden parameter; and a generate block's
   parameter as an index or a count. Cells before the fix where the stub
   wrote a VALUE golden does not write (no novel key, the field wrong where
   the base wrote nothing): G2 cu/ou func, int_ud, r4_ud, sdec, tern,
   fillchain, narrow, wide97, int_8d, ubased, ubin (11 shapes x port and
   override), G3 ub_sel, ub_repl (also a novel `ref_obj P`), H parent_ovr,
   parent_ovr_ovparam, parent_ovr_two_ovparam (size 32 for golden's 64), S
   gen_lp_sel and GS u_genif_sel, u_genfor_sel, u_genif_repl (index at 64 for
   golden's 32).

With every switch of the pass off (`R11U866_OFF=1 R11V866_OFF=1`) the binary
gives the base's bytes; with only `R11V866_OFF=1` the implementer's (counts
in "Switch-off identity").

## The six forms where the KNOWN writer is not golden's (law 2's "known writer alike")

One known-instance cell each (implementer's grid K, `bar u1(.x(...))`, both
views on the base and on ours: the same bytes):

| form | known cell | golden / ours at the port |
|---|---|---|
| `int k1 = 3; .x(k1)` | K_n_intinit | golden's high conn is the declaration's initializer object; ours a ref (STRICT_NOTEQUAL name) |
| `real r1 = 1.0; .x(r1)` | K_n_realinit | the same (Unisim RFADC) |
| `pkg::PP` | K_n_pkgparam | golden UINT:7 at 64 (the package's own Rhs); ours the read at 32 (CMP_FAIL) |
| `PV[1]` (a select of a parameter) | K_n_bitofpar | golden one folded constant; ours the bit_select (CMP_FAIL) |
| `SP.f` (a member of a parameter) | K_n_memberpar | golden one folded constant; ours the member access (CMP_FAIL) |
| `v[4-1]` (an index that is an operation) | K_n_bitlitexpr (and K_n_bitexpridx `v[LP+1]`) | golden folds the index to 3; ours keeps the operation (CMP_FAIL / endcol) |

Beyond the six, the known writer is also not golden's on `f(2)`, `$clog2(4)`
(K_n_constcall, K_n_sysclog), `$signed(P)`, `4'(P)` (XK_n_signed_par,
XK_n_cast_par: residues K), a parameter read whose constant is not golden's
(G2 ck_*: the 11 shapes of fix 3, residues K/g2_ck_ubased, g2_ck_r4_ud), a
generate block's parameter as an index (GS k_genif_sel). Those are the next
pass's ground: connActualParamFold reads the param_assign constant at emission
time, before the design-final size of an unsized based literal.

The other abstentions, where the stub differs from a known instance on the same
actual (the known instance is golden's):

| form | known | why the stub differs |
|---|---|---|
| `v[P:0]` (part-select bound a parameter) | K_n_partpar equal | the known arm's part-select bound clone (§ hcBareBoundPaClone809, inline in emitInstance) is not called by the stub: a missing call |
| `{P, a}` (a parameter in a concatenation) | K_n_concatpar equal | golden's constant has no parent; the known arm's concatenation operand rule is inline: a missing call |
| `{4{1'b0}}` (replication of literals) | K_n_repllit equal | the known arm folds the whole with its own typespec: inline, a missing call |
| `f(v)` (a user call over a net) | K_n_callnet equal | the stub abstains on every call but `$signed` / `$unsigned`: a predicate narrower than golden |
| `P ? a : c` (constant condition) | XK_n_tern_par_cond equal | § connTernConstArm710 runs before the known arm's window: a missing call (fix 1 abstains) |
| a parameter below the top on the udp road | no known counterpart | the udp_instantiation road is another compile |

## Override value: form x unknown / known (elaborated view; definition view the same)

Golden's Rhs of the param_assign `W` under `u1` (G = golden, gU unknown `foo`,
gK known `bar #(parameter W = 1)`), the base's at the unknown instance (`-`:
left out), ours. The writer at the unknown instance: L = value858's literal
arm (pass 858), P = § stubOverrideParamRead866 (paramReadConst866), B = §
stubOverrideBinValue866, - = left out. At the known instance every value is
written by ParamEmit's param_assign of the child's parameter.

| form | gU = gK | base U | ours U | ours K | writer U |
|---|---|---|---|---|---|
| sized `4'b1010`, `8'hA5`, `4'd9`, `6'o17` | same | = | = | = | L |
| unsized `5` | DIFF (gU 64, gK 32) | = | = | = | L |
| unsized `'b101`, `'h1F`, `'o7` | same | - | - | = | - (residue V) |
| 64 bits `64'hFFFF...`, `64'b...` | same | = | = | = | L |
| 65 bits binary, with `_`, with x | same | - | = | = | B |
| 65 bits hex | same | - | - | = | - (residue V) |
| 65 bits octal | DIFF | - | - | not golden's | - |
| 65 bits decimal | DIFF | - | - | = | - (residue V) |
| 66 bits `66'b101` (fewer digits) | same | - | - | = | - (residue V) |
| 128 bits binary | same | - | = | = | B |
| 128 bits hex | same | - | - | = | - (residue V) |
| a parameter `P`, a localparam, `[3:0] PV` | same | - | = | = | P |
| 863 shapes trusted (`[7:0] = 5`, `'1` direct, chain wider, `[79:0] 80'h..`, signed `-3`) | same | - | = | = | P |
| 863 shapes untrusted (fix 3: 11 shapes) | same | - | - (was a wrong value) | = on 5, not golden's on 6 | - |
| a package parameter | DIFF (gU 64) | - | - | = | - (implementer's residue a11) |
| `{2'b01, 2'b10}`, `{PV, 1'b1}`, `{P, 1'b1}`, `{65'b1.., 1'b1}` | same | - | = | = (wide: not) | B |
| `{LP[1:0], 2'b01}` | same | - | - | = | - (residue V) |
| `{2{2'b01}}` | same | - | - | = | - (residue V) |
| a string, a real | same | = | = | = | L |
| `P + 1`, `-2` | DIFF | = | = | = | L |
| `4'd2 + 4'd3` | same | - | - | = | - (residue V) |
| `P ? 1 : 0` | DIFF | - | - | = | - (residue V) |

Where gU = gK (33 of 40) one rule writes both in golden; ours has two writers,
and the unknown one is the narrower (8 forms left out that the known writer
gets right). The merge needs a writer of an override value that does not need
the child's ParameterSymbol: the next pass's ground, named here.

## Reproduction (the implementer's numbers on this base)

The master's rebased build (md5 a949741b4c5d..., the tree's build before my
edits) on the implementer's 54 cases, both views: the 39 cases under
tests/probe/r11u866repro STRICT_EQUAL in both views; the 15 residues under
cases/A as the README says (a15 equal in the elaborated view only). Its
grid's K cells (the known module) are byte-identical to the base.
`R11U866_OFF=1` gives the base's bytes on all 108 case-views, each switch on
its own cases (W 42/42 for STUBWINDOW and STUBREDUCE, P 20/20, B 16/16).
Neighbour probe directories (passes 21, 54, 61, 66, 84, 152, 188, 307, 526,
527, 668, 692, 710, 752, 809, 814, 841, 858, 863, 864, implementer and
verifier, tests and tools: 2684 cases, both views) on the VERIFIED binary
against the base: byte-identical but the five residue cases of pass 858
the implementer named (r11u858repro R/q01, R/q04, R/q09, U/p09, v11u858repro
L/n_neg); 4 cases exit 4 on both binaries alike (r11u858repro U/m4_hier_ref,
r11u864repro K2/k20, v11u526repro IA/aa06, v11u841repro C/c24_udp_array:
slang's own error count, no signal, the same with the base). No death.

## The held-out grid (scratch, gen/genv.py and two more generators)

Axes the implementer's grid fixed and mine varied: the parameter's home
(the parent's overridden parameter, a grandparent's passed down, a
generate block's localparam in an if and a loop, a header parameter `module
top #(parameter P = 1)`), the parameter's shape (the 14 shapes of pass 863's
guard and its neighbours), the operand form one level deeper (a select in a
concatenation in a replication, `$signed` / `$unsigned` / a cast of a
parameter or of an abstaining form, a conditional with a constant or a
net condition, a unary on a parameter, an operation of two parameters, a
package enum, an enum operation), the statement (empty `.x()`, an ordered
hole `(a, , c)`, the udp road with the operation at the first, second and
third terminal and named, two instances in one statement, two statements
of the same module one written and one abstaining in both orders, the same
module in two parents, an ordered override `#(P)`), instance arrays of a
known and an unknown module with every written form (bare, wide bare,
implicit `.x`, `.*`, select, concatenation, parameter, literal, operation,
parameter index, ordered), and the override table below (40 forms x unknown
and known). 337 cells a view (cells 203, cells2 109, cells3 8, plus the 17
pair cells of my cases), each in both views.

On the verified binary (all held-out cells, both views; def / elab):

| class | definition | elaborated |
|---|---|---|
| right on base, right after | 107 | 107 |
| wrong on base, right after | 63 | 67 |
| wrong on base and after, bytes moved | 28 | 24 |
| wrong on base and after, the base's bytes | 122 | 122 |
| right on base, wrong after | 0 | 0 |

Cells with an object key neither golden nor the base has: 0 of 674
cell-views (6 before the fixes: x_n_tern_par_cond, tern_lit_cond,
signed_par, unsigned_par, cast_par, s_udp_parexpr, then U2/U3 second-terminal
cells and G3 ub_sel, ub_repl). Moved cells with an ours-side dump line not
in the base's (a value golden does not write): 0 (before the fixes: the
G2 shapes, H parent_ovr*, S gen_lp_sel, GS). The 28 / 24 moved-and-wrong
cells: every one has fewer golden-only keys and no new ours-only key (the
instance array cells IA u_param, u_parexpr, u_selpar G-15 to G-13: pass
858's residue, the definition view's module_array of an unknown instance
array, golden writes a module_array `u1` with its two elements; the
override residues V; the 863-shape cells whose port is golden's and whose
parameter declaration is not: the typespec of the parameter, another
pass's ground).

My 71 cases under tests/probe/v11u866repro read STRICT_EQUAL in both views;
the 57 residues under tools/probe/v11u866repro are the cells the CLAUSES and
the tables name.

## Switch-off identity (verified binary)

- `R11U866_OFF=1 R11V866_OFF=1`: the base's bytes on 406 of 406 attack
  cell-views and 108 of 108 implementer case-views.
- `R11V866_OFF=1`: the implementer's (rebased) bytes on 406 of 406 attack,
  108 of 108 case, 28 U2, 52 U3, 112 G2 cell-views.
- `R11V866_CONSTOPND_OFF=1`: the implementer's bytes on the 76 X
  cell-views; `R11V866_UDPTAILOP_OFF=1` on 28 U2 and 52 U3;
  `R11V866_PACONST_OFF=1` on 112 G2.

## What I changed in the pass's functions, names or switches

- `stubActualExpr866`: the five saves and restores are the guard
  `ConnWindow866v` (new, file scope in ModuleEmit.cpp); emitInstance's
  connection arm constructs the same guard in place of its five local guard
  structs (ElabConnGuard21, ConnRootGuard668v, ConnHomeGuard692,
  ConnFromBindGuard84, ConnPortFullGuard752); the bind prefix (hcBind188,
  hcPrefix) is computed before the guard instead of after. No switch (no
  behaviour change).
- `stubActualWrites866`: two clauses of § stubConstOperandAbstains866v
  (`R11V866_CONSTOPND_OFF`).
- `emitUnknownInsts858`'s check loop: the position of each connection, §
  stubUdpTailOpAbstains866v (`R11V866_UDPTAILOP_OFF`), and the parameter
  trust of § stubParamConstTrusted866v (`R11V866_PACONST_OFF`) at the
  whole actual, a bit-select index, a replication count; value858's
  parameter arm asks the same test.
- New `stubParamTrusted866v` (ModuleEmit.cpp) and `paramConstTrusted863v`
  (TypeEmit.cpp: pass 863's trust test, moved out of
  boundReadsParamConst863 unchanged, which now calls it).
- `paramReadConst866` and `connNamedConstFold866` unchanged: pass 868 reads
  them as delivered.

## The master's items

(a) Law 1: the window was a copy of the known arm's sequence (five saves,
five restores, the same order); now one guard both construct. The known
arm's bytes: every neighbour case and every K cell byte-identical to the
base; the gate's content scan holds the suite rows. Law 2: the six known
faults and the five differences are the tables above. Laws 3 and 4: one
read (paramReadConst866) for the connection and the override; law 4 a
second encoder (table above). paramReadConst866 had no guard: 11 of the 14
pass-863 shapes wrote a value golden does not write at the stub's port and
override; now pass 863's own test plus three shapes.

(b) The merged arm, in order: the window opens (ConnWindow866v), then
pass 864's written-form reader (`arrayElemImpliedActual864`, `!h`), then the
bare-name folds (connNamedConstFold866, `!h`), emitExpr, pass 864's `.*`
span, hcConcatFolds866, hcConstFolds809. Pass 864's reader comes first and
the name folds act only where it wrote nothing: right (an implicit or `.*`
element is a bare identifier, never a parameter). Instance arrays (IA
cells, both views): known module bare, implicit, `.*`, select,
concatenation, parameter, literal, operation, parameter index: the base's
bytes (pass 864's and the base's); unknown module: bare, implicit, `.*`,
select, concatenation, literal the base's bytes; parameter, operation,
parameter index moved toward golden (G-15 to G-13, no new key) and wrong at
pass 858's residue: golden's definition view writes a `module_array u1`
holding the two elements, ours one ref_module (efc_lib's M3). Ordered
`(P, a)` converts. Pass 864's 26 cases and pass 858's stub cases: the
base's bytes but the five residues above.

(c) The eleven abstentions one step beyond (X, S, H cells): no cell right
before and wrong after; the steps beyond that broke are fixes 1 to 3.

(e) The five residue cases of pass 858 that now read STRICT_EQUAL: R/q01,
R/q09 and U/p09 put the parameter in the module HEADER (`module top
#(parameter P = 1)`), an axis neither the implementer's cases nor mine had:
copied as tests/probe/v11u866repro/cases/E/q01_hdrparam, q09_hdrparam_idx,
p09_hdrparam_ov (gated, equal). R/q04 `{1'b1, 1'b0}` is W/w10 and L/n_neg
`-1` is W/w08 with other names: not copied.

(f) Earlgrey: see the gate section.

(g) The rows left: see the gate section.

## Where this pass meets pass 864 as verified

Pass 866's hunks in emitInstance: (1) the window guards (pushed head lines
about 37625 to 37720: replaced by ConnWindow866v; mine), (2) the inline
enum and § connActualParamFold folds (about 38085 to 38245: now
connNamedConstFold866; the implementer's), (3) the inline §
hcConcatReducesWhole814 fold (about 40400 to 40516: now hcConcatFolds866;
the implementer's). The verified 864 patch changes emitInstance at 37798
(the written-form reader and the bare-identifier undo, `R11V864_BAREUNDO_OFF`)
and at 40255 (the `.*` span, `wildcardConnRefOneColumn864`): neither range
overlaps a hunk of this pass (the nearest: 864's 37798 starts after this
pass's guard hunk ends, inside the same `if (auto expr = connE9)` block;
864's 40255 ends before this pass's 40400). Order where both stand: window
(866), written-form reader and undo (864), name folds (866), emitExpr, `.*`
span (864), concatenation fold (866), hcConstFolds809: as in the base.
emitInterfaceInstance, the module_array listing (emitModuleArray),
emitModuleDefPorts, the scalar ref_module listing (`connWrittenForm864`),
`dotStarPort864v`, `primTopSynth864v`: no hunk of this pass. stubConnPorts307
and emitUnknownInsts858 (this pass) are not touched by 864.

## Prediction of the gate's movers (written before the gate)

On the verified binary, stages probe, surelog, uhdm2rtlil, svtests, against
the pushed head's baselines (which do not hold pass 864's promotions):
- probe: regressions=0, conversions=0; only-fresh = 39 (the implementer's
  cases) + 71 (mine, tests/probe/v11u866repro) + 26 (pass 864's) = 136, all
  EQUAL. The census of deaths: the four known deaths only.
- surelog: regressions=0; conversions = the implementer's 132 lines (66
  tests both modes) + pass 864's 7 lines = 139, unless one of my abstentions
  holds back a stub one of the 66 needs (none of the 66 has a constant
  conditional, a cast of a constant, a udp-road tail operation, or an
  untrusted parameter read that I know of; a missing one is read row by
  row).
- uhdm2rtlil: regressions=0; conversions = pass 864's 6 lines.
- svtests: regressions=0, conversions=0.

## Gate (the verified binary, stages probe, surelog, uhdm2rtlil, svtests)

- probe: regressions=0 conversions=0 changes=0 only-fresh=136
  only-committed=0 (as predicted: 39 + 71 + 26).
- census of deaths: runs=144362 deaths=4 (the four known cells of
  results/known_deaths.txt, slang's std::get), 0 the base does not have;
  signal=0 timeout=0.
- surelog: regressions=0 conversions=139 changes=0 (as predicted): the
  implementer's 66 tests (132 lines) all kept, plus pass 864's PoundParam,
  ParamOverrideNoParensPorts, z2.v (both modes) and
  t_interface_array_nocolon_bad.v (default). No SLANG_CRASH (Earlgrey
  CMP_NOTEQUAL as in the base).
- uhdm2rtlil: regressions=0 conversions=6 (pass 864's).
- svtests: regressions=0 conversions=0 changes=0 (the one TIMEOUT row,
  uvm_tb_build_ss_tb.sv, is the base's).
- exit status 1, from the law index check alone: this README was edited
  after the last regeneration, which the sweep read as stale (the index
  then named this directory as also mentioning a law of pass 819 and the
  switch R11V866_OFF). Regenerated after the gate; `--check` reads it
  current; no database depends on it.

## Content scan (gate against control/base863)

content moved: 299 pairs (163 NOT_EQUAL, 136 ONLY_SWEEP = the probe
stage's fresh cases, 2 RAW_STRICT_EQUAL: r11u123canon t07_nested_struct_dag16
and sv-tests tnoc, content equal). NOT_EQUAL: probe 1, surelog 157 lines
(139 conversions + 18), uhdm2rtlil 6 (pass 864's conversions), svtests 1.
The 18 surelog lines that move and do not convert (both modes), by keys
golden / base / ours, novel keys 0 in every one:
sctag_snpdp G-148 -> G-44; sparc_exu_shft G-151 -> G-135; GTYE3_COMMON
G-718 -> G-308; GTHE3_COMMON G-679 -> G-303; OSERDESE3 G-71 O+5 -> G-38 O+5;
HBM_ONE_STACK_INTF G-2777 O+50 -> G-656 O+50; HBM_TWO_STACK_INTF G-5575
O+104 -> G-1336 O+104; Master_AXI_Read_Data_Channel G-3 -> G-0 (a value);
t_param_no_parentheses O+53 -> O+0 and t_interface_array_nocolon G-21 O+18
-> G-6 O+0 (pass 864's, default mode).

Against the implementer's scan: 17 Unisim tests the implementer moved
(toward golden by keys, novel 0) keep the base's bytes here: BITSLICE_CONTROL,
CMACE4, CMAC, GTHE3_CHANNEL, GTHE4_COMMON, GTYE3_CHANNEL, GTYE4_COMMON,
HSDAC, ILKN, ISERDESE3, PCIE_3_1, PCIE40E4, PCIE4CE4, RX_BITSLICE,
RXTX_BITSLICE, TX_BITSLICE_TRI, TX_BITSLICE. None converts on either
binary. Cause (HSDAC, measured): `localparam [152:1] SIM_DEVICE_REG =
SIM_DEVICE;` with `SIM_DEVICE = "ULTRASCALE_PLUS"` at `.SIM_DEVICE
(SIM_DEVICE_REG)`: golden's constant is the string's width (vpiSize 120),
the implementer's wrote the localparam's (152); fix 3 abstains on that
actual (its trust test refuses the chain; trace `§
stubParamConstTrusted866v abstain: SIM_DEVICE_REG`), and pass 858's abstention is per instance, so the whole instance
keeps the base's bytes. `R11V866_PACONST_OFF=1` gives the implementer's
bytes on HSDAC. Residue case G/p_str_chain (golden 24, the implementer's
40, ours the base's). The next step: a string-literal chain's width rule
(golden the literal's own width), which would let the stub write these 17.

## The rows left (item g: golden's first difference, definition view)

- UtdSV/efc_lib.v: golden `module_array u_lat` (line 48) with its elements;
  ours one `ref_module u_lat` with ports: pass 858's M3, an unknown
  module's instance array (residue A of this directory: IA_u_*).
- UtdSV/fpu_in_ctl.v: golden `module_inst i_inq_rdaddr_del_dec` line 514
  with `part_select inq_rdaddr_del_dec_in` at port `din` line 515: ours
  leaves the instance out (G-17 O+0), another cause (an unknown or a
  known module's instance under a generate scope, not a stub actual).
- Verilator/t_lint_implicit_port.v: golden the implicit net
  `implicit_write` at 15:31, ours at 14:52: the implicit net's home
  (the first reference golden takes), not this pass's.
- Icarus/ivltests/sp2.v: ours one `logic_net Clk` 44:38 golden does not
  write (G-0 O+1): an implicit net of an unknown instance's port.
- YosysTests/regression/issue_00655/top.v: golden `attribute dont_touch` at
  1731:4 on `sdram_trrdcon_ready` (G-20 O+5): attributes of nets, another
  cause.

## Landing check (master, land-change 1a)

The verified patch merged on the head that holds pass 864 as verified and
pass 865 (the verifier's base held pass 864 as delivered and not pass
865). The merge had no conflict. The three merged sources are the
verifier's plus exactly the lines by which those two states differ.
Where the passes meet: the trust test this pass moved out of
§ boundReadsParamConst863 (`paramConstTrusted863v`) now holds pass 865's
§ boundUnszDecRanged865v, which answers "trusted, at size -1" for a
ranged untyped parameter set by an unsized decimal; the stub's reader
(`stubParamTrusted866v`) abstains on every answer that carries a size, so
the stub gives the base's bytes there as before. The landing binary
against the binary of the head plus pass 865, both views, golden Surelog
v2.3.

Held-out cells of the master (`landing/z01` to `z04`, written without the
pass's cases open):

- `z01` (`ghost u(.a(a), .w(W), .l(L), .y(y))`, a parameter and a
  localparam of the parent as actuals): not equal before, STRICT_EQUAL in
  both views.
- `z02` (a bit-select, a concatenation of part-selects and a sum of
  signals as actuals): STRICT_EQUAL before and after, the same bytes.
- `z03` (`ghost #(.A(5), .B(P), .C({4'h3, 4'hc}), .D(68'b...))`): not
  equal before, STRICT_EQUAL in both views.
- `z04` (a known instance beside an unknown one in a generate block whose
  actual is `$unsigned(a[2:1])`): not equal before, STRICT_EQUAL in both
  views.

No held-out cell has an object key golden lacks.

The landing cells of the earlier passes (282): 281 give the same bytes in
the definition view and 279 in the elaborated view. The others are
Surelog's deaths on v11u771 `z02` and v11u793 `z03` in the elaborated
view (as on every landing) and v11u844 `z04`, which gives no database on
either binary.

The pass's own cells and those of the passes it stands on, 366 a view:
the 110 gated cases of this pass are STRICT_EQUAL in both views; the 69
gated cases of pass 864 and the 57 of pass 858 give the same bytes, and
so do pass 864's 23 evidence cells. Five evidence cells of pass 858 move
to STRICT_EQUAL, the five the verifier names. By object keys 226
cell-views are nearer, 506 the same and none further; no cell has a key
neither golden nor the base has. No run died.

### The landing gate

One gate for passes 865 and 866, on the binary that holds both, all five
stages, exit 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=188 only-committed=0
    evidence    runs=144583 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=150 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Of the 150 conversions of the Surelog stage 132 are this pass's, the
verifier's 66 tests in both modes (37 of UtdSV, 21 of Unisim, 8 of
YosysTests), and 16 are pass 865's. Two need both passes:
Master_AXI_Read_Data_Channel.v of YosysTests issue_00810 in both modes,
which pass 865 moved from 43 to 19 keys and this pass finishes; they are
promoted with this pass. 110 of the 188 fresh probe cases are this
pass's (39 of the implementer, 71 of the verifier), all EQUAL. Content
scan against the control sweep of the head: every moved database is one
the scan of this pass's verifier or of pass 865's verifier names, and
none else.
