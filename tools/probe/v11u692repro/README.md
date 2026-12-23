# Pass 692, verifier (v11u692repro)

Verifier of tools/probe/r11u692repro on base 23ba85b55 (slang v12.2, Surelog
and UHDM v1.96, uhdm2rtlil v0.71.4), in the implementer's worktree, the patch
applied as it was left.  Direction everywhere: LHS / `-` / golden = Surelog,
RHS / `+` = ours.

## Verdict

- § clsScopedAliasRenamesTarget692: **ACCEPT-WITH-FIX** (§ clsAliasPreemptedByUnitOrModuleTd692v).
- § elabConnHpPsBoundParamOperand692: **ACCEPT-WITH-FIX** (§ hpPsFoldAllOrNone692v).

## Reproduced (implementer's binary and the verified one)

- The 23 cases under tests/probe/r11u692repro: STRICT_EQUAL in both modes.
- The residues of tools/probe/r11u692repro: the same verdicts as the implementer's README.
- Rows, run on each row's own command line, key distance pristine -> verified:
  - ClassScopedClassTypedef: 10 / 13 -> 6 / 6, STRICT_EQUAL in both modes.
  - ClassScopedTypedefMember: 18 / 38 -> 11 / 14.
  - typeparam_relay_member_range: 22 / 22 -> 8 / 8, STRICT_NOTEQUAL fullname.
- The idnew flags a08 and a15 are explained by base residues.
  - a08, -elabuhdm: golden holds 11 type_parameter and param_assign objects at 1:17. Ours holds 8 at 0:0 plus 3 at 1:17. The base holds 1. This is the same location residue a16 shows on the base.
  - a15: the representative `x_t` spans golden's 11:13, but its parent is class_defn where golden has module_inst. The base has the same parent.

## Breaks found and fixed

1. **§ clsAliasPreemptedByUnitOrModuleTd692v** (`R11V692_CLSALIASPRE_OFF`, UhdmExporter.cpp, clsAliasFirst692).
   - Surelog's bindTypedefs_ walks the typedefs of the file scopes and of the modules before those of any class.
   - With a `$unit` typedef `typedef ty::s_t u_t;` (k02), golden names T's one object `u_t`, parented at ty, and the class alias `a_t` gets the clone with a vpiTypedefAlias. A module typedef `m_t` (k03) does the same.
   - The implementer's binary renamed T to `a_t` at ty. Neither golden nor the base has that key.
   - A package-scope typedef does not do this: in k01 golden still renames to the class alias, and the law is right there.
   - The fix makes the law abstain, which restores the base bytes. It does so when a typedef outside every class and package names `C::T` (the last two names of the scoped name). k02 and k03 are residues.
