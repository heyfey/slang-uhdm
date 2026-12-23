# v11u714repro — verifier of pass 714

Base 8c2768d60 (`dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`,
Surelog and UHDM v1.96). The implementer's patch r11u714 was applied
uncommitted in the same worktree; its binary was reproduced byte for byte
(md5 of the tree's build = the implementer's final binary).

## Verdict per law

| Law | Verdict | What changed |
|---|---|---|
| § leftoverRefBareOnBail714 | ACCEPT-WITH-FIX | the range is taken from the definition of the LAST stamp in elaboration order (§ leftoverLastOwnerDef714v), and a relayed deciding parameter abstains (§ leftoverRelayAbstain714v) |
| § funcCfgPatAnyBody714 | ACCEPT | its pair is now e09 against P1 (the implementer's e14 also changed the body line) |
| § caseBReadSharesLeftover714 | ACCEPT-WITH-FIX | it abstains in the `--elabuhdm` view (§ caseBLeftElabAbstain714v) |

StructParamFuncBodyFieldCompare converts in both modes on the verified
binary (`CMP_EQUAL` and strict equal, default and testflags; base
`STRICT_NOTEQUAL fullname(14)`).

## Fixes (switches)

- **§ leftoverLastOwnerDef714v** (`R11V714_LASTOWNER_OFF`, src/ParamEmit.cpp,
  the leftover drain). The implementer's law took the last operation in source
  order over ALL objects of the design whose hier_path read `<owner>.<member>`.
  Golden instead takes the range of the instance that Surelog evaluates last
  among those whose parameter copies the same caller element. Elaboration order
  is the instance tree's preorder in source order. When that instance's
  definition has no range that reads the member, golden writes no clone and the
  leftover stays named.
  - The law's own cells read EQUAL even where the clone is at the wrong line
    (O1, R2 on the implementer's binary): the strict comparator does not reach
    the unparented operation's line. Only the object lists (idnew) showed it.
  - Pairs (golden differs, one property varies):
    - O1 against O2: a child that is elaborated later, with and without a range
      read.
    - G3 against G4: a generate-if instance before or after a plain instance.
    - D1 against D2: preorder, not breadth-first.
  - The fix keys each stamp by its chain of instance source positions, takes
    the maximum per (caller parameter, member), and searches only the source
    span of that stamp's definition, by that stamp's parameter name.
- **§ leftoverRelayAbstain714v** (`R11V714_RELAY_OFF`). When the deciding
  parameter is relayed to a child's parameter (`leaf #(.Cfg(Cfg))`), golden
  parents the leftover at the CHILD's range (R1: golden 26:19, the child's
  range). No stamp of ours records that evaluation, so the law abstains and the
  base bytes stay. Residues: R1, k01.
- **§ caseBLeftElabAbstain714v** (`R11V714_CASEBELAB_OFF`, src/ModuleEmit.cpp).
  In the `--elabuhdm` view, golden binds the last instance's member read to the
  one stamped leftover. A generate-block instance that comes before it gets a
  copy of its own: X7 (`u0`, then `G[0].u2`) has 1 operation, X10 (the reverse)
  has 2, X1 (3 generate instances) has 3, X2 (3 plain instances) has 1.
  - Our law read each stamp's own copy. In X7 and k03 that wrote a second
    unparented operation that golden lacks (k03 elaborated: golden 1, base 0,
    implementer 2).
  - Measured with law C off in the elaborated view: the law moves nothing else
    there (only e13 and k03 differ, both generate cells).
  - In that view the law abstains. The default view, where the row's law
    applies, is unchanged.

Switch nesting: `R11V714_RELAY_OFF` is read inside the `LASTOWNER` branch, so
with `R11V714_LASTOWNER_OFF` the relay abstention is off too.

## The master's items

1. **The unparented clone (k01, k04, k03 elaborated).** Golden's leftover copy,
   followed by its parent chain in g.dump:
   - k01: golden parents it at an unparented clone of `leaf`'s `d_o` range
     bound 35:19 in EVERY context, including `work@top.m0.cfg_pkg::cfg_t.XLEN`
     (g.dump 3886, 912). There are 3 such operations (one per leaf instance)
     and 4 copies. The implementer's binary wrote 47:19, `mid`'s range: the
     law's scan was global, and `mid` (the relay) is declared later. Verified:
     no 47:19, idnew 0, golden-missing 209 → 206.
   - k04: golden's clone is the interface's 34:10 (`bus b` is the last
     instance that copies `Base.XLEN`). The localparam `LCfg` gets none. The
     implementer's binary wrote 46:10 (`LCfg`'s range). Verified: idnew 0,
     golden-missing 81 → 78.
   - The localparam itself is not a boundary: L1 against L2 (`parameter`
     against `localparam` in the port list) and L3, L4 (in the body) are all
     bare in golden, and EQUAL on the verified binary.
   - k03 elaborated: golden 1 operation, base 0, implementer 2, verified 1
     (idnew 3 → 0). The default view has golden 3, implementer 2, verified 2.
   - Golden's parent is a real clone. It is an operation without a parent at
     the bound's span, whose other operand is a clone of the constant `1` (k01
     g.dump 4183-4192). It is not the range's own operation, which is parented
     at the range.
   - How many: one per instance whose own pattern reads the member (default
     view); in the elaborated view, one plus one per generate-block instance
     before the last instance (X grid). Ours writes one per reached stamp
     copy, never more than golden on the 77 cells × 2 modes.
