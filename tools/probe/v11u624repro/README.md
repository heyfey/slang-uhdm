# Pass 624, verifier (v11u624repro): ACCEPT-WITH-FIX

The verifier of r11u624repro. The implementer's patch was written on base
07cdd0197. It was applied with `git apply -3` to 794be696d (passes 621, 623,
620, 622, 626 and 627 landed in between) and verified there. Direction in
every diff: LHS / `-` / golden = Surelog; RHS / `+` = ours. Cells are run with
the campaign's cell runner in both modes (default, and `-elabuhdm` /
`--elabuhdm`). Every moved cell is read with the all-objects check
(`tools/probe/v11u608repro/bin/idnew.py`) and per object key, golden against
the pristine binary against the patched one.

## Verdict per law

| law | verdict | what changed |
|---|---|---|
| § genScopeConstReadInPlaceTs624 | ACCEPT | none |
| § ifaceBoundLeafTs624 | ACCEPT | none |
| § defaultParamPatternClone624 | ACCEPT-WITH-FIX | six fixes: § defaultSiteOwnInstance624v, § defaultFlattenLiteralNarrow624v, § defaultFlattenEraseConstTs624v; after the landing check (section 7) § defaultFlattenDigitValue624v, § defaultFlattenPackedOnly624v, § defaultFlattenEraseOpParented624v |
| § localEnumMemberClone624 | ACCEPT | clause table restated: a minimal pair, abstentions named |
| § pkgMemberSelReadOperandTs624 | ACCEPT-WITH-FIX | § pkgMemberSelFoldedRangeOnly624v (the genloop row goes back to the base's bytes); after the landing check (section 7) § pkgMemberSelUnqualified624v |

## 1. Reproduction on 794be696d

- Merge: `src/law/LawState.h` read by eye. The pass-624 section stands
  after pass 622's, holds one struct and two accessors, and duplicates
  nothing. The rebuilt binary has the md5 of the frozen rebased binary.
- uhdm2rtlil, both modes: array2d_enum_struct_row_default,
  array_default_struct_enum_member and array_elem_field_write_whole_default
  convert (6 rows). genloop_inst_no_override_pkg_param_child went
  CMP_NOTEQUAL -> STRICT_NOTEQUAL type on the rebased binary, as the
  implementer claimed. The pristine binary moves none of them.
- The implementer's 122 cells (`tests/probe/r11u624repro`,
  `tools/probe/r11u624repro`), both modes: every case under tests/probe
  reads STRICT_EQUAL and idnew prints nothing. The verified binary gives the
  same verdicts on all 122.
