# Pass 752, verifier (v11u752repro)

Adversarial verification of tools/probe/r11u752repro (ibex_top and
ibex_top_tracing, causes one to five of their chain, nine laws), on the
base 6bbffa28ab (head 73570c670 plus pass 750 as verified), Surelog and
UHDM v1.96. Clause table: `CLAUSES` here (the implementer's table
stands for the nine laws; the verifier's lines are its eight fixes).
Cases: the cells equal in both modes under tests/probe/v11u752repro/cases
(140), the rest under tools/probe/v11u752repro/cases (91: residues,
abstentions and the other sides of pairs). Every cell was run in both
modes (default and `-elabuhdm`) on base, implementer and verified
binary; every exit status of our binary, uhdm-dump and both comparators
was 0 on every run.

## Verdicts

| law | verdict |
|---|---|
| § hpReadElemRangeVarSel752 | holds, with fix § hpBoundOperandParent752v (an operand bound `[W-1:0]` was left unparented); residues a02, a06, a12, a19 |
| § modTdMemberPkgCloneInstance752 | holds; residues b04 (re-export), b13 (typedef in a function) |
| § defOnlyAliasPortNoNetType752 | holds; gaps d04 (a module only inside a never-elaborated one) and d05 (an interface): base bytes |
| § genCaPkgParamReadFolds752 | BROKE on `'x`/`'z` vectors and on more than 64 bits (renamed reference, a constant golden does not write), and wrote a parent golden does not give on concatenation operands and on the whole right side: fixed by § genFoldKnownNarrow752v, § genFoldConcatOperandBare752v and § foldWholeRhsAtContAssign752v |
| § pkgStructLitParamFolds752 | BROKE on `'x` structs, on structs over 64 bits and on a concatenation of parameters (objects neither golden nor the base has): fixed by § structLitFoldKnownNarrow752v and § structLitFoldNotConcat752v |
| § pkgUnbasedTypedFoldBin752 | BROKE on a typed `'1` (wrote `4'b1`, value 1, where golden writes UINT:15 and the base was equal: v_vec1_p CMP_FAIL) and on `'0` over 64 bits: fixed by § unbasedFoldZeroNarrow752v |
| § uninstFillUnsized752 | holds; f07/f16 (interfaces: golden -1 instantiated or not, base 4) are a base cause |
| § hpElabOperandBoundsParented752 | holds (no row reaches it; cells A, H) |
| § hpUnsizedIndexClones752 | BROKE: the clone kept the definition's names (`work@sub...`) on the path elements (pass 438's va09 went STRICT_EQUAL to STRICT_NOTEQUAL fullname in the elaborated mode; t01, t02, t08): fixed by § hpCloneElemRenamed752v |

## Fixes (each under its own switch; `R11V752_OFF=1` turns all off)

| law | switch | site | pair |
|---|---|---|---|
| § hpBoundOperandParent752v | R11V752_HPBOUNDOP_OFF | ExprEmit.cpp, hpReadElemRangeVarSel752 | A a23_op_bound / a24_lit_bound |
| § unbasedFoldZeroNarrow752v | R11V752_UNBASEDZERO_OFF | ExprEmit.cpp, the unbased fold | V v_vec0_p / v_vec1_p; v_w64_0_p / v_w65_0_p |
| § structLitFoldKnownNarrow752v | R11V752_STRUCTLITLIM_OFF | ExprEmit.cpp, structLit752 | V v_st0_p / v_stx_p; W w_st64z_p / w_st65z_p |
| § structLitFoldNotConcat752v | R11V752_STRUCTLITCAT_OFF | ExprEmit.cpp, structLit752 and the Concatenation case; LawState.h concatAllConst752v | Z z24 / z18 |
| § foldWholeRhsAtContAssign752v | R11V752_FOLDPARENT_OFF | ExprEmit.cpp fold arm; TypeEmit.cpp gen-ca site | Z z02 / z01; z08 / z02 |
| § genFoldKnownNarrow752v | R11V752_GENFOLDLIM_OFF | TypeEmit.cpp gen-ca site | V v_vec0_g / v_vecx_g; v_w64_0_g / v_w65_0_g |
| § genFoldConcatOperandBare752v | R11V752_GENCATBARE_OFF | TypeEmit.cpp gen-ca site | Z z31 / z30 |
| § hpCloneElemRenamed752v | R11V752_HPCLONENAME_OFF | ModuleEmit.cpp unsizedRhsCloneDrain193 | T t01 / t10 |

## The master's items

