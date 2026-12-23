# Pass 687, verifier (v11u687repro)

Verdicts: § structElemLocalVar687 ACCEPT-WITH-FIX (two widenings and one
clause reclassified); § lvBaseSelElemRangeVarSel687 ACCEPT-WITH-FIX (one
break fixed, its package-parameter residue closed).

With the verified binary both target rows of the pass reach EQUAL in both
modes: block_local_packed_struct_array_dyn_write and
dyn_elem_member_slice_compound_write (uhdm2rtlil, default and testflags).

Base eaced6b41; the implementer's patch as it left the worktree (its binary
reproduced: md5 45efb22f of build/slang-uhdm, rebased.bin and final.bin).

## Headline numbers reproduced (golden / base / implementer / verified)

Key distance = golden-only / ours-only keys of the idlist key, both gate
modes alike.

| Row | base | implementer | verified |
|---|---|---|---|
| block_local_packed_struct_array_dyn_write | CMP_NOTEQUAL 44/12 | STRICT_NOTEQUAL (type) 26/8 | **STRICT_EQUAL** 26/8 (1957 / 1867 objects) |
| dyn_elem_member_slice_compound_write | CMP_NOTEQUAL 34/12 | STRICT_NOTEQUAL (fullname) 24/8 | **STRICT_EQUAL** 24/8 (1755 / 1665 objects) |
| func_struct_array_member_cond_write | CMP_NOTEQUAL 31/23 | CMP_NOTEQUAL 23/19 | CMP_NOTEQUAL 23/19 |

The keys left in the two converted rows are fields neither comparator
reads: the package parameter's folded constants parented at the
param_assign in golden (ours unparented or at the operation), golden's
int_typespec clone per folded constant, and the import_typespec's parent
(golden none, ours the module). In func_struct_array_member_cond_write the
symbolic `NumPart-1` bound of a package function's local (golden an
operation over a reference bound to the parameter's value) is the
implementer's pf/p02 abstention.

## What kept the two rows (and the fixes)

1. dyn_elem_member_slice_compound_write, and block_local's second
   difference: the constant `32` folded from `EntropyWidth` inside
   `key[j][cnt*EntropyWidth +: EntropyWidth]` has a ref_typespec named
   `...key[j][cnt * EntropyWidth+:32]`, golden `...[cnt * 32+:32]`. The same
   on the base without the element select (h21). § 314's inner walk
   renames the references inside a re-rendered indexed part select but
   never stepped into a CONSTANT's typespec. Fix
   § ipsInnerConstTsFollowsRender687v (R11V687_IPSCONSTTS_OFF,
   src/ExprEmit.cpp): the walk visits a constant's typespec. h19 and h21
   read STRICT_EQUAL in both modes.
2. block_local_packed_struct_array_dyn_write: the block local `slot_t
   [DpeNumSlots-1:0] slots` binds, as its packed_array_typespec's element,
   the package's definition object of `slot_t` (member bounds `Shares-1`
   kept as operations); golden binds the elaborated twin (bounds folded),
   as the module variable and the scalar local already do. Fix
   § localPkdElemTopTwin687v (R11V687_LOCALELEMTOP_OFF, src/TypeEmit.cpp):
   pass 673's formal rule taken to a block local of a module process
   (ip/i01 against i02, i05).

## Breaks found and fixed