- Switch-off identity, over 470 cell-modes (the implementer's cells and this
  verifier's grids): `R11U624_OFF=1` writes the pristine binary's bytes on
  all 470, and so do the five R11U624 switches together. `R11V624_OFF=1`
  writes the rebased (unfixed) binary's bytes on all 470, including its
  segfault on E e03 and e12.
- No leftover of the withdrawn GenForStructParamBound attempt: the patch
  reads exactly the five R11U624 switches, and no name of that attempt
  stands in the source.
- The open probe cases of census 626 (786 cells, default mode, golden from
  that census). 31 convert: the implementer's 30 plus
  r11u121repro grid/s/s08_imp_ps. r11u250repro T t01_tern_pick and decode
  B b01_tern_member_fold move toward golden (refs on constants 0 -> 2 of
  golden's 12). r11v69repro grid/w3_widthcross adds one `work@dut` ref
  where golden has it (named refs 4 = golden's 4; the per-key surplus 13
  against 11 is the base's shared operands). None moves away.

## 2. Breaks found and fixed (all switched, `fixOn(624, ...)`)

| cell | what broke | fix |
|---|---|---|
| E e03_signed_pos (signed member `s: 4'sd2`), both modes | segfault in a later drain (refFullNameThroughNamedExpr175): the flatten `Erase`d the tagged operand's constant but not its own ref_typespec (a signed literal carries one), and the drain read the freed parent | § defaultFlattenEraseConstTs624v (R11V624_DPERASE_OFF): erase the constant's ref_typespec, and its actual when the ref parents it. e03 and e12 now read STRICT_EQUAL |
| D d27_two_tops | the tagged-pattern listener of the first top reached the second top's process: top2's `'{default: PD}` got top's value and top2's definition stayed tagged (golden 3 / 3 pattern operations per top, ours 4 / 2) | § defaultSiteOwnInstance624v (R11V624_DPSITEOWN_OFF): take a site only when its nearest module_inst is the top or its definition. d27 and e09 read STRICT_EQUAL |
| D d20 (80-bit member), E e064/e10 (65-bit member) | golden keeps the definition's tagged operands and clones THAT value at the site; ours flattened them (new constants and ref under the operation) | § defaultFlattenLiteralNarrow624v (R11V624_DPFLATGUARD_OFF): abstain when an instance operand is wider than 64 bits. e063 (64-bit member) still converts, as does e11 (64-bit member written 65'd5). The property is the member's width, not the literal's and not the struct's (e13: 70 bits in all, flattens) |
| D d21, E e04, e06 (`-4'sd2`, `-2'd1`) | golden keeps the tags for a unary minus; ours flattened | same law: abstain when a key's value is not a constant |
| D d25 (`K + 1`), E e05 (`K`), e08 (`2'd1 + 2'd0`) | golden flattens but keeps the expression as written (the `K + 1` operation sized 2; K's constant at K's declaration, 3:30). Ours wrote the instance's constants (2 constants at 4:28 more than golden) | same law: abstain unless the value is a literal written at the key (constant at the tagged pattern's own position). Residues e05, e08, d25 |
| K k20_xpkg_top, k21_xpkg_genfor (member range `[N-1:0]`, N a localparam set from another package), uhdm2rtlil genloop_inst_no_override_pkg_param_child | § pkgMemberSelReadOperandTs624 binds the declared member typespec, whose range ours still holds as an operation. Golden binds a copy with the folded range (`INT:3`), a copy ours does not write (golden 12 `dump_t` copies, ours 8). Results: STRICT_NOTEQUAL type, and in -elabuhdm mode an unparented constant (22:15 on genloop, 7:34 on k20) that neither golden nor the base has | § pkgMemberSelFoldedRangeOnly624v (R11V624_PKGSELRANGE_OFF): abstain when the member typespec (or its element typespec) holds a range bound that is not a constant. k20, k21 and genloop return to the base's bytes; k02 (`[N-1:0]` with a local N) still converts |

Consequence: genloop_inst_no_override_pkg_param_child is no longer a mover
of the pass (it stays CMP_NOTEQUAL, the base's bytes). The implementer's
CHANGE line for it is withdrawn, because the law bound another copy than
golden's there and left an unreached object in elab mode.

## 3. Held-out grids (tools/probe/v11u624repro/cases, tests/probe/v11u624repro/cases)

Written before reading the implementer's cases (pairs were added later). The
verdicts below are on the verified binary, both modes.

| grid | law | cells | converted | equal before and after | unchanged open | moved toward | broke (fixed above) |
|---|---|---|---|---|---|---|---|
| L | localEnumMemberClone624 | 24 | 11 | 1 | 10 | l19 l21 (enum copies 1 -> 3 = golden), l23 (d-mode cmp-equal) | 0 |
| D | defaultParamPatternClone624 | 30 | 14 | 4 (d10 d11 d12 d30) | 11 | d04 (cmp-equal) | d20 d21 d25 d27 |
| E | defaultParam boundaries | 13 | 7 | 0 | 6 (abstentions) | | e03 crash, e05 |
| K | pkgMemberSelReadOperandTs624 | 21 | 10 | 1 (k22) | 6 | k05 k07 k13 k14 k17 | k20 k21 |
| I | ifaceBoundLeafTs624 | 15 | 8 | 0 | 5 | i05 i07 | 0 |
| G | genScopeConstReadInPlaceTs624 | 10 | 1 | 0 | 0 | 9 (refs toward golden) | 0 |

L l04 and K k11 are not legal for slang (an enum literal out of scope; a
stray `;`) and are not kept.

Axes varied. Where the construct stands: top, child once, child twice, an
override, an interface, a generate block, `$unit`, a package, a function
argument, a procedural block (always_comb, always_ff, initial, `if`), a
continuous assignment, a variable initializer, a net declaration. The form
of P's value: named, positional, `default:`, mixed, `'0`, unsized literals,
a signed literal, a negative literal, a parameter reference, a binary
operation, a member wider than 64 bits. The target: an unpacked array, a
packed array, a struct, an indexed key. The struct: one or two enum members
of one or two types, a nested struct, an unpacked struct, an alias chain,
two parameters of one type, a derived localparam. Names: no `a_t` / `A`;
every grid has its own names. What all cells still share: one source file,
`--nobuiltin`, no `timescale`, no class.

Per-key reading of the cells where idnew prints a line on the verified
binary. Each was read by identity:
- L l23_func_ret (a function argument of the struct type): enum copies g=2,
  p=1, n=3. The two the law adds carry golden's base refs
  (`work@top.s_t.m.e_t`, `work@top.P.s_t.m.e_t`). The surplus is the base's
  own top-instance enum (base ref `work@top.e_t`), which the pristine binary
  already writes. The cell goes CMP_FAIL -> cmp-equal in default mode.
- I i05_override, i07_two_inst: refs on constants g=1, p=1, n=2. The law's
  ref is golden's (refs named `work@top.f.slots`: g=3, n=3; i07: 6 and 6).
  The surplus is the base's ref on the struct-valued constant (`work@top.f`,
  `UINT:81`).
- G g10_param_mix: g=3, p=3, n=4. The law adds golden's ref on the instance
  operand (2:44, `work@top.u`). The surplus is the base's ref on the right
  side's constant (4:26), which golden lacks.

The open row array_var_elem_copy_field_write (uhdm2rtlil), both modes,
every key that moves: enum_typespec under a ref 0 -> 1 (golden 5),
enum_const 1 -> 2 (golden 6 each), with their ranges and constants. Every
key moves toward golden and none away. Golden has 6 struct copies, ours 2;
the law gives the one parameter copy its enum, as golden does. The missing
struct copies are another cause.

## 4. Clause table

The implementer's table with these verdicts applied is
`tools/probe/r11u624repro/CLAUSES`; this verifier's laws are in
`tools/probe/v11u624repro/CLAUSES`. Changes:
- localEnumMemberClone624: the implementer's pairs a22/a25 (two lines
  apart) and a18/a24 (golden does the same on both sides) were replaced.
  The boundary is l01_base / l25_var_twin (`localparam s_t P` against
  `s_t P`: golden 3 enum copies against 1). Abstentions where golden does
  the same and the law does not: a `$unit` enum (l03, l15), a generate
  block's typedef (l14), a typedef of the typedef (l17), an unpacked
  struct (l20), and (with struct copies of their own missing) a nested
  struct (l07) and an unpacked array parameter (l24). Coverage: golden
  writes enum copies beyond the base's in 22 legal L cells; the law
  reproduces golden's count in 15 (l01 l05 l06 l08 l09 l10 l11 l12 l13 l16
  l18 l19 l21 l22, and l23 plus the base's surplus). It misses the 7 above.
- pkgMemberSelReadOperandTs624: b12/b14 (three tokens apart) was replaced by
  k03_int_plus / k22_signal_twin (`+ 1` against `+ s`). The abstention
  k20/k21 was added.
- defaultParamPatternClone624: d13_child_once was added to the child
  abstention. The implementer's lines a19/a21 and a10/a13 are kept, but
  they are output descriptions, not boundaries (golden does the same on
  both sides).

## 5. Predicted movers (written before the gate)

- probe: conversions = the 31 cases of section 1 (the implementer's 30, the
  r11u177verify S s05 case it also listed, and r11u121repro s08_imp_ps
  where the census reached it) and nothing else. Change r11v69repro
  grid/w3_widthcross NOT_EQUAL -> STRICT_NOTEQUAL type. only-fresh = 65 + 57
  (the implementer's and this verifier's cases), all EQUAL. No regression.
- surelog: none.
- uhdm2rtlil: 6 conversions (the three array tests, both modes); no
  change (genloop stays the base's).
- svtests: none.

## 6. Gate and content scan

Gate on the frozen verified binary (`tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"`), exit 0:

    probe:      regressions=0 conversions=31 changes=1 only-fresh=122 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Every mover is one section 5 predicted: the 31 probe conversions of section
1, the change r11v69repro grid/w3_widthcross NOT_EQUAL -> STRICT_NOTEQUAL
type, the 122 new cases EQUAL, and the three array tests in both modes. The
downstream stage was not run (it runs at landing).

Content scan against the control sweep of 794be696d: 365 pairs differ in
content, 122 of them ONLY_SWEEP (the new cases).
- probe (35): the 32 gate movers; r11u250repro T t01_tern_pick and decode
  B b01_tern_member_fold, which move toward golden (section 1); r11u123canon
  arms/t07_nested_struct_dag16 (RAW_STRICT_EQUAL), where the patched and
  pristine binaries write the same bytes (control noise).
- uhdm2rtlil (44): the 6 conversions; array_var_elem_copy_field_write d/t,
  which moves toward golden on every key (section 3; the one uhdm2rtlil row
  whose bytes moved while its verdict stayed not equal); the ibex_* and
  prim_lfsr_perm rows d/t (36). Each of the 36 was rerun with the pristine
  binary on its own command line in this worktree and reads STRICT_EQUAL
  (`--canon-fullname 2`) against the gate's database: the checkout path, not
  the pass.
- surelog (11): ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, Tnoc,
  both modes. The pristine rerun is STRICT_EQUAL on all of them (Tnoc by
  the raw walk, 3.2 M objects).
- svtests (157): the pristine rerun is STRICT_EQUAL on all 157 (tnoc by the
  raw walk).

No open row is moved away from golden.

## 7. Landing check 1: the form of the read and the digits of a key

The master's landing check found two held-out cells further from golden than
the base on the first verified binary: a package-qualified read
(`assign q = kfg::DF.cnt + 1;`, typed by § pkgMemberSelReadOperandTs624
where golden leaves the operand bare) and a key literal with a leading x
(`'{u: 2'bx1, v: 2'bz0}`, flattened by § defaultParamPatternClone624 where
golden keeps the tags). Two grids answer them, QA (the form of the read)
and QB (the digits and form of a key's literal). Equal cells are under
tests/probe/v11u624repro/cases/{QA,QB}, residues under
tools/probe/v11u624repro/cases/{QA,QB}.

### QA: the form of the read (golden's rule: only an unqualified read types the operand)

| cell | read | golden | fixed binary, both modes |
|---|---|---|---|
| a01 | `kfg::DF.cnt + 1`, wildcard import | bare | STRICT_EQUAL (base bytes) |
| a02 | `DF.cnt + 1`, wildcard import | typed | STRICT_EQUAL (converts) |
| a03 | `kfg::DF.cnt + 1`, no import | bare | STRICT_EQUAL (base bytes) |
| a04 | `kfg::DF.cnt + 1`, `import kfg::DF;` | bare | STRICT_EQUAL (base bytes) |
| a05 | `DF.cnt + 1`, `import kfg::DF;` | typed | STRICT_EQUAL (converts) |
| a06 | `kfg::DF.cnt + DF.cnt` | typed | STRICT_EQUAL (converts) |
| a07 | `1 + kfg::DF.cnt` | bare | STRICT_EQUAL (base bytes) |
| a08 | `kfg::DF.lo[2:0]` | bare; golden folds the read to a separate typed constant | base bytes (residue) |
| a09 | `DF.lo[2:0]` | typed | STRICT_EQUAL (converts) |
| a10 | `DF.lo[2:0] ^ kfg::DF.hi[2:0]` | lo typed, hi bare | lo typed, hi bare (residue: the base's own other divergences) |
| a11 | `kfg::DF.lo[2:0]`, no import | bare | base bytes (residue) |
| a12 | `DF.cnt + kfg::DF.cnt` | typed | STRICT_EQUAL (converts) |
| a13 | `kfg::DF.cnt`, no import | bare | STRICT_EQUAL (base bytes) |

Fix: § pkgMemberSelUnqualified624v (R11V624_PKGSELQUAL_OFF). A member read
whose written base carries `::` is not recorded; the other reads of the
same right side still count. The check reads the source text of the base's
range, because the syntax of `kfg::DF.lo[2:0]` does not reach the
`ScopedName` from the member access (a first attempt by syntax missed a08
and a10). a10, elab mode: idnew prints `NEW 1 ref_typespec ^constant`
because two different objects share the key. The added object is golden's
(the import copy's `lo` constant, `work@top`); the other one is the base's
own extra ref under the PACKAGE's `hi` constant (`kfg`), which golden lacks
and the base already writes. The p -> n diff is exactly golden's object.

### QB: the digits and form of a key's literal (golden's rule: the literal reads as a number from its first digit)

The golden tagged-pattern counts come from a Surelog-only probe over 40
literals (members `logic [w-1:0]`). Golden keeps the tags (at the
definition, and clones them at the sites) when a key's SIZED based literal
LEADS with x, z or ?, in any case and any radix: `2'bx1` `2'bxx` `2'bz1`
`2'bX1` `2'bZ1` `4'bx001` `4'hx` `4'hX` `8'hx0` `8'hz5` `8'ox7` `2'dx` `2'dz`
`4'd?` `4'b?1` `4'sbx001` `4'shx`. It flattens when the x is not the first
digit: `2'b1x` `2'b0x` `2'b1z` `4'b10x1` `4'b1x00` `4'b0x01` `4'b00x1`
`4'b000x` `4'b100x` `4'b1xx0` `8'h0x` `8'o7x` `4'b0_x01`. Unsized fills
`'x` `'z` `'1` `'0` flatten (golden writes the instance's `UINT:0`, `UINT:15`).
A real keeps the tags (`1.0` in a packed member, b29). A string in a packed
member flattens (b30). A time literal flattens (b28).

| cell | key | golden | fixed binary |
|---|---|---|---|
| b01, b15, b31 | `2'b01` logic, the same in a `bit` member, `5` | flat | STRICT_EQUAL |
| b02 b03 b04 b05 b10 b11 b12 b22 b23 b25 b26 b27 | leading x/z/? (one key or both; `bit` member; hex, dec, oct; upper case) | tags | base bytes (residue: golden clones the tags at the site, not written) |
| b14, b21, b24 | `4'b10x1`, `2'b1x`, `8'h0x` | flat | STRICT_EQUAL |
| b06, b07 | `'x`, `'z` | flat | toward golden on every key (residue: the instance's value) |
| b08, b09, b16 | `'1`, `'0`, `'1` in `bit` | flat | STRICT_EQUAL |
| b17, b18, b19, b20 | unpacked struct (real, string, realtime member, control) | real/string tags, time and control flat onto a fresh struct copy | base bytes (residue) |
| b28 | `1ns` in a packed member | flat | toward golden on every key (residue: decompile, struct copy) |
| b29 | `1.0` in a packed member | tags | base bytes (residue) |
| b30 | `"a"` in a packed member | flat | STRICT_EQUAL |

Fixes, each switched:
- § defaultFlattenDigitValue624v (R11V624_DPFLATDIGIT_OFF): abstain when a
  key's constant is a real, or a sized BIN/OCT/DEC/HEX constant whose value
  leads with `x X z Z ?`.
- § defaultFlattenPackedOnly624v (R11V624_DPPACKED_OFF): abstain on an
  unpacked struct. b20 (the b01 control, unpacked) showed it: golden
  flattens onto a fresh struct typespec copy, and the law bound one
  ref_typespec more than golden and the base (idnew NEW).
- § defaultFlattenEraseOpParented624v (R11V624_DPERASEOP_OFF): a time
  literal's constant is parented at the pattern's operation, not at its
  key. Erase it with its key, or it stays unreachable (b28: 4 constants
  3:28 with the switch off, 3 = golden with it on).

### Judgement

- All 47 cells of the landing check, both modes: o13 and m13 return to the
  base's bytes (o13 STRICT_EQUAL). The other 45 write the first verified
  binary's bytes.
- QA and QB, both modes: idnew silent except the a10 key collision above;
  per key no count above max(golden, base) otherwise.
- Byte identity with the first verified binary on every other cell: the
  implementer's 122 cells, this verifier's grids L D E K I G and the 47
  cells, 397 cells x 2 modes. The only cells that differ are o13 and m13.
  (Two grid cells, L l04 and K k11, are rejected by slang. They print DIFF
  only because they write no database.)
- Switch-off identity: the four new switches together write the first
  verified binary's bytes on the 43 QA/QB cells and the 47 cells. Each
  switch alone moves its own pair (a01, b03, b20, b28).
- The three target tests still convert in both modes (6 rows).

### Gate and content scan of the fixed binary

Gate on the frozen fixed binary (every stage but downstream). The first run
exited 1 on one thing only: `law index STALE`, because this README was
edited after the index was generated. The index was regenerated
(`law_index.py --check`: current) and the probe stage run again, exit 0.
The stage lines are the same in both runs:

    probe:      regressions=0 conversions=31 changes=1 only-fresh=142 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

The movers are the first verified binary's: the same 31 probe
conversions, the w3_widthcross change and the 6 array rows. only-fresh
went from 122 to 142, the 20 new QA/QB cases, all EQUAL. Every probe,
uhdm2rtlil and surelog database of this gate has the same bytes as that
stage's database in the first verified binary's gate.

Content scan against the control of 794be696d: 385 pairs moved. 142 are
ONLY_SWEEP (the new cases). The other 243 lines are identical to the first
scan's, line for line. Each non-mover was rerun with the pristine binary
on its own command line against this gate's database: 201 read
STRICT_EQUAL (`--canon-fullname 2`), and Tnoc d/t and sv-tests tnoc read
STRICT_EQUAL by the raw walk (`--no-canon`).

## Landing check (master, land-change 1a)

Two rounds. The first round (47 cells: the member's type and the
literal's form for the `'{default: P}` law, the enum's form for the
enum copy law, the operator and the form of the read for the package
member law, the bound's form for the interface law, the right side
for the generate law) found two cells further from golden than the
base and sent the patch back: o13_qualified (`kfg::DF.cnt + 1`:
STRICT_EQUAL before, CMP_FAIL after: a ref_typespec golden holds
only for the unqualified read) and m13_xz_literal (`u: 2'bx1`:
flattened operands where golden keeps the tagged patterns). Section
7 above is the verifier's second round on those two axes.

The second round, on the re-verified binary: the same 47 cells and
29 new ones (the read imported by name, in the module body, through
a local alias, as a bit-select, a system function's argument, a
ternary arm, a replication, beside a signal, three reads, from a
child instantiated twice; literal forms: an x digit that does not
lead, an upper-case base, a signed base, underscores, octal, a space
inside the literal, one key of two with a leading x, a `?` in the
middle; `initial`, `always_ff`, a continuous assignment; the enum
also typing a variable and a second parameter; the interface
instantiated twice; a generate-for). 76 cells under `landing/`,
both modes, read by verdict, by `idnew.py golden base patched` and
by the list of all objects:

- 55 cells convert to STRICT_EQUAL in both modes.
- 7 cells are STRICT_EQUAL before and after at the base's bytes
  (o13_qualified among them); 8 stay open at the base's bytes
  (m13_xz_literal, s06_one_bit_x, s09_one_key_x: a leading x digit;
  r10_qualified_no_import; p02, p03, p04, q03).
- 5 stay open and nearer golden (n04, o01, o07, o12, q02), and
  s12_cont_assign goes from not equal to structurally equal with one
  strict difference left (`type`: golden's top shares the
  definition's cont_assign object, the implementer's residue a04).
- No cell is right before and wrong after. In no cell does the count
  of objects golden lacks rise, with one exception read by hand:
  t01_enum_also_var (the member's enum also types a variable `k_e
  st;`): golden holds three enum_typespecs, the base one, the patched
  binary three (and nine enum_consts, as golden), but the two copies
  the law adds have no parent where golden's are parented by their
  ref_typespec. The cell reads STRICT_EQUAL; the parent link is the
  residue (the gate does not compare parents). In n01 and t02, where
  the declared enum is parented by the module, the copies carry
  golden's parent.

### The landing gate

Full gate on the landing binary (the re-verified tree on the head
after pass 630; the same bytes as the verifier's binary on the 76
landing cells in both modes): exit 0, `regressions=0` on all five
stages. Movers: CONVERSION array2d_enum_struct_row_default,
array_default_struct_enum_member, array_elem_field_write_whole_default,
default and testflags (uhdm2rtlil); 31 probe conversions; CHANGE
r11v69repro/grid/w3_widthcross NOT_EQUAL to STRICT_NOTEQUAL (type);
142 new probe cases, all EQUAL. Bytes against the control sweep of
the head: Surelog suite 0 of 1242; uhdm2rtlil 8 of 3132 (the three
tests and array_var_elem_copy_field_write, both modes); downstream 4
of 1570 (the same four tests), no downstream verdict moved.
array_var_elem_copy_field_write stays open and is nearer golden in
both modes (objects 501 to 510 against golden's 594 in default mode,
417 to 426 against 510 with the test's flags; no key beyond golden
and the control). Content scan over the four stages that keep
databases: those eight uhdm2rtlil rows, the 32 probe movers of the
gate, and two open probe cases (r11u250repro T/t01_tern_pick and
decode B/b01_tern_member_fold: two of golden's objects gained, none
beyond golden and the control); nothing else.