2. **k03 loses golden's objects (`ref_typespec` under an operation: 20 / 19 /
   17).** § funcCfgPatAnyBody714 removes the two. They are the INT pattern
   op's references of `u0` (g.dump 2392-2398) and `G[0].u2` (g.dump
   3229-3235). Golden writes both BARE and without a parent (`ref_typespec ^-`:
   golden 8, base 0, patched 2). So the base's two references under the
   operation are not golden's at that place. golden-missing goes 133 → 126.
   With `R11U714_FCPANYBODY_OFF` the count returns to 19.
3. **Pass 195's gate.** All 278 cases of r11u195repro, v11u195repro and
   r11u109repro (tests/ and tools/), both binaries, both modes:
   - 10 cells moved: f1 b01-b04 and S/s29, F/f08, each in d and e.
   - None is further from golden, none has idnew.
   - Three cells are multi-file cases that slang rejects with both binaries.
   - The gate's reason (pass 109's f1 b01-b04 "keep golden's parented
     reference" on v1.95) no longer holds on v1.96. Each b0x goes from
     `STRICT_NOTEQUAL fullname` to `STRICT_EQUAL` in d, and to
     `STRICT_NOTEQUAL actual` in e (golden-missing 15 → 11).
   - Bodies (g3, each against e09): one `return '{...}` pattern (H1), a body
     that returns its argument (H2), two arguments (H3), a straight copy (H4).
     The reference is bare in golden in every one, in both modes. It is named
     only for a pattern-literal default (P1, which differs from e09 in the
     default line alone).
   - The testflags `actual` abstention: e09-e is `STRICT_NOTEQUAL actual` for
     base and patched alike; that field is not the law's.
4. **Law C's sharing, by identity.**
   - d01 and the row read STRICT_EQUAL under the strict comparator, which
     compares the object every reference is bound to: the drain's leftover and
     the elaborated pattern's operand are one object in golden and in ours.
   - With `--parent 1`, d01 differs in one object only: the `struct_var`
     param_assign's ref_typespec (golden no parent, ours parented). The base
     has the same difference; it is not this pass's.
   - k03 default: golden's `u0`/`u1` reads have their own copies under their
     own operations (g.dump 2437, 2843); `G[0].u2`'s read is a shared object.
   - e11 and e13 `STRICT_NOTEQUAL line`, #984: golden walks the leftover copy
     19:23 (then its ref_typespec) where ours walks the literal `1` (36:42) of
     another instance's read. Ours holds 3 objects fewer: one read that law C
     does not share. It is open; the count is below golden's.