2. **§ hpPsFoldAllOrNone692v** (`R11V692_HPPSALL_OFF`, ExprEmit.cpp, hpPsParamFold692).
   - The path text prints the value for every occurrence of the parameter in the select's brackets. The fold only replaces direct operands of the bound's top operation.
   - So a read nested deeper (q04 `(IdxWidth-2)*1`) or a bare bound (q06 `[Off+1:Off]`, and the implementer's own residue p23 `[IdxWidth+1:IdxWidth]`) stayed a ref_obj. The rewritten text then named it with the value: `work@dut.r.id[2 + 1:2].id.IdxWidth`. Golden and the base both write `...[IdxWidth + 1:IdxWidth]...`.
   - The fix collects the candidates first. If a ref_obj of a candidate's name is left anywhere in either bound, the law abstains whole, with base bytes. p23 stays nearer than the base: golden's objects missing go 33 -> 26.

## Held-out grid (cases under tests/probe/v11u692repro, residues under tools/probe/v11u692repro)

Axes of law 1: the order of names against the order of declaration (k06, k07 with a forward `typedef class`); case, prefix, length and digit in the names (k08, k09, k10, k18); the alias class in another package (k04 is rejected by Surelog with CP0317, so there is no golden; k05 is equal on both); a package, $unit or module typedef of the same target (k01, k02, k03); the target a local alias of its class (k11, Surelog CP0317, no golden); an interface class target (k12); classes in a module (k13); a nested alias class (k14); the alias used only as `po::a_t` (k15); the target's type used by a module variable (k16); a generic alias class (k17); a generate-if user (k19); a method's argument, return and local, and an initial-block local (k20).

| cell | default P -> N | -elabuhdm P -> N | reading |
|---|---|---|---|
| k07, k08, k10, k12, k15, k18 | not equal -> STRICT_EQUAL | not equal -> STRICT_EQUAL | the law, golden's order is the byte order of the class key |
| k06, k09, k05 | equal, unchanged | equal, unchanged | the other side of the order |
| k01 | STRICT_NOTEQUAL line both | CMP_FAIL -> STRICT_NOTEQUAL line | nearer; pk_t's location is a base residue |
| k02, k03 | base bytes (fix) | base bytes | residue: the $unit/module typedef's rename |
| k13, k14, k17 | base bytes | base bytes | gaps: golden renames, the law reads no such class |
| k16, k19, k20 | nearer (go 3->2, 5->4, 3->2) | nearer | no key above golden's or the base's |
| CA672 c01, c03, c04, c07 (pass 672's residues) | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL | the law |

Master's cells: c01 and c02 are STRICT_EQUAL in both modes, with golden's objects missing at 1/0 and 0/0. In c03, golden's per-target behaviour is as follows.
- The class specialization `b_t` is renamed (ours too).
- `a_t` is the head of a chain, since `ch::chain_t` aliases it. Golden renames it and clones `inh_t` and `chain_t`; the law abstains (the A line, a17).
- The struct, enum, int and queue targets get golden's clone at the target's span with the alias class as parent, which is a boundary (B, a01 against a09). Ours keeps the base's other residues there.

Axes of law 2: the value form (an expression, a sized literal, hex, `int` signed, 32'd); the parameter's place (right operand, nested, twice in one bound, a bare bound beside an operation, in a cast, in `$clog2`, two parameters); the identifier boundary (`I` against `Ix`); the actual's form (a concatenation, a conditional); an output to a member path; an instance array; an unconnected port and implicit `.name` after a fold; a primitive's terminal; an instance in a generate-for that reads the module's parameter; a path rooted at an unpacked array element.

| cell | default | -elabuhdm | reading |
|---|---|---|---|
| q01, q02, q08, q10, q11, q13, q14, q18, q20 | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL | the law |
| q22 | CMP_FAIL -> STRICT_NOTEQUAL fullname | the same | the law fires; a base full name remains |
| q16 | nearer (go 21 -> 14) | nearer | ua folds; ub has a bare bound, so it abstains |
| q04, q06 | base bytes (fix) | base bytes | residue: golden folds every read |
| q03, q05, q07, q09, q12, q15, q17, q19, q21 | base bytes | base bytes | gaps (A lines) or not this law's (q17: equal by -elabuhdm) |

Master's h01 and h02, per actual, against golden:
- The law fires and both the name and the constant are golden's on these actuals: u0, u1, u2 (and u3 by another law) of h01, and u5, u6, u7 of h02.
- It does not fire on these, where golden folds:
  - nested `IdxWidth+MP-1` (u4 of h01);
  - direct bounds (u5 of h01);
  - `arr[1].id` with an untyped localparam (u6 of h01);
  - `$clog2` (u7 of h01);
  - indexed and bit selects (u0, u1, u4 of h02);
  - a generate block's own localparam (gb of h02).
- The interface path `b0.r.id[W2-1:0]` (u3 of h02): the part select and the typespec reference are golden's (`work@top.x0.u3.pop.b0.r.id[2 - 1:0].id`). The hier_path keeps the base's `W2` name where golden folds.
- No key is added that golden lacks. idnew is 0 on h01 and h02 in both modes.

The drain caveat of the implementer: `hpPsParamRefs692` is drained only where the actual's `h` is not null. A fold on an actual whose `h` is dropped would leave entries that name objects no walk reaches (gc). No cell of the grid shows a stray name: q15 (an instance array), q16 (`.v` and `.v()` after a fold), q19 (a primitive) and the interface path of h02 are all clean.

## Switch-off identity

- `R11U692_OFF=1` on the verified binary against the pristine binary: 338 cases x 2 modes = 676 databases byte-identical.
  - The cases are the implementer's 54, the master's 5, the 238 cases of passes 672 and 686, and the verifier's 42.
  - Two cases of pass 672 (ix/a05, ix/c15) are rejected by slang, so they have no database.
- `R11V692_OFF=1` against the implementer's binary: 676 identical.
- With the fixes on, against the implementer's binary, only these cells differ: p23, k02, k03, q04, q06, q16.
- Each law's own switch alone changes only its own law's cells. With CLSALIAS_OFF the HP and h cells still differ; with HPPSPARAM_OFF the CA, c, SP s03 and 672 ca cells still differ.

## Predicted movers of the gate (written before it ran)

- probe: regressions=0. 44 new cases EQUAL (the implementer's 23, the verifier's 21).
- surelog: ClassScopedClassTypedef converts in both modes. Content moves with no status change: ClassScopedTypedefMember, BuildUVMPkg (`uvm_resource_pool::table_q_t` renames `rsrc_shared_q_t`).
- uhdm2rtlil: typeparam_relay_member_range moves CMP_NOTEQUAL -> STRICT_NOTEQUAL in both modes.
- svtests: no status change. Every UVM row is DIFFERENT on the baseline. Their content may move by the same `table_q_t` rename.

No independent verifier other than this one ran.

## Gate (verified binary; stages probe, surelog, uhdm2rtlil and svtests): exit 0

- probe: regressions=0 conversions=0 changes=0 only-fresh=44. These are the implementer's 23 cases and the verifier's 21, all EQUAL.
- surelog: regressions=0 conversions=2. CONVERSION ClassScopedClassTypedef default and testflags, CMP_NOTEQUAL -> CMP_EQUAL.
- uhdm2rtlil: regressions=0 conversions=0 changes=2. CHANGE typeparam_relay_member_range default and testflags, CMP_NOTEQUAL -> STRICT_NOTEQUAL (fullname).
- svtests: regressions=0 conversions=0 changes=0.

The movers are the predicted ones.

## Content scan against the control sweep of 23ba85b55

- 56572 pairs read STRICT_EQUAL.
- 44 pairs are ONLY_SWEEP: the new probe cases.
- 4 pairs read RAW_STRICT_EQUAL: Tnoc in both modes (no key differs, base against verified), probe r11u123canon t07, and one sv-tests row.
- 209 pairs read NOT_EQUAL or STRICT_NOTEQUAL. The verifier reran the pristine binary in this worktree on 81 of them: every suite row, and every fifth sv-tests row.
  - The suite rows: 45 pairs are STRICT_EQUAL under `--canon-fullname 2`, so the pass did not touch them; the control's checkout path explains their scan reading. They are ApbSlave, SimpleUVM, Scoreboard, MiniAmiq, SeqDriver, prim_lfsr_perm and the ibex rows.
  - BuildUVMPkg moved by 8225 -> 8221 in both modes.
  - All 32 sampled sv-tests rows moved. Every one is a UVM user: the chapter-16 `-uvm` rows, the chapter-18 constraint rows, testbenches, generated, uvm.
  - Each moved row moved by the same four keys, toward golden, with key distance -4. The keys removed are `rsrc_shared_q_t ^uvm_resource_types`, its ref_typespec, and the representative `table_q_t ^uvm_resource_pool` (or `<pkg>::table_q_t ^module_inst`). The key added is golden's `class_typespec table_q_t ^class_defn uvm_resource_types`.
  - No other key moved.
- uhdm2rtlil rows whose database bytes moved with an open verdict: typeparam_relay_member_range only.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 687 to 691, built in
the main tree, against the binary of that head. Six held-out cells
(`landing/`) and the six cases of the three clause pairs, default and
`-elabuhdm`: every run exits 0, no object neither golden nor the base
has, no key of golden lost, no key above golden's and the base's
count. Order-free distance of the dumps to golden (base to patched;
golden's objects missing, base to patched), default / elaborated:

| cell | default | elaborated |
|---|---|---|
| c01 aliases of two targets from classes named before and after the holder, a function's return and argument, an unused alias | 70 to 0 (6 to 1), STRICT_EQUAL | 82 to 0 (12 to 1), STRICT_EQUAL |
| c02 five alias classes by name order around the holder, `$unit` | 50 to 0 (5 to 0), STRICT_EQUAL | 75 to 0 (11 to 0), STRICT_EQUAL |
| c03 specialization, struct, enum, int and queue targets, a derived class, a chain, the same class, a generate-for | 170 to 159 (29 to 28) | 316 to 301 (56 to 53) |
| h01 bounds over a localparam, a module parameter, an untyped and a package parameter, two parameters, a low bound, an array element, `$clog2`; two instances | 859 to 581 (160 to 106) | 497 to 411 (102 to 72) |
| h02 indexed selects, a plain vector, an interface path, a bit select, a concatenation, an operation, a generate-for, a continuous assignment | 813 to 499 (159 to 97) | 825 to 667 (169 to 123) |
| z02 a bare bound, a nested read, the direct operand, both bounds; two instances | 487 to 411 (89 to 75) | 275 to 247 (55 to 47) |

The clause pairs read as the laws state: the first case of each pair
converts (the fold's p01 keeps 2 keys on each side, parents), the
second keeps the base's bytes. A seventh cell (a `$unit` and a module
typedef of the class typedef) is not judged: Surelog rejects it
(CP0317).

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: Surelog ClassScopedClassTypedef converts (default
and testflags, CMP_NOTEQUAL to CMP_EQUAL with the strict comparison
equal); uhdm2rtlil typeparam_relay_member_range moves from
CMP_NOTEQUAL to STRICT_NOTEQUAL (fullname) in both modes; probe 44
new cases, all EQUAL; sv-tests and the downstream stage: no mover.
Content scan against the sweep of the previous head: the two rows
above, ClassScopedTypedefMember and BuildUVMPkg (both modes, toward
golden, still open) and 156 sv-tests rows that use the UVM classes
(the class-scope alias rename in `uvm_resource_pool`, toward golden,
no verdict moves); every other database is identical.
