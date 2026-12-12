# Pass 684, verifier (v11u684repro)

Base 54e847917, the implementer's patch applied (its binary's md5 matched
the frozen copy). Direction everywhere: LHS / golden = Surelog v1.96; RHS =
ours. Cells run with the campaign's cell runner in both modes (default and
`-elabuhdm` / `--elabuhdm`); objects judged by key (kind, name, line, parent
kind), and by object identity with the readers under `tool/` (`refs`: every
ref_typespec with its parent chain and the bound actual; `ops`: an
operation's operands with their parent and reference; `cons`: every
constant with value, size, parent chain and reference; `connew.sh`: the
constants the patched database holds more often than golden and the base
both). Build them against the pinned UHDM like any UHDM reader.

## Verdict per law

| Law | Verdict |
|---|---|
| § pkgPatMemberParamClone684 | ACCEPT-WITH-FIX (§ pkgPatCloneRhsNoTs684v) |
| § pkgPatFlatMemberParamTs684 | ACCEPT-WITH-FIX (§ genCtlMemberNameless684v) |
| § impCopyMemberParamClone684 | ACCEPT |
| § impCopyDefaultValueParent684 | ACCEPT |
| § bitRangeOvPatParamMember684 | ACCEPT |

Pass verdict: ACCEPT-WITH-FIX. No law rejected; reordered_pattern_param_override
still reads STRICT_EQUAL in both modes on the verified binary.

## What broke and the fixes

1. **The name golden does not write** (master's item 1;
   StructPatternCompare, struct_param_compare_genif, i01, m05).
   The rule, found by object identity (grid `cases/N`, 24 cells, both
   modes): where the instance's module reads the member as
   `<param>.<member>` (simple name) and that read is the DIRECT operand
   (parentheses stripped) of a BINARY operator in a generate control
   expression (an if-generate condition, a case-generate condition, a
   loop-generate init, stop or step), golden's member constant in that
   instance's op75 IS the condition operation's operand: it is parented at
   the condition's operation, which has no parent, so the reference's full
   name UHDM computes from the parent chain reads empty. Everywhere else
   (a bare, unary, ternary or selected read; a bare loop init; a bare case
   condition; `p::R.sel`; a continuous assignment; a read in a child module
   only) the reference is named by the instance, as the law writes it.
   The same holds for the WHOLE parameter read as the direct operand of a
   binary operator in a generate control expression when that generate
   construct stands inside a generate block (grid `cases/Q`: q01 q04 q05 q07
   nameless; at the module's top level n15 q02 q03 q06 and an `else if` of a
   top-level chain q08 named): golden's whole op75 of that instance is the
   condition's operand, every member reference nameless.
   struct_param_compare_genif is this form (`CurAddr == IsolatedPageSel`
   inside a generate-for); StructPatternCompare likewise.
   We keep the member in the op75 under the instance, so the name cannot be
   golden's there (it is computed, not stored). Fix: **§ genCtlMemberNameless684v**
   (`R11V684_GENCTLNAMELESS_OFF`, src/ParamEmit.cpp): the law abstains on
   that member, or on every member for a whole read (no reference, the
   base's bytes); a `default:` setter abstains when any field is so read.
   Both open rows now keep the base's bytes in both modes (byte-identical
   databases, base against verified). The cells read CMP_FAIL on the base
   and on the verified binary (the reference golden holds is missing on
   both); no field golden does not write.