1. k03 (key counts golden / base / verified, both modes): 22:20 1/0/1 at
   the cont_assign; 25:20 2/0/2 at the cont_assign; 28:20 2 at the
   cont_assign / 1 parentless / 1 at the cont_assign + the base's
   parentless elaborated copy; 24:31 golden 1 parentless + 1 at the
   tagged_pattern, base 0, verified 2 parentless (residue: the
   elaborated copy of a pattern value on a whole packed target, z05,
   z15; unpacked and element targets are parentless in golden, z08,
   z12, z13, z16); 43:38 default 1/2/3: the added one is golden's own
   definition-view operand (`4'b0` at the operation in `g_n`), the
   other two the base's elaborated surplus (golden folds the whole
   operation there); elaborated 1/0/1. The base's module-side form
   (z01: parentless, golden at the cont_assign, STRICT_EQUAL) is left
   and named: a parent there would move every equal row with
   `assign x = pk::P`. Diff lines against golden: 1167 to 1067 and 1553
   to 1448 (implementer 1077 and 1458).
2. § hpReadElemRangeVarSel752 attacked with A a01-a24: converts a01,
   a04, a05 (after the fix), a07-a11, a12b, a13, a15-a18, a20-a24.
   Residues: a02 struct before the element (typespec ref, base cause),
   a06 `1+1` index (hier_path name `1+1` against golden `1 + 1`, the
   r09 class), a19 definition-view genvar port actual (h29 class), a12
   procedural write (law abstains, base bytes). h25 and the abstentions
   give base bytes; h23, h29, h30 move only through other reads.
3. B b01-b18: converts b01, b02, b07, b11, b14-b18; b03, b05, b06, b10,
   b12 base-equal and unmoved; b04, b13 residues; b09 STRICT_NOTEQUAL
   on base and verified alike. D d01-d12: converts d01, d06-d10; d02,
   d03 base-equal; d04, d05 gaps (base bytes); d11 the `$unit` residue;
   d12 open on both. F f01-f16: converts f09, f10, f14; f07, f16 base
   cause.
4. Fold pairs, grid V (31 initializer and type shapes, each read in a
   module, a generate block and as a port actual, 93 cells), W (64 and
   65 bits), X (20 read positions), Z (31 parents): the law folds a
   literal `'0`/sized initializer of a vector, int, bit, signed, struct
   or union parameter of at most 64 bits with no unknown bit; `'1`,
   `'x`, `'z`, more than 64 bits, an operator, cast, function or
   parameter initializer and an untyped parameter keep the base's
   reference (base bytes). Residues of the base's form that the fold
   follows: x05 (case item), x13 (inside), x19 (`$bits`), z24/x14
   (operand of a concatenation with a net: golden parentless in the
   definition view, ours at the operation, as the base writes a vector
   there), q32 (part-select bound in a generate block); all equal or
   no farther than the base.
5. Pass 438: its 91 probe cases and its verifier's, both modes, 182
   runs: identical bytes but va09 and vn04, both now STRICT_EQUAL in
   both modes (va09 needed § hpCloneElemRenamed752v). Pair for the new
   clause: t01 (unsized `'d3`, cloned) against t10 (`2'd3`, no clone).
   r09 (`1+2`) stays open: hier_path name `1+2` against golden `1 + 2`.
6. Rows (our binary only; golden cached): key distance to golden
   ibex_top 10226/1572 base, 10226/1572 implementer, 10224/1570
   verified; ibex_top_tracing 13127/2399, 13007/2359, 13005/2357; same
   in both modes. Each switch alone (verified binary): HPRDELEMRANGEVS
   brings tracing back to 13125/2397, STRUCTLITFOLD both rows +2; the
   others move bytes, not keys; ELABOPBOUNDS and HPUNSIZEDCLONE give
   identical bytes on the rows. The 104 equal cells of the implementer
   reproduce (105 default, 104 elaborated on the verified binary, no
   regression); k01, k02 STRICT_EQUAL in both modes.
   Switch-off identity on 386 cells (all grids, the implementer's 148,
   k01-k03) in both modes: `R11U752_OFF=1 R11V752_OFF=1` gives
   land750.bin's bytes 772/772; `R11V752_OFF=1` gives rebased.bin's
   bytes 772/772; the same on both rows in both modes.
   Neighbour probe cases (2663, both modes, base against verified):
   5320 identical, moved: v11u438repro VA/va09 and VN/vn04 (convert),
   v11u634repro N/n17_hex (equal on both, the dump now identical to
   golden's: the `'h7` bound gets golden's parent).
8. q52 (cause 6): base and verified bytes identical in both modes; no
   law of this pass writes the `12'b0` copy.

## Surelog bugs

None found.

## Prediction of movers (written before the gate)

Probe stage: conversions r11v131repro pat/k09_gen_read, v11u438repro
VN/vn04 and VA/va09; pass 750's cases and Earlgrey_0_1 print as
conversions because results/ is the head's (pass 750's, set aside);
only-fresh: the new cases of r11u752repro and v11u752repro. Suite
stages: no status change; content moves on ibex_top and
ibex_top_tracing only. No regression in any stage.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary (md5 b74bf2b6a7a3), through the sweep lock: exit
0.

