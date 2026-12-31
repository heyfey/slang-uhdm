# Pass 875 (implementer): the read of a parameter in the elaborated view

Direction everywhere: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

Base: the pushed head 2b59170af3 (passes up to 870). Base binary: the
slot's pristine build of exactly that tree. Control sweep: base870.

## Step 0: the rows on the base binary (both modes)

All 28 rows run through `vg.sh --corpus surelog --mode both --filter ...`
on the base binary (every row `golden cache hit`; Surelog ran on none of
them). Every run exited 0 (no death). Every row reads CMP_NOTEQUAL in both
modes, and the first difference and the object-key distance are the same in
both modes (go = keys only golden has, oo = keys only ours has, idlist23).

| row | first difference (uhdm-cmp, golden / ours) | go / oo |
|---|---|---|
| Icarus pr542.v | logic_typespec (unlocated) / int_typespec 23:10 | 4 / 0 |
| Unisim OSERDESE3 | logic_typespec / int_typespec 73:15 | 22 / 1 |
| Unisim ISERDESE3 | logic_typespec / int_typespec 77:15 | 65 / 1 |
| Unisim TX_BITSLICE_TRI | logic_typespec / int_typespec 82:14 | 95 / 2 |
| Unisim HSADC | logic_typespec / int_typespec 107:14 | 135 / 12 |
| Unisim HSDAC | logic_typespec / int_typespec 103:14 | 127 / 0 |
| Unisim TX_BITSLICE | logic_typespec / int_typespec 91:14 | 183 / 2 |
| Unisim RX_BITSLICE | logic_typespec / int_typespec 102:14 | 199 / 2 |
| Unisim RXTX_BITSLICE | logic_typespec / int_typespec 119:14 | 273 / 3 |
| Unisim BITSLICE_CONTROL | logic_typespec / int_typespec 137:14 | 335 / 1 |
| Unisim GTHE3_COMMON | logic_typespec / int_typespec 196:14 | 303 / 0 |
| Unisim GTYE3_COMMON | logic_typespec / int_typespec 202:14 | 308 / 0 |
| Unisim HBM_ONE_STACK_INTF | logic_typespec / int_typespec 921:14 | 456 / 0 |
| Unisim ILKN | logic_typespec / int_typespec 299:14 | 599 / 0 |
| Unisim GTHE4_COMMON | logic_typespec / int_typespec 226:14 | 799 / 0 |
| Unisim GTYE4_COMMON | logic_typespec / int_typespec 250:14 | 859 / 0 |
| Unisim HBM_TWO_STACK_INTF | logic_typespec / int_typespec 1785:14 | 920 / 0 |
| Unisim CMAC | logic_typespec / int_typespec 499:14 | 1215 / 0 |
| Unisim CMACE4 | logic_typespec / int_typespec 549:14 | 1399 / 0 |
| Unisim GTHE3_CHANNEL | logic_typespec / int_typespec 777:14 | 3163 / 2 |
| Unisim GTYE3_CHANNEL | logic_typespec / int_typespec 858:14 | 3614 / 2 |
| Unisim PCIE40E4 | logic_typespec / int_typespec 1278:14 | 4509 / 0 |
| Unisim PCIE4CE4 | logic_typespec / int_typespec 1355:14 | 4893 / 0 |
| Unisim PCIE_3_1 | logic_typespec / int_typespec 1319:14 | 5399 / 0 |
| Unisim FE | constant 111:35 under real_var / none | 9 / 0 |
| Unisim GTHE4_CHANNEL | constant 1245:29 under real_var / none | 1729 / 0 |
| Unisim GTYE4_CHANNEL | constant 1214:29 under real_var / none | 1641 / 0 |
| Unisim GTM_DUAL.sv | constant 1002:23 under real_var / none | 1429 / 3 |

Which tool moved them: none of these rows is in
`results/moved_by_slang-v12.3-surelog-v2.3.txt` as a slang-side change of
the read; the D and E behaviour is Surelog's (CompileHelper::setRange and
the elaborated variable's initializer), measured on minimal cells below.

## Where the exporter writes the constant of a parameter read (elaborated module)