2. **pkgPatMemberParamClone684 copies our own Rhs** (master's item 4; m02
   `parameter signed [3:0] SG = -4'sd2`): our elaborated Rhs is INT:-2
   size 64 with no typespec reference (golden: size 4 with int_typespec),
   and the copy wrote size 64 at the member where golden and the base write
   4. Fix: **§ pkgPatCloneRhsNoTs684v** (`R11V684_CLONENOTS_OFF`,
   src/ExprEmit.cpp): no copy when our Rhs has no typespec reference
   (golden's always has one); w01 against w02. Residue w03 (`parameter
   [3:0] SG = 4'd2`): our elaborated Rhs is INT:2, golden DEC:2; the copy
   repeats INT:2 where the base wrote BIN:0010 (neither golden's): the
   Rhs's encoding is another law's debt.

## The master's items

- **Item 2, the removed mint** (`range 0:0 ^int_typespec`). By identity
  (p02, VB x08, x33, p08): golden's member reference binds a LOCATED
  int_typespec (the parameter's line) that is a CLONE parented at the
  member's own ref_typespec, with its own unlocated range; the parameter's
  own int_typespec is a second object. The base's mint was an UNLOCATED
  int_typespec with no parent (key `int_typespec '' 0:0 ^-`), no object of
  golden's; only its range child matched golden's clone's range by key.
  The patched binds the parameter's own located int_typespec (the strict
  comparator reads the bound object's fields equal). Per cell the patched
  loses 3 non-golden keys (the mint, its two bound constants) and one
  by-key coincidence (`range 0:0 ^int_typespec`): go 7 -> 8 on p02, p08,
  p11, VB x08 x15 x24 x25 x28 x29 x40, 14 -> 16 on x33. Golden's clones
  under member references (17 on p13 against our 14, 2 on p01/p10/p12
  against our 0) are the debt of a typespec-clone rule no law writes yet,
  not of this law. The mint stays removed.
- **Item 3, `constant 5:39 ^operation` 8/6/9 in m03.** Per instance the
  nine are: u1, u2, u3, u4, u5, u7, u7.l, the package's flat op75 (all eight
  golden's, one each), and the deflt DEFINITION listing (module_inst
  20:1), which golden keeps as a tagged_pattern tree (`^tagged_pattern`,
  work@deflt reference) and ours flattens: the base's own debt, present on
  the base. No form copies twice. u3 (untyped formal) keeps the base's
  red81 reference (`p`, unlocated mint) where golden names it `work@dut.u3`
  and binds the located int_typespec: a gap, as on the base. u7 / u7.l: no
  parentless ref_obj (0 in golden, base, patched), the inner constant is
  golden's.
- **Item 4, member forms** (m01, m02, m04): `connew.sh` per constant
  (value, size, parent chain, reference name and actual): m01 0, m04 0
  beyond the base's flattened definition listing, m02 0 after fix 2. A
  member through another package (wildcard import inside the package,
  qualified name, named import into a third package) abstains (same
  package = the parameter's syntax inside the pattern's package).
- **Item 5, the target's 55 keys** (both modes): 18 of ours beyond golden
  (17 the base's, one key `ref_typespec ^operation` counted above golden:
  the base's surplus reference on work@dut's own op75 plus golden's
  reference on the override `u`, which the pass now writes), 37 of golden's
  ours lacks (base 127): typespec clones under references (int_typespec,
  struct_typespec, string_typespec) with their ranges and constants, and
  one parameter; all reached in golden (golden holds no unreached object).
- **Item 6, the VB conversions**: x01, x08, x11, x15, x24, x25, x28, x29,
  x33, x40 read STRICT_EQUAL in both modes; by identity the same as item 2.
- **Item 7**: I grid run; i04, i05 read STRICT_EQUAL in both modes and
  moved to tests/probe/r11u684repro/cases/I; i01 now reads CMP_FAIL (the
  law abstains there, the base's bytes at the member).

## Object check (all cells: P, O, I, N, Q, W, the master's m01..m05, VB)

No cell with `go_n > go_p` except the item-2 cells; no `oo_n > oo_p`; no
new unreached object. `idnew` keys: m03 (item 3), o03/o04/o10 (the base's
surplus reference on an operation), i06/n15 (the base's reference on the
generate condition's folded constant), q02/q03/q04/q06/q08 (golden's
references on the package and definition copies, which the pass writes,
beside the base's reference on the folded generate condition), w02 (the
base's flattened definition listing): each the base's object plus golden's.

## Switch-off identity

95 cells x 2 modes on the verified binary: `R11U684_OFF=1` equals the
pristine binary byte for byte, every switch of the pass set together
(the five `R11U684_*_OFF` and the two `R11V684_*_OFF`) equals the
pristine binary, and `R11V684_OFF=1` equals the implementer's binary: 190
cell-modes, 0 differences in each of the three checks.

## Prediction of the gate's movers (written before the gate)

- probe: conversions v11u568repro VB x01 x08 x11 x15 x24 x25 x28 x29 x33
  x40; fresh: the implementer's P/O cases, I i04 i05, my N cases.
- uhdm2rtlil: reordered_pattern_param_override (both modes).
- surelog: none. svtests: none.
- Content moved in open rows: struct_array_param_pattern;
  StructPatternCompare and struct_param_compare_genif should keep the
  base's bytes at the member (the abstention).

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests)

The sv-tests stage of the first run died of a full disk (the machine's,
not the pass's); it was run again alone on the same frozen binary.

- probe: `regressions=0 conversions=10 changes=0 only-fresh=39`:
  CONVERSION v11u568repro VB x01 x08 x11 x15 x24 x25 x28 x29 x33 x40
  (STRICT_NOTEQUAL file -> EQUAL), as predicted.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`:
  reordered_pattern_param_override default and testflags, as predicted.
- svtests: `regressions=0 conversions=0 changes=0`.

## Content scan (against the control sweep of 54e847917)

254 pairs with moved content: 39 ONLY_SWEEP (the new probe cases), the 10
VB conversions, reordered_pattern_param_override (2), and:

| Row | Reading |
|---|---|
| struct_array_param_pattern (both modes) | toward golden by objects: ours beyond golden 237 -> 233, golden's missing 591 -> 587, no key above golden and the base |
| 19 uhdm2rtlil rows x 2 modes (ibex, prim_lfsr_perm), SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave (col), 156 sv-tests rows | checkout path: the pristine binary rerun in this worktree reads STRICT_EQUAL (`--canon-fullname 2`) against the gate's database on all 45 suite rows and a 16-row spread sample of the sv-tests rows (61 of 61) |

StructPatternCompare and struct_param_compare_genif are not listed: their
databases keep the base's content (byte-identical, base against
verified, both modes). uhdm2rtlil rows whose bytes moved while their
verdict stayed not equal: struct_array_param_pattern (both modes).

## Landing check (master, land-change 1a)

The verified patch on the head after pass 683 with pass 682's
verified patch under it, landing binary against the binary of
pass 682: 5 held-out cells (`landing/`) and the first pair of every
clause table, 19 cells, both modes. Every run exits 0. In each mode
7 convert to STRICT_EQUAL, 3 stay equal, one moves from not equal
by uhdm-cmp to strict-only and 8 stay open; no cell reads further
from golden than the base. No cell holds fewer of golden's objects
than the base (over all cells golden's objects missing 2586 to
2303; `landing/m03`, the override forms and chains, 195 to 128;
`landing/m01` 341 to 329), none a new object without a parent that
golden does not have; reached objects beyond golden over all cells
751 to 557.

Two cells hold a key above golden's and the base's count, named:
- `landing/m03`: `constant 5:39 ^operation`, golden 8, base 6,
  ours 9 ("The master's items", 3: the ninth is in the definition
  listing of the module that takes the default, where golden keeps
  the tagged tree and the base already wrote a flat operation; the
  law adds golden's copies beside it). The same cell reads
  `range 0:0 ^int_typespec` golden 18, base 10, ours 5: the
  unlocated int_typespec the base minted, which the pass no longer
  writes and which was no object of golden's (item 2: golden's are
  located copies under the member references; the base's range
  matched one of them by key only).
- the first cell of § pkgPatCloneRhsNoTs684v's pair:
  `ref_typespec 0:0 ^constant`, golden 7, base 6, ours 8. The two
  references the law writes are golden's (the member constant
  `-2` of size 4 under the operation, golden 1, base 0, ours 1;
  under the tagged_pattern, golden 2, base 1, ours 2); the eighth
  is the reference of a constant of size 64 the base writes at
  that member and golden does not have (golden 0, base 1, ours 1).

### The landing gate

Full gate on the landing binary of passes 682 and 684 together (one
gate, one commit per pass), exit 0, regressions=0 on all five
stages. Of this pass: uhdm2rtlil 2 conversions
(reordered_pattern_param_override in both modes); downstream the
same test from EQUIVALENT to IDENTICAL; Surelog and sv-tests: no
row changed. Probe: 39 new cases, all equal; 10 older cases convert
(v11u568repro VB x01, x08, x11, x15, x24, x25, x28, x29, x33, x40).
Content scan against the control sweep: beside the converted rows
one open row moved, struct_array_param_pattern, in both modes,
nearer: 828 to 820 keys (objects beyond golden 237 to 233,
golden's missing 591 to 587).