5. **k02.**
   - The law takes 42:10, the unpacked array `other`'s `[Cfg.XLEN-1:0]`, the
     only range that reads `Cfg.XLEN`. That is golden's 42:10.
   - The first three divergences are not this pass's ground:
     1. uhdm-cmp: the range constant `Cfg.AW+1` (41:10) is INT in golden and
        UINT in ours.
     2. Golden keeps the second bailing member's body (`operation 19:15
        ^typespec_member 'Wide'`, `18:14 ^Flag`) and its reads.
     3. The folded member `AW`'s leftover (`constant 35:19 ^typespec_member
        AW`, and golden's own clone 41:10 of the last `Cfg.AW` range) is
        `constant 0:0` in ours.
6. **r11u151struct e07_mod_qual_opmember.** It is inside the law's predicate:
   `pk::build(pk::Base)` with body `r.F = (c.R > 0) && (c.L > 0)` over a
   256-bit member (the bail), and a port range `[Cfg.X-1:0]`. Its shape is
   B/c02's. The "module-qualified" in its name is pass 151's grid label.
7. **B pairs**, rerun on both binaries and both modes:
   - c02/b04: golden bare against named.
   - v2/v4, v5/v6: golden differs by the range read and by order.
   - d01/d02: law C's copy exists or not.
   - e09/e14 varied two lines; replaced by e09/P1.
8. **Switch-off identity.**
   - 77 cells × 2 modes: the implementer's 38, the master's 4, my 35.
   - `R11U714_OFF=1`: base bytes on all 154. All six switches set: base bytes
     on all 154. `R11V714_OFF=1`: the implementer's bytes on all 154.
   - Exit 0 for both binaries everywhere. No `error` in our logs; no `SNT:` or
     `ERR:` in Surelog's.
   - Each switch alone moves only its law's cells:
     - CASEBELAB: 7, all in the e view.
     - RELAY: 6 (R1, R3 and v11, both views).
     - LASTOWNER: 28.
   - Suite rows whose sources have a parameter defaulted to a function call:
     11 Surelog rows plus 5 uhdm2rtlil rows (3 slang rejects), 26 row
     databases.
     - All-off gives the base bytes on all 26. Only SPFBFC moves (both modes).
     - The larger designs with such a default (Ariane2024, AzadiRTL, two
       Earlgrey, IncompTitan, the `*_equiv` uhdm2rtlil rows) are left to the
       gate and the content scan.
   - sv-tests has no such source.
9. **Gate and scan:** below.

## Unvaried axes of the verifier grid (and the cell that flips each)

- The deciding parameter's name: N1 (`Kfg` in the child).
- Parameter against localparam: L1/L2, L3/L4.
- Plain against generate-if and generate-for: G1-G4, X1, X7-X10.
- Declaration order of the definitions: O1 against O3.
- Depth: D1/D2.
- A relay against a plain child: R1-R4.
- Instance count: X2, X3, X6.
- An override with a second call: X4, X5, k03.
- The builder body: H1-H4.
- Not varied: two different builder functions over the same caller parameter
  (the deciding key is the caller parameter and member, not the function); an
  instance array; a relay through a non-bare expression (`.Cfg(f(Cfg))`).

## Cells (both modes, verified against pristine)

The order-free distance is the multiset of dump lines; base / implementer /
verified:

| cell | d | e |
|---|---|---|
| k01 | 1226 / 1217 / 1209 | 1226 / 1217 / 1209 |
| k02 | 184 / 167 / 167 | 212 / 195 / 195 |
| k03 | 791 / 718 / 718 | 586 / 541 / 541 |
| k04 | 439 / 430 / 422 | 439 / 430 / 422 |

The object lists (lcobjects) give idnew 0 on every cell except g2/X5 in the
default view, which has one key: `ref_typespec ^constant`, golden 8, base 9,
verified 10. By parent chain, the added reference is under a typed leftover
copy 19:23. Golden has 6 of those, the base 4, verified 5. The base's surplus
references are under two unlocated constants and 29:36, which golden lacks.

Residues (tools/probe/v11u714repro/cases):
- R1, k01: relay.
- X1-X5, X7, X9, X10: instance counts.
- H1-H3: CMP_FAIL with other causes.
- G2: generate-if not taken; CMP_FAIL in base.
- K: the master's cells.

## Gate

Prediction, written before the run:
- probe: conversions r11u109repro/grid/f1 b01-b04 and
  r11u151struct/cases/D/e07_mod_qual_opmember (5); only-fresh = the
  implementer's 12 and my 16 cases; regressions 0.
- surelog: StructParamFuncBodyFieldCompare default and testflags (2).
- uhdm2rtlil: none.
- svtests: none.

Gate on the verified binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`): exit 0.
- probe: `regressions=0 conversions=5 changes=0 only-fresh=28`. The
  conversions are r11u109repro/grid/f1 b01-b04 and
  r11u151struct/cases/D/e07_mod_qual_opmember. The 28 fresh cases
  (implementer 12, verifier 16) are all EQUAL.