| site | function (file) | typespec it attaches | rows |
|---|---|---|---|
| the ELABORATED param_assign Rhs of the read parameter | `patchParamTypespecs`' readFold9 arm (src/ParamEmit.cpp, the `makeBareVecParamTs` call), decided by `paramNameIsRead` (syntax, ParamEmit.cpp) or `paramCaFoldRead` (AST, ParamEmit.cpp: § caOperandScanRead49 / § selectReadNeedsReduce50 scans) | the unlocated bare logic_typespec when the read predicate holds, else the parameter's own (`makeParamTs`) typespec | D: all 24 |
| a variable's initializer that names a parameter | the NamedValue arm of the elaborated variable writer (src/ModuleEmit.cpp, "A PARAM-ref init ... FOLDS to the param's value") | a copy of `makeParamTs`, ref fullname the variable | E: all 4 (the arm takes an integral value only: a real parameter writes nothing) |
| a port connection actual that names a parameter | the elaborated port's high conn (emitExpr fold) | none (golden: none) | none |
| a folded read of a parameter in a continuous assignment, a program variable, a function's localparam, a generate scope (F) | the read fold of emitExpr (src/ExprEmit.cpp) | a copy of `makeParamTs` | F cells only |

The lead's reading "the constant of the read carries the logic_typespec" is
corrected by golden: at the READ SITE golden writes no typespec (t10: the
port's high conn constant has none). What golden changes is the parameter's
OWN elaborated value constant: CompileHelper::setRange
(third_party/Surelog/src/DesignCompile/CompileHelper.cpp:6492-6517) replaces
the typespec of the constant getObject / getValue hands back
(CompileExpression.cpp:331-342, 1265-1283) with a fresh unlocated
logic_typespec `[lr:rr]` (bound constants `UINT:<n>` only) whenever the
instance's Value of the parameter has a range (`if (lr || rr)`; the Value's
range is the declaration typespec's first range, CompileHelper.cpp:6470-6486).
So the decision is "does Surelog's elaboration resolve this parameter by name
at some site of the instance", and it is already ONE predicate in the
exporter: `paramNameIsRead || paramCaFoldRead` at the readFold9 arm. D is the
sites that predicate misses.

## The regrouping (by mechanism)

| # | mechanism | minimal source | rows | nearest | after it |
|---|---|---|---|---|---|
| D1 | a bare parameter name in the INDEX of a bit-select the reducer reaches (a continuous assignment's whole right side) is resolved by name: its value constant is retyped | r11u867 T/t01 `assign o = v[P]` | pr542 x 2 | pr542 (4 / 0) | none |
| D2 | a bare parameter name as an instance's PORT CONNECTION actual is resolved by name (module body and an instantiated generate block, a known and an unknown module) | r11u867 T/t10 `sub u(.a(P))` | 23 Unisim x 2 (SIP_* instances in a taken generate branch) | OSERDESE3 (22 / 1) | OSERDESE3: `localparam real X_REG = X` (golden a constant UINT:2, ours a ref_obj); ISERDESE3 and 16 more: pass 866's stub of an unknown module |
| E | a variable initialised from a real parameter: golden writes the parameter's elaborated value constant under the variable | r11u867 E/e01 | 4 Unisim x 2 | FE (9 / 0) | FE: the string typespecs of `reg [96:1] X_REG = X` |
| F | a folded read of a string-valued parameter writes a typespec copy golden lacks | v11u867 F cells | none | - | the constant's form (STRING against UINT: pass 871's) |

F is not taken: no suite row stands on it first, and golden's constant there
is `STRING:ab` with no typespec where ours is a UINT constant with an
int_typespec copy: the form of the constant, pass 871's ground. Its cells
are unchanged (byte for byte, below).

## The grids (cases/D, cases/T, cases/E; both views; prun.sh, PJOBS=2)

Every cell: golden (Surelog, `ERR:`/`SNT:` free), the base binary and the
final binary, uhdm-cmp then the strict comparator, and the elaborated
param_assign's typespec read per parameter (pats.sh: BARE = the unlocated
logic_typespec of setRange, or the declaration's typespec with its span).

| | cells (both views) |
|---|---|
| all | 190 |
| right on the base | 64 |
| right after | 160 |
| right on the base and wrong after | 0 |
| wrong on both | 30 (named residues below and causes of other passes) |
| an object key neither golden nor the base has (idlist23, every cell) | 0 |

D, the site axis (`parameter [3:0] P = 8` unless noted). Golden BARE:
`assign o = v[P]` (s01), `v[P] & 1'b1` (s04), `v[P+1]` (s25), `v[P[2:0]]`
(s35), `((w&w)&1'b0)&v[P]` (s34), an implicit-net left side (s38), in a
concatenation `{1'b0, v[P]}` (s45, s47), `v[(P & 4'h3) ^ 4'h1]` (s46), a
parenthesized operation in the index (s48), a header parameter (s49, s51,
s54, s55), a sized-literal default (s50, s53); a port actual `.a(P)` for a
known (s06) and an unknown (s07) module, in an if-generate (s09, s10) and a
for-generate (s22) block, two instances (s21), an ordered connection (s29),
an instance array (s30), an interface's module (s37), a genvar actual beside
(s42), a select of P to an unknown module (s32), a select in the index in a
generate block (s39). Golden keeps the declaration typespec: `v[P] & w`
(s02), `w & v[P]` (s03), `v[P+:2]` (s05), `v[w + P]` (s40), `.a(P+1)`
(s08), an override (s11), net and variable initialisers (s12, s13), a
procedural index (s14), a localparam's right side (s15), a delay (s16), a
case-generate (s17), a bare index in a generate block (s19, s33), an
overridden parameter (s20), `.a({w,P})` (s23), an untaken branch (s24),
`1'b1 ? v[P] : w` (s26), an output-side select (s27, s31), `.a((P))` (s28,
s44), `Q[P] & w` (s36). A package parameter as the actual (s43) and a
function argument (s18) are not this parameter's read (unchanged, CMP_FAIL
for other causes on both binaries).