- ct/c02 `w[s].k[j][c +: W] = d` (W a package parameter): the law's
  var_select made the path name `w[s].k[j][c+:W]` where the base and golden
  write `c+:4` (§ hpNameBareIdxFold69 reads a trailing range select, not a
  var_select's range index): 5 keys above golden's and the base's count
  (idnew 5, both modes). The same in ct/c12 (`[W:1]`). Fix
  § vsNameFoldFirst687v (R11V687_VSNAMEFOLD_OFF, src/ExprEmit.cpp): after
  the wrap, the fold reads the var_select's range index as the range
  select itself (an opt-in argument of hpNameBareIdxFold69, off for every
  older caller), and the names stored through the old text inside follow.
  c02 and c12 read STRICT_EQUAL in both modes.
- ip/i06 (a function local of the same type), with the first cut of
  § localPkdElemTopTwin687v reaching subroutine locals: the base's surplus
  clone of the local's typespec took the twin's folded bound, a key above
  both counts (constant 3:42). The law now holds for block locals of a
  module process only; i06 is an abstention (A line).

## Widening

- § unpkElemPkdArrayVar687v (R11V687_UNPKELEM_OFF, src/StmtEmit.cpp): the
  element of a block local's unpacked array `t [d] v [n]` over a bare
  struct or enum typedef is the packed_array_var the law writes for `t [d]
  v` (range + element of the element typespec's kind); ours left it bare.
  Golden et/e12 (struct), e17 (enum), up u01 u02 u06-u10 (two unpacked
  dims, initial, imported, ascending, always_ff, named block): all
  STRICT_EQUAL in both modes.

## The master's items

1. **structElemLocalVar687, per variable of e02** (cells et/e00-e20, one
   local each, two instances, the e02 template; default mode keys
   golden-only base -> verified):

   | variable | golden's var / element | verdict |
   |---|---|---|
   | imported struct `p_t [1:0]` (e00) | packed_array_var, struct_var | equal (7 -> 2) |
   | qualified `pk::p_t [1:0]` (e01) | struct_var, no array | B: golden's object differs |
   | enum (e02) | packed_array_var, enum_var | equal on the base |
   | union (e03) | packed_array_var, union_var | A: our typespec is a logic_typespec |
   | signed struct (e04), nested struct (e05) | packed_array_var, struct_var | equal |
   | alias typedef `al_t` (e06) | ref_var + phantom logic_net | B |
   | type parameter `T` (e07) | ref_var + phantom logic_net | B (new pair e16/e07) |
   | vector typedef (e08) | packed_array_var, range, logic_var | A (was B): our typespec shell has no element and no range |
   | two dims (e09) | packed_array_var, two ranges | A: our typespec spans one dim |
   | ascending (e10), parameter bound (e11), initializer (e13), two vars (e15) | packed_array_var, struct_var | equal |
   | unpacked array of it (e12) | array_var of packed_array_var, struct_var | equal by § unpkElemPkdArrayVar687v |

   e02 as one cell: golden's objects missing 89 -> 42 (default), 193 -> 76
   (elaborated); implementer 47 / 93.
   e03, per home: module variable, struct member, function formal,
   function local and generate-scope variable all hold golden's objects;
   what is left is the generate-scope process local `gl` (golden: the
   definition listing's ref_var over an unsupported_typespec and the two
   instances' packed_array_var with range and struct_var; ours abstains,
   the law's A line) and three ref_typespec of the `mv` actual (the base's).
   The law's homes: block locals, subroutine locals, function returns.
2. **lvBaseSelElemRangeVarSel687**: s01, s02, s03 nearer in both modes
   (default golden-only 60 -> 29, 44 -> 22, 42 -> 10; ours-only 85 -> 71,
   35 -> 25, 18 -> 4), no key above, unchanged by the verifier's fixes.
   The forms the master names give no name or index golden lacks there.
   The package-parameter bound (h19/h21) is closed by
   § ipsInnerConstTsFollowsRender687v; two element selects (h11) stays A.
3. **The rows**: above. go_n <= go_p and no key above in every mode.
4. **Parent records** (strictcmp --parent 3, golden against verified):
   b08 and f06: 2 records each (implementer 4 / 4 and 5 in the elaborated
   f06), both the import_typespec's parent (golden none, ours the module:
   every import cell, the base's). h19 and h21: 6 each, the base's on h21:
   the folded constant's parent (golden param_assign, ours none) and the
   int_typespec's parent (golden a ref_typespec, ours the parameter), plus
   the import_typespec. None is written by a law of this pass.
5. Switch-off identity: below. Every case under tests/probe/r11u687repro
   and tests/probe/v11u687repro reads STRICT_EQUAL in both modes; f13 and
   hp/h14 stay under tools/probe (equal in the elaborated mode only).
6. Gate: below.

## Grids (both modes, pristine / verified against golden)

The implementer's 105 cells, the master's 6 and 58 of the verifier
(et 21, ip 8, ct 14, up 10), 163 cells x 2 modes: STRICT_EQUAL 101 / 103
(base 33 / 33); no cell leaves EQUAL; lcobjects flags one cell, ct/c07
(below). Held-out axes: element kind (enum, union, signed, nested, alias,
type parameter, vector, package-qualified and imported), dimensions (two
packed, ascending, parameter bound, unpacked one and two), homes (always_comb,
always_ff, initial, named block, function, generate), the range select's
bound (operation over a package parameter, a bare package parameter, a
localparam, a qualified `p::W`, a part select by identifier, `-:`, an
unsized parameter), reads beside writes, one and two instances.

ct/c07 (a generate-for with the genvar in the bound): 2 keys above golden's
and the base's count, the law's own ref_obj `k` and var_select keyed under
the definition listing's hier_path `w[s].k[1][g * W+:4]` (golden
`g * W+:W`): the base writes that name too, and without the element select
(c14) as well; nearer otherwise (golden-only 26 -> 13, ours-only 16 -> 12).
Named in CLAUSES.

Residues: CLAUSES (both files). ct/c03 (a read `x = w[s].k[j][c*W +: W]`:
the path name keeps `c * W+:W`, the implementer's written/read boundary),
c10 (an untyped parameter `W = 'd4`: golden's constant typespec, the base's)
are the base's.

## Switch-off identity

163 cells x 2 modes (326 runs) and the three rows: with R11U687_OFF=1, and
with all six switches set, the verified binary writes the pristine binary's
bytes in every run. Runs each switch moves alone: STRUCTELEMVAR 112,
LVELEMRANGEVARSEL 50, IPSCONSTTS 10, LOCALELEMTOP 28, UNPKELEM 20,
VSNAMEFOLD 4 (R11V687_OFF 54).

## Predicted movers (written before the gate)

- probe: only-fresh = 67 (the implementer's 39 and the verifier's 28 cases,
  all EQUAL); regressions=0, no other change.
- uhdm2rtlil: conversions = 4: block_local_packed_struct_array_dyn_write
  and dyn_elem_member_slice_compound_write, CMP_NOTEQUAL -> EQUAL, both
  modes. Content only: func_struct_array_member_cond_write (both modes).
- surelog, svtests: no mover; content moves only where a block local is
  written `t [d] v` over a struct typedef, a block local's unpacked array of
  it, or a written `a[i].m[j][range]`.

## Gate (verified binary; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

    probe:      regressions=0 conversions=0 changes=0 only-fresh=67 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

The movers are the predicted ones: the 67 fresh probe cases (39 of the
implementer, 28 of the verifier, all EQUAL) and the four conversions
block_local_packed_struct_array_dyn_write and
dyn_elem_member_slice_compound_write, CMP_NOTEQUAL -> CMP_EQUAL (strictly
equal), default and testflags.

## Content scan (gate against the control sweep of eaced6b41)

    pairs with different bytes: 56461; content moved: 274
    (NOT_EQUAL 205, ONLY_SWEEP 67, STRICT_NOTEQUAL 2, RAW_STRICT_EQUAL 4)

- ONLY_SWEEP 67: the fresh probe cases.
- uhdm2rtlil, 6 rows by the laws: the two conversions and
  func_struct_array_member_cond_write (golden-only 31 -> 23, ours-only
  23 -> 19, no key above), both modes.
- Path noise, proven by the base binary rerun in this worktree on each row's
  command line and read with `uhdm-strictcmp --canon-fullname 2` against the
  gate's database: uhdm2rtlil 36 (ibex 17 and prim_lfsr_perm, both modes),
  surelog 9 (ApbSlave, the two STRICT_NOTEQUAL `col` rows, MiniAmiq,
  Scoreboard default only, SeqDriver, SimpleUVM), svtests 156 (chapter-16 26, chapter-18
  63, generated 55, testbenches 11, uvm 1): all STRICT_EQUAL.
- Too large for the re-expanded walk: surelog Tnoc (both modes; the base
  rerun writes the gate's bytes), svtests generated tnoc (raw walk
  STRICT_EQUAL; the verified binary writes the base's bytes on the same
  command line), probe r11u123canon t07 (the base's bytes from the verified
  binary).

No open row moved other than the ones named here; every surelog and svtests
movement is the checkout path.

## Landing check (master, land-change 1a)

The verified patch on head bffa3861f (it applies without a conflict;
passes 682 to 686 and 689 landed after the pass's base), the landing
binary against the head's binary, both modes, on six held-out cells
of the master (`landing/`: local homes, element types, a local
against other homes, write forms, base and member shapes, deeper
members with reads and generate scopes) and the twelve cells of the
clause pairs. Every run exits 0. No cell is further from golden, no
key holds fewer of golden's objects than the base and none stands
above golden's and the base's count. The order-free distance of the
dumps and golden's objects missing, default mode / elaborated mode:

| cell | distance, base to landing | golden's objects missing |
|---|---|---|
| e01 | 301 to 105 / 609 to 105 (STRICT_EQUAL both modes) | 33 to 0 / 87 to 0 |
| e02 | 557 to 258 / 1231 to 464 | 89 to 42 / 193 to 76 |
| e03 | 101 to 92 / 432 to 393 | 15 to 13 / 33 to 19 |
| s01 | 952 to 668 / 1866 to 1114 | 60 to 29 / 172 to 81 |
| s02 | 496 to 182 / 1154 to 394 | 44 to 22 / 112 to 46 |
| s03 | 469 to 110 / 708 to 172 | 42 to 10 / 75 to 20 |

Seven of the twelve pair cells convert to STRICT_EQUAL in both
modes, three are equal on both binaries, two are the not-equal sides
of their pairs and keep the base's bytes.

### The landing gate

One full gate ran on the landing binary of this pass with pass 688
applied on top (two verified passes under one gate, one commit
each). It exits 0 with `regressions=0` on all five stages. Movers of
this pass: uhdm2rtlil block_local_packed_struct_array_dyn_write and
dyn_elem_member_slice_compound_write, default and with the test's
flags, CMP_NOTEQUAL to EQUAL; downstream
block_local_packed_struct_array_dyn_write STATUS_DIFF to IDENTICAL,
dyn_elem_member_slice_compound_write and
func_struct_array_member_cond_write EQUIVALENT to IDENTICAL; 67 new
probe cases, all EQUAL. The content scan against the control sweep
of the head names, for this pass, the two converted rows and the
open row func_struct_array_member_cond_write (nearer: golden's
objects missing 31 to 23), each in its two modes.