- surelog: `regressions=0 conversions=2`: StructParamFuncBodyFieldCompare,
  default and testflags.
- uhdm2rtlil: `regressions=0 conversions=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

The movers are exactly the ones predicted.

Content scan against control/8c2768d60. The script exited 1, its normal
value when content moved; its log reports "content moved: 191".
- 53950 rows STRICT_EQUAL.
- 28 ONLY_SWEEP: the new cases.
- 2 RAW_STRICT_EQUAL: the equal probe row r11u123canon t07, and sv-tests
  tnoc.
- 7 STRICT_NOTEQUAL: exactly the seven gate conversions (5 probe, SPFBFC in
  both modes).
- 156 NOT_EQUAL, all sv-tests rows that take the bundled UVM from this
  worktree's path (every one's command line names it). A spread sample of 12
  (testbenches, chapter-16, chapter-18, generated uvm_classes,
  uvm-examples): the pristine binary on the row's own slang line in this
  worktree gives STRICT_EQUAL (`--canon-fullname 2`) to the gate's database
  on all 12.

No Surelog or uhdm2rtlil row other than SPFBFC moved, so no uhdm2rtlil
database moved, and no open row's content moved.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 711, 713 and 712
(the state header merged with both sides kept), built in the main
tree. Four held-out cells written before verification
(`landing/<cell>/dut.sv`) and the eight cases of the four B pairs,
both modes, the base being the head's binary: every run exits 0,
no slang error, no Surelog error, no new object key and no reached
key above golden's and the base's count in any cell.

| cell | default: order-free distance, base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| k01 two instances, a relay to a child | 1226 to 1209 (209 to 206; 19 to 18) | 1226 to 1209 (209 to 206; 19 to 18) |
| k02 two bailing members, the range on another member | 184 to 167 (36 to 33; 10 to 9) | 212 to 195 (40 to 37; 10 to 9) |
| k03 an override by a second builder call | 791 to 718 (133 to 126; 38 to 37) | 586 to 541 (96 to 91; 42 to 39) |
| k04 a localparam, two parameters, an interface | 439 to 422 (81 to 78; 14 to 13) | 439 to 422 (81 to 78; 14 to 13) |

The unparented clone of the wrong module's range that the
implementer's binary wrote in k01, k03 and k04 is gone. One key
reads below the base in k03 (default) and in the first case of
§ funcCfgPatAnyBody714's pair: `ref_typespec` under an operation,
golden 20, base 19, landing 17 (pair case: 12, 11, 10; elaborated
8, 7, 6). They are the pattern operation's references the law
makes bare: golden writes them without a parent, so the base's
were not golden's objects at that place (item 2 above); golden's
objects missing fall in each of these cells.

The B pairs read as the clause table says: the first case of each
pair converts in default mode (STRICT_NOTEQUAL fullname to
STRICT_EQUAL), the second keeps the base's bytes; in the
elaborated view § leftoverRefBareOnBail714 and
§ leftoverLastOwnerDef714v convert their first cases, and the
other two laws' cases stay STRICT_NOTEQUAL at a difference the
base has too (`actual`; § caseBReadSharesLeftover714 abstains
there by § caseBLeftElabAbstain714v).

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: Surelog StructParamFuncBodyFieldCompare converts
(default and testflags); five open probe cases convert (the four
`f1` cells b01 to b04 of pass 109, the reason of pass 195's gate,
and e07 of pass 151's struct grid); 28 new probe cases, all EQUAL;
uhdm2rtlil, the downstream stage and sv-tests: no mover. Content
scan against the sweep of the previous head: those seven databases
and the new cases, nothing else.