T, the type axis (`.a(P)` p_*, `v[P]` i_*): ranged, signed, logic, bit,
typedef'd (p_td), a localparam, a string-valued and an ascending range take
the bare typespec; integer, int, untyped, `[0:0]`-free untyped sized literal
keep theirs: the readFold arm's own gates, unchanged.

E (a variable initialised from a parameter): golden writes the parameter's
elaborated value constant under the variable, at the reference, 64 bits
whatever the variable, with a ref_typespec named after the variable to a copy
of the parameter's real_typespec parented at that reference: `real` (e01
UINT:100, e02 REAL:100.500000, e05 INT:-2, e07 UINT:0, e08 a localparam),
`realtime` (e04), `integer` (e11), an untyped real parameter (e13), an
override and a default instance (e14); e10 (an integer parameter, the
base's integral arm) and e15 (a literal) are equal on both.

## Laws

| law | switch | site | rule |
|---|---|---|---|
| § bitSelIndexNameRead875 | R11U875_IDXREAD_OFF | srlgCaOperandScan49 (src/ParamEmit.cpp) | the index of a bit-select the reducer reduces is reduced on its own: a bare parameter name there is a read (module body), an operation in it runs the operand pre-scan; a continuous assignment whose whole right side is a bit-select is reduced like an operand the walk reached |
| § portBareNameRead875 | R11U875_PORTREAD_OFF | paramCaFoldRead's scan50 (src/ParamEmit.cpp; state portBareReads875 in LawState.h, read by the named-typedef gate in patchParamTypespecs) | an instance's port actual that IS a parameter's unparenthesized name reads it, for a known module (Instance) and an unknown one (UninstantiatedDef), in the body and in an instantiated generate block |
| § realParamVarInitConst875 | R11U875_REALVARINIT_OFF | the NamedValue arm of the elaborated variable initializer (src/ModuleEmit.cpp), value copied design-final by drainRealVarInit875 (src/ParamEmit.cpp; state realVarInit875 in LawState.h) | a variable initialised from a real parameter takes the parameter's elaborated value constant (its value, decompile, size and constant type: no encoder of its own) at the reference with a typespec reference named after the variable |

Abstentions (CLAUSES, residue cells under cases/):
- portBareNameRead875: an ordered connection (s29: golden's high conn is a
  reference to the parameter, ours a folded constant, another writer); a
  signed parameter as the actual (p_sgn, p_int: golden adds a signed
  int_typespec reference to the high conn constant, CompileExpression.cpp:
  4127-4140, no writer of ours); a select of the parameter into an unknown
  module (s32: golden writes the instance with ports, ours pass 866's stub).
  The typespec is golden's in all three; the cells stay open for those
  causes (the unlocated logic_typespec stands at another place in the
  weakly-referenced listing).
- realParamVarInitConst875: a `shortreal` variable (e03: golden parents the
  constant at the param_assign and names the reference after the module), a
  package parameter (e16: no typespec), a parameter set by another
  parameter or an expression (e18: golden folds the param_assign Rhs to a
  constant, ours a reference; the same as OSERDESE3 82:37), a whole value
  outside the 64-bit range (e06: golden UINT:0, our param_assign REAL:
  pass 871's encoders), a generate block's and an interface's variable (e12,
  e17, e19: other writers). These abstain BEFORE an object is minted (the
  base's bytes).

## Measured on the rows (vg.sh, both modes, final binary)

| row | after | next difference |
|---|---|---|
| Icarus pr542.v | EQUAL (strict) | - |
| Unisim FE, GTHE4_CHANNEL, GTYE4_CHANNEL, GTM_DUAL.sv | EQUAL (strict) | - |
| Unisim GTYE3_COMMON, HBM_ONE_STACK_INTF, HBM_TWO_STACK_INTF | EQUAL (strict) | - |
| Unisim OSERDESE3 (2 / 1), ISERDESE3 (41 / 1) | open | `localparam ... X_REG = X` folded: golden a constant, ours a ref_obj (e18's residue) |
| Unisim TX_BITSLICE_TRI, TX_BITSLICE, RX_BITSLICE, RXTX_BITSLICE, BITSLICE_CONTROL, GTHE3_CHANNEL, GTYE3_CHANNEL | open | a constant of a `reg [8*N:1]` string variable initialiser (the constant's form) |
| Unisim GTHE3_COMMON, GTHE4_COMMON, GTYE4_COMMON, HSADC, HSDAC, CMAC, CMACE4, ILKN, PCIE_3_1, PCIE40E4, PCIE4CE4 | open | the SIP_* unknown-module instance: golden a module_inst with ports, ours pass 866's stub (or the gen_scope holding it) |

8 rows x 2 modes convert. Object keys neither golden nor the base has: 0 on
the 24 D rows; on FE, GTHE4_CHANNEL, GTYE4_CHANNEL, GTM_DUAL the 2 keys of
the unparented typespec copy of the first build, fixed (parented at the
reference as golden) before the final binary.

## Prediction of the gate's movers

The 55 Surelog-suite rows small enough to read (single sources under 40 KB,
Surelog's own test directories under 60 KB) that write `parameter [` or
`parameter signed`, run through vg.sh on the final binary (both modes, every
golden a cache hit) and their databases compared with the control sweep:
only Icarus pr542.v moves (to EQUAL). The probe cases of the neighbouring
laws (passes 49, 276, 520, 578, 582, 592, 779, 837, 842, 851, 859, 863, 865,
867, implementer and verifier directories, 1566 cases, both views) are byte
for byte the base's except v11u276repro VR/vr22_xor_index, an open probe row
(NOT_EQUAL in results/golden_probe.csv), which the grid reads STRICT_EQUAL
now (D/s54 is its twin). Predicted: CONVERSION of the 8 rows above in both
modes, of vr22_xor_index and of this pass's cases; no regression.

The stages before the gate, on the final binary (heavy.sh, once each):
`uhdm2rtlil` regressions=0 conversions=0 changes=0; `surelog`
regressions=0 conversions=16 changes=0, the 16 being exactly the 8 rows
above in both modes.

No independent verifier has run on this pass yet (the master assigns one).

## The gate (final binary; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

- probe: regressions=0 conversions=1 (v11u276repro VR/vr22_xor_index
  NOT_EQUAL -> EQUAL, as predicted); the 30 cases of this pass EQUAL
  (only-fresh=30). Evidence cells: 4 deaths, all KNOWN (slang v12.3's
  std::get in a tagged-union constant, pass 853's list).
- surelog: regressions=0 conversions=16 changes=0: the 8 rows above, both
  modes, as predicted.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0.

Content scan against the control sweep (base870): content moved in 89
databases: the 30 new cases (ONLY_SWEEP), the 28 rows of this pass in both
modes, vr22_xor_index, and Earlgrey_f49474bc in both modes (an open row,
CMP_NOTEQUAL before and after). Earlgrey read against golden by object keys:
rv_plic's `parameter logic [NumSrc-1:0] LevelEdgeTrig` is read only as
`.le_i(LevelEdgeTrig)`, and its elaborated param_assign takes the unlocated
logic_typespec (+1 logic_typespec, +1 range, +2 bound constants, the shape
golden writes on D/s06); keys only golden has 746818 -> 746816.