- probe: regressions=0 conversions=32 changes=2 only-fresh=463
  only-committed=0. Conversions: r11v131repro pat/k09_gen_read,
  v11u438repro VA/va09 and VN/vn04 (predicted); the other 29 and both
  changes already read so in the control 9da37a151 (pass 750's, the
  results/ of the head do not hold them yet). Only-fresh: r11u750repro
  126, v11u750repro 114, r11u752repro 83, v11u752repro 140, all EQUAL.
- surelog: regressions=0 conversions=2 (Earlgrey_0_1 both modes, pass
  750's; EQUAL in both modes on the verified binary).
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0.

First divergence on the verified binary, ibex_top and ibex_top_tracing,
both modes: `prim_ram_1p_pkg.sv:19:55`, the `'0` (size 12) of a
param_assign: cause 6, not this pass's.

Content scan against 9da37a151 (strict comparator strictcmp.bin): 230
pairs moved: 223 only in the sweep (the new cases), the three
predicted probe conversions, ibex_top and ibex_top_tracing in both
modes (NOT_EQUAL to the control, nearer golden by key distance), and
two RAW_STRICT_EQUAL (the canonical walk overflowed): r11u123canon
arms/t07_nested_struct_dag16 and sv-tests Tnoc. On both the verified
binary gives land750.bin's bytes (run here: dag16 with the probe's
arguments; Tnoc with the gate's arguments over this tree's sv-tests
copy, 290444981 bytes each, identical); the control differs from the
base there, not from this pass. BlackBePipeInt and
unit_struct_member_pkg_type read STRICT_EQUAL against the control.

## Landing check (master, land-change 1a)

The verified patch was written on the head before the bounded walk
of `memReadCopyDrain274` and pass 748 and is landed on the head
after them. The three-way merge left nothing to resolve; the line
counts of the four sources equal the patch's. On the landing
binary, against the control binary of the head, both modes, every
run exits 0:

- The 223 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every one
  and all read STRICT_EQUAL in both modes.
- Three held-out cells of the master (`landing/z01` to `z03`:
  hierarchical reads of elements of a child's arrays; members typed
  by package typedefs and modules that are never instantiated;
  package parameter reads in generate-block assignments): `z01` and
  `z02` read STRICT_EQUAL in both modes where the control reads
  CMP_FAIL; `z03` stays not equal and stands nearer golden (721 to
  645 by the order-free dump distance in the default view, 849 to
  780 elaborated). No cell holds fewer of golden's objects than
  the control. On `z03` two keys stand above golden's and the
  control's count, both named in item 1 of the verification: the
  elaborated copy of a pattern value on a whole packed target has
  no parent where golden hangs one of the two at the tagged
  pattern (`constant 24:31`: golden one parentless and one
  parented, landing two parentless), and in the default view the
  definition-view operand of golden's now stands beside the
  control's two elaborated copies (`constant 43:38`: golden 1,
  control 2, landing 3).
- Nineteen held-out cells of passes 745, 748, 750 and 751 and
  seven pair cells of pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No suite row changes its verdict: ibex_top and
ibex_top_tracing stay CMP_NOTEQUAL in both modes (their content
moved toward golden; the first divergence is cause 6). Probe:
three older cases convert (r11v131 pat/k09_gen_read, v11u438
VA/va09 and VN/vn04), 223 new cases read EQUAL. Downstream:
ibex_top and ibex_top_tracing move from EQUIVALENT to IDENTICAL
(the netlists of the two databases are the same text now).
Surelog suite and sv-tests: no row moved. Content scan against the
control sweep: the two rows in both modes, the three probe
conversions, the new cases, and nothing else of content: as the
verifier predicted (v11u634 N/n17_hex stays equal with other
bytes: its dump is golden's now).
