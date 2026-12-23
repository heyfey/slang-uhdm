# Pass 690, verifier (v11u690repro)

Verifier of r11u690repro. Base c64dae2b7 (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4); the implementer's patch applied in place, no rebase.
Direction everywhere: LHS / `<` / golden = Surelog; RHS / `>` = ours.
Cells are read by object identity: keys (kind, name, line, parent kind) of
golden / base / patched, `go` = golden's keys the database lacks, `oo` =
ours beyond golden, `idnew` = keys above golden's and the base's count;
`od` = order-free distance (multiset of dump lines, ids normalised).

## Verdict per law

| Law | Verdict | What broke | Fix |
|---|---|---|---|
| § genLpCmpFoldBin690 | ACCEPT-WITH-FIX | the call arm wrote `1'b1` BIN size 1 where golden writes `INT:-1` (an `int` function into an `int`, `logic signed [3:0]` or `bit signed` parameter; a `logic signed` function) or the function's width (`logic [7:0]`: `8'b1`) | § genLpCmpFoldCallRetType690v |
| § defGenLpConstCall690 | ACCEPT-WITH-FIX | a call in a BRANCH of a conditional operator was moved to its callee name (`f(i)` 6:34-6:35, golden and base 6:34-6:38; `p::f(i)` 8:34-8:37, golden and base 8:34-8:35): further from golden than the base | § defGenLpConstCallTernary690v |
| § aliasCloneMemberTdClone690 | ACCEPT-WITH-FIX | (1) a member of a PACKAGE enum type whose package typespec a later use re-stamps: copy written at the declaration (2:3), golden's at 3:33; t02 and t03 read STRICT_EQUAL on the base and `line` after (two regressions), and Tnoc's one key away (`tnoc_pkg::tnoc_packet_type 174:3 ^ref_typespec`, golden 0); (2) the same for the owner's own typedef (t07, t08: copy at 2:3, golden at the re-stamped 3:33 / 4:33) | § aliasClonePkgMemberAbstain690v, § aliasCloneMemberFinalLoc690v |
| § ifacePortTdRenamedRangeRef690 | ACCEPT | nothing found (master's n05 converts to STRICT_EQUAL in both modes) | none |
| § ovGenLpCmpBinCopy690 | ACCEPT | nothing found: every instance's parameter constant it writes is golden's | none |

Both converted suite rows still convert on the verified binary, both modes:
InterfaceTypedefAlias (key distance 21 -> 12, STRICT_EQUAL 873 / 846
objects) and iface_actual_child_port_name_outer_genscope (38 -> 36,
STRICT_EQUAL 1047 / 957 objects).

## The verifier's fixes

- **§ genLpCmpFoldCallRetType690v** (`R11V690_CALLRETTYPE_OFF`,
  src/ModuleEmit.cpp, in the call arm): the call arm holds for a function
  whose return type is a `bit` type (any range, any signing) or an
  unsigned one-bit 4-state type (`logic`, `reg`, `logic [0:0]`); a
  predefined integer, a signed or a wider 4-state return type abstains.
  Grid (golden's value for `return a == 2`, i == 2):

  | function \ parameter | int | bit | int unsigned | byte | longint | integer | logic [3:0] | logic signed [3:0] | bit signed |
  |---|---|---|---|---|---|---|---|---|---|
  | bit | BIN (w01) | BIN (w08) | BIN (w05) | BIN (w06) | | BIN (w10) | BIN (w11) | BIN (w33) | BIN (w07) |
  | bit signed / bit signed [3:0] / bit [7:0] | BIN (w12, w25, w30) | BIN (w31) | | | | | | BIN (w34) | |
  | logic / reg / logic [0:0] | BIN (w26, w29, w28) | BIN (f03) | | | | | | BIN (w32) | |
  | logic signed | **INT:-1 32** (w27) | | | | | | | | |
  | logic [7:0] | **8'b1 size 8** (w21) | BIN (w22) | | | | | | | |
  | logic signed [7:0] | **INT:-1 32, 8'b0** (w17) | **INT:-1 1** (w23) | | | | | **INT:-1 4, 4'b0** (w20) | | |
  | int | **INT:-1 32** (w03) | BIN (w02) | BIN (w09) | BIN (w13) | BIN (w19) | | BIN (w24) | **INT:-1 4** (w15) | **INT:-1 1** (w18) |
  | byte / integer | BIN (w14) | | | | | BIN (w16) | | | |

  The implementer's binary wrote `1'b1` BIN size 1 in every bold cell.
  The fix keeps every BIN cell of the first three rows; the predefined
  integer rows abstain (BIN cells there are residues: w02 = f02, w09, w13,
  w14, w16, w19, w24).
- **§ defGenLpConstCallTernary690v** (`R11V690_DEFCALLTERNARY_OFF`,
  src/TypeEmit.cpp ternary emission, flag `defGenLpCall690v` in
  LawState.h set by § defGenLpConstCall690): in the definition listing,
  a conditional operator's branches are emitted without the callee-name
  span. Golden: `f(i) + 1` (d01) and `p::f(i) + 1` (d07) at the name, the
  condition `(f(i) > 1) ? 7 : 5` (d10) at the name; a branch `(i > 0) ?
  f(i) : 5` (d08) whole call, `p::f(i)` in a branch (d06) at the
  qualifier, `f(1)` in a branch nested in `+` (d12) whole call.
- **§ aliasClonePkgMemberAbstain690v** (`R11V690_ALIASPKGMEMBER_OFF`,
  src/TypeEmit.cpp helper and src/UhdmExporter.cpp sync587): the copy of a
  package-owned member type is given up at design end when the package
  typespec no longer reads the copy's (declaration) span; a package
  typespec nested deeper in the member type is not copied. Golden copies
  a re-stamped package enum at the stamped span: 3:33 in t02 (= the package
  object's final span) but 115:80 in Tnoc while the package object ends at
  223:62, so the span is not decoded.
- **§ aliasCloneMemberFinalLoc690v** (`R11V690_ALIASCLONELOC_OFF`,
  src/TypeEmit.cpp helper records, src/UhdmExporter.cpp sync587 reads):
  every other copy takes, at design end (after § modEnumTfArgCloneFollows299
  and every finish step), the span of the one typespec of its kind and
  name its owner lists (t07 interface 2:3 -> 3:33, t08 module 2:3 -> 4:33).

## The master's items (golden / base / implementer / verified)

1. **§ genLpCmpFoldBin690, n01.** go 211 base -> 213 implementer -> 213
   verified, both modes; od 1486 -> 1263 (default), 1601 -> 1366
   (elaborated). The two keys are a coincidence, not a boundary: golden's
   `constant 22:24 ^param_assign` is a leftover under `weaklyReferenced`
   (the bit_typespec 22:16 -> parameter H 22:20-22:21 -> param_assign ->
   constant **22:24-22:25** `1` BIN), which neither base nor patched writes;
   the base's key match was its own duplicated constant **22:24-22:30**
   UINT:1 parented at the reached param_assign. In the reached gen_scope
   `work@top.h` golden writes ONE constant `1'b1` BIN size 1 (22:24-22:30)
   shared by the param_assign and the cont_assign, typespec `bit` 22:16;
   the patched database writes exactly that (dump lines identical). On
   minimal cells: v01 (generate-if `K <= 2`), v04 (unreferenced) and v05
   (case-generate) read **STRICT_EQUAL** on the patched binary in both
   modes (base CMP_FAIL) with the same go 4 -> 6 coincidence; v02 (generate-
   for, no genvar) STRICT_EQUAL. The scope kind and the operand kind are
   not boundaries.
   n02 (go 42 -> 32, od 510 -> 280 / 520 -> 290): per parameter A0, A2,
   A3, A6, A7, A8, A9 fire and equal golden field by field (value string,
   size, const type); A1 (`if/else` returning `1'b1`/`1'b0`), A4 (a
   comparison and `1'b1`), A5 (`return f_ret(n)`) do not fire and golden
   writes BIN there (residues, base UINT stands). The untyped f04: golden
   writes `1'b0`/`1'b1` BIN size 1 on the parameter; ours UINT (abstention
   stands).
2. **§ ovGenLpCmpBinCopy690, n03** (go 52 -> 51, oo 58 -> 30 / 73 -> 45,
   od 737 -> 485 / 2970 -> 2720). Per instance, all three iterations,
   default mode: u0 (`.P(L)`), u1 (positional), u3 (`E = i == 1`), u6
   first level `Q`, b0 (`bus #(.LOCAL(L))`) equal golden (`1'b0`/`1'b1`
   BIN 1); u2 (`!L`) equal golden as on the base; the port view x0.b keeps
   UINT:1 in golden and ours. Residues (base form, golden BIN 1): u4 (`int`
   formal), u5 (`bit [3:0]` formal), u6.u (the second level).
3. **§ aliasCloneMemberTdClone690 / § ifacePortTdRenamedRangeRef690, n04**:
   go 163 -> 89 (168 -> 94 elaborated), the same as the implementer's
   binary after the fixes (the package member `pk::pe_t` is not re-stamped,
   so its copy stays). n05 STRICT_EQUAL both modes.
4. **§ defGenLpConstCall690 movers**: r11u575repro a12_genblk go 7 -> 6,
   oo 1 -> 0, STRICT_EQUAL both modes; r11u167repro c07 go 1 -> 0 / 8 -> 7,
   oo 5 -> 4, idnew 0. Nothing golden lacks.
5. **Tnoc** (key distance / golden's objects missing): default base 1098326
   / 758263, implementer 1098242 / 758180 (36 keys toward, 1 away),
   verified **1098252 / 758191** (25 keys moved, all toward, none away);
   testflags base 1098297 / 758250, verified **1098223 / 758178** (25
   toward, none away). The away key was the declaration-span copy of the
   re-stamped package enum (fix above); the copy at golden's 115:80 is not
   decoded, so the copy is given up there.
6. **Converted rows**: InterfaceTypedefAlias go 9 -> 0 both modes;
   iface_actual_child_port_name_outer_genscope go 1 -> 0 both modes.
   Ours-only keys left: 4 parameter ^interface_inst, 4 ref_typespec
   ^parameter, 4 int_typespec ^ref_typespec (12); 12, 12, 6 int_typespec,
   6 bit_typespec (36): the port-view parameter Lhs (P), golden-only 0.
   f35: the three keys are `ref_typespec '' 0:0 ^constant` (golden 10, base
   10, patched 7); what the pass removed is the base's surplus per instance
   `constant 1:30 ^param_assign` (golden 1, base 4, patched 1) with its
   `bit_typespec 1:22` (3 / 6 / 3) and ref_typespec: the base's three
   ref_typespecs matched three of golden's under weakly-referenced
   constants (6:25), none of golden's objects is among the removed ones.
7. **Abstentions, residues, switch-off identity**: see below. Every case
   under tests/probe/r11u690repro and tests/probe/v11u690repro reads
   STRICT_EQUAL in both modes on the verified binary and holds no fewer of
   golden's objects than the base.
8. **The gate**: below.

## Attack grid (held out; both modes; tools/probe and tests/probe v11u690repro/cases)

| Group | Axis | Cells | Result on the verified binary |
|---|---|---|---|
| F direct | scope: generate-if, generate-for without genvar, unreferenced, case-generate, interface generate, child module with two instances; literal forms sized / unsized; `byte`, `bit signed`, `int` used in arithmetic, `parameter` keyword, comparison of a generate localparam | v01-v05, v09-v17 | 12 STRICT_EQUAL both modes (base CMP_FAIL); v12, v13, v14 CMP_FAIL nearer, the law's constants golden's |
| F not modelled | `===`, `==?`, `bit'(cmp)` | v06, v07, v08 | law silent (pn SAME); golden BIN for the cast (residue) |
| F bodies | local then return, ternary return, return in a loop, case returns, generate-if call, cmp of a call, package function, parenthesised return, `int` param, name store and return | v20-v29 | v25 STRICT_EQUAL; v20, v21 law silent, golden BIN (residues); v23 golden leaves `f(1)`, `f(2)` unfolded (base folds; residue of the fold, not of the law) |
| F types | function return type x parameter type | w01-w34 | the table above; w04, w11, w32, w33, w34 STRICT_EQUAL |
| A | package enum member: imported, scoped, re-stamped by a package function, by another interface's function, nested; owner enum re-stamped (interface, module) | t01-t10 | t01, t02, t03, t05, t07, t09, t10 STRICT_EQUAL both modes; t04, t08 fullname (module owner); t06 law silent |
| D | call in `+`, `$clog2(f(i))`, nested calls, generate-if, no arguments, package call in a ternary branch / in `+` / as an argument, ternary condition, branch, argument | d01-d15 | all nearer or equal to the base; d10 STRICT_EQUAL |

Coverage of the call arm on the type grid (cells where golden writes BIN
size 1 through a call): 18 of 26 reproduced; the 8 others abstain (the
seven predefined-integer cells and w22, `logic [7:0]` into `bit`).

## Residues

- Call arm, predefined integer return type with golden BIN: w02 (= f02),
  w09, w13, w14, w16, w19, w24; a wide 4-state return type into `bit`:
  w22 (base UINT).
- Package member re-stamped: t02, t03, Tnoc (base binding); nested package
  member t06.
- Module-owner alias reference name: t08 (and the implementer's A cells).
- Not modelled bodies: v20, v21, n02 A1/A4/A5 (golden BIN); `bit'(cmp)`
  v08 (golden BIN).
- Overrides: a wider formal (n03 u4, u5) and the second level (u6.u):
  golden BIN 1, ours the base form.
- The n01 / v01 / v05 / f35 golden-object coincidences: golden's
  weakly-referenced leftovers matched by the base's duplicates; the reached
  structures are golden's (v01, v05 STRICT_EQUAL).

## Switch-off identity

170 cells (the implementer's 81, the master's 5, mine 84) x 2 modes, each
against the reference binary's bytes: `R11U690_OFF=1` = pristine 340/340;
the five law switches together = pristine 340/340; `R11V690_OFF=1` = the
implementer's binary 340/340; the four fix switches together = the
implementer's binary 340/340. Rows: InterfaceTypedefAlias and
iface_actual_child_port_name_outer_genscope both modes and Tnoc default
with `R11U690_OFF=1` equal the pristine bytes (5/5).

## Gate prediction (written before the gate)

- probe: conversions=1 (r11u575repro/cases/A/a12_genblk), changes=1
  (r11u167repro/cases/pc/c07 endcol(3) -> endcol(2)), only-fresh=41 (the
  implementer's 16 cases and my 25), regressions=0.
- surelog: InterfaceTypedefAlias default and testflags CMP_NOTEQUAL ->
  EQUAL; nothing else.
- uhdm2rtlil: iface_actual_child_port_name_outer_genscope default and
  testflags CMP_NOTEQUAL -> EQUAL; nothing else.
- svtests: no verdict mover; the generated tnoc row moves content only.

## Gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen verified binary)

Exit status 0.

- probe: `regressions=0 conversions=1 changes=1 only-fresh=41 only-committed=0`
  - CONVERSION r11u575repro/cases/A/a12_genblk STRICT_NOTEQUAL differ:endcol(1) -> EQUAL
  - CHANGE r11u167repro/cases/pc/c07 differ:endcol(3) -> differ:endcol(2)
- surelog: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`
  - CONVERSION InterfaceTypedefAlias default and testflags CMP_NOTEQUAL -> CMP_EQUAL
- uhdm2rtlil: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`
  - CONVERSION iface_actual_child_port_name_outer_genscope default and testflags CMP_NOTEQUAL -> CMP_EQUAL
- svtests: `regressions=0 conversions=0 changes=0`

Movers against the prediction: every mover predicted, none unpredicted.

## Content scan against the control sweep of c64dae2b7

56764 pairs differ in bytes: 56512 STRICT_EQUAL, 1 RAW_STRICT_EQUAL, 41
ONLY_SWEEP (the new cases), 6 STRICT_NOTEQUAL, 204 NOT_EQUAL (the script
exits 1 when content moved).

| Row(s) | Read | Verdict |
|---|---|---|
| r11u575repro a12_genblk, r11u167repro c07 (probe) | gate movers | toward golden (item 4) |
| InterfaceTypedefAlias, iface_actual_child_port_name_outer_genscope (both modes) | gate movers | converted |
| Tnoc (surelog, both modes) | open row moved | 25 keys, all toward; key distance 1098326 -> 1098252 (default), 1098297 -> 1098223 (testflags) |
| generated/tnoc (sv-tests) | open row moved | 25 keys, all toward; key distance 1098031 -> 1097957, golden's objects missing 758018 -> 757946 |
| SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave (both modes), every ibex row and prim_lfsr_perm (both modes), 13 sv-tests rows sampled across uvm, chapter-16, chapter-18, generated uvm | checkout path only | the pristine binary on the row's own command line in this worktree reads STRICT_EQUAL (`--canon-fullname 2`) against the gate's database: 58 of 58 |

uhdm2rtlil rows whose bytes moved while the verdict stayed not equal: none
(the only uhdm2rtlil pairs are the converted row and the path-only rows).

## Landing check (master, land-change 1a)

The verified patch on head 298373ca6 with pass 691 applied below it
(one conflict, in src/law/LawState.h, resolved to the pass's 31 added
lines; passes 686 to 689 landed after the pass's base), the landing
binary against pass 691's landing binary, both modes, on the five
held-out cells of the master (`landing/`, n01 to n05) and the
eighteen cells of the clause pairs. Every run exits 0. No cell is
further from golden. The order-free distance of the dumps and
golden's objects missing, default mode (the elaborated mode moves
by the same amounts):

| cell | distance, base to landing | golden's objects missing | ours beyond golden |
|---|---|---|---|
| n01 | 1486 to 1263 | 211 to 213 | 15 to 15 |
| n02 | 510 to 280 | 42 to 32 | 13 to 3 |
| n03 | 737 to 485 | 52 to 51 | 58 to 30 |
| n04 | 1056 to 572 | 163 to 89 | 5 to 5 |
| n05 | 263 to 137, STRICT_EQUAL both modes | 21 to 3 | 24 to 24 |

Thirteen of the eighteen pair cells convert to STRICT_EQUAL in both
modes (two more were equal and move nearer in the fields no
comparator reads), the others keep the base's verdict.

One reading needs its name, item 1 of the verification above: in
n01 two keys of golden's count one less (`constant 22:24
^param_assign` golden 1, base 1, landing 0; `ref_typespec
^constant` 71, 41, 40). Golden's object under that key is an
unreached leftover of its evaluation (a BIN `1` hung off a parameter
nothing reaches); the base matched the key only by its own
duplicated constant of another span and form, which the pass
removes; in the scope golden reaches, the landing binary's lines
are golden's. No key stands above golden's and the base's count.

### The landing gate

One full gate ran on the landing binary of pass 691 with this pass
applied on top (two verified passes under one gate, one commit
each). It exits 0 with `regressions=0` on all five stages. Movers of
this pass: Surelog suite InterfaceTypedefAlias and uhdm2rtlil
iface_actual_child_port_name_outer_genscope, default and with the
test's flags, CMP_NOTEQUAL to EQUAL; probe r11u575repro A a12_genblk
STRICT_NOTEQUAL to EQUAL and r11u167repro pc c07 nearer (endcol 3
to 2); 41 new probe cases, all EQUAL. No downstream or sv-tests row
moves its verdict. The content scan against the control sweep of
the head names, for this pass, these rows and the open rows Tnoc
(both modes) and the generated tnoc row of sv-tests (25 keys toward
golden, none away: item 5 of the verification).
