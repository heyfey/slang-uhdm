# Pass 812 (implementer): OverriddenTableSelect, the overflow rule in a generate scope

Base: b224c34f5b (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5;
passes 803 to 808 landed).  Direction in every diff: LHS, `<`, golden =
Surelog; RHS, `>` = ours.

## Step 0 (written before any source edit)

Measured on the base binary (scratch pristine.bin) on
third_party/Surelog/tests/OverriddenTableSelect/dut.sv in the gate's two
modes (default `--single-unit`, testflags `--elabuhdm --single-unit
--nobuiltin`), against the cached goldens; uhdm-cmp, then the strict
comparator; dumps read with the file paths stripped, the
`weaklyReferenced` tail cut.

- Verdict: both modes uhdm-cmp NOT equal.  First difference (strict, both
  modes): the `ref_typespec` of `work@top.m_override2.r.g[0].ones_lp`,
  golden `<null>`, ours present: golden's parameter carries no value and
  no typespec.  Judged dump lines (tail cut): default 185, testflags 191.
- Shape: `localparam ones_lp = mat_p[1][i][0] + mat_p[1][i][1] +
  mat_p[1][i][2];` in a generate-for (three iterations) of module `rtr`,
  whose 3-D packed parameter `mat_p` is overridden through `mid` in three
  instances.  In `m_override2` (`mat_p = TA`, rows `111`, `101`, `011`)
  every block has a 1-bit `+` that overflows: golden keeps the
  param_assign's RHS an operation (`+` of `+`), the parameter has no value
  and no typespec, and `assign cnt[i] = ones_lp` reads an unbound
  `ref_obj`.  Per block golden writes: g[0] `(1+1)+1` both kept; g[1]
  `(1+0)+1`: the inner `+` fits and folds to `UINT:1` size 1 decompile `1`
  ct 9 at the FIRST operand's span (13:26-13:40), the outer kept; g[2]
  `(1+1)+0` both kept.  A select leaf is a constant BIN size 1 ct 3 at the
  parameter NAME's span (13:26-13:31, 13:43-13:48, 13:60-13:65), no
  decompile, no typespec.  `m_default` and `m_override` (TB, rows `100`,
  `010`, `000`: no `+` overflows) fold, golden and ours alike.
- The other judged lines (28 a mode) are parents only (the override
  actual's operation under the package's param_assign, its constants
  parented): not read by either comparator.
- Mover: Surelog v2.3 (UHDM fbe32cc0 `sizedUnsignedFoldOverflows`), not
  slang v12.3: the release exporter (land799.bin, slang v12.2) writes the
  base's judged dump on this source (only the dump format of v1.96 differs),
  and Surelog v1.96 folded `m_override2` (`UINT:3`, pass 808's step 0).
- Nearest law: § sizedUnsOverflowKeeps808 with § unreducedOpKeepsParam612
  (ParamEmit.cpp `unreducedOp612Walk`, `red808`).  Its boundary: (1) the
  generate-scope parameter builder (ModuleEmit.cpp, the gen-scope
  param_assign near § genLpLiteralValueForm745 and § genLpOpFoldInt32Size726)
  never asks it (residue o23_gen, verifier cells OVS st_gen_for_lp,
  st_gen_lp); (2) 612's leaf-form clause and red808 do not read a select
  operand (residue x02_select, verifier cell OVF of_select).  The target
  stands on both.

## Laws

Three laws, all at the generate-scope parameter builder
(src/ModuleEmit.cpp, the gen-scope parameter / param_assign arms and the
gen-scope continuous assignment), over pass 808's: they call 808's
`red808` / `overflowKeeps808` through a leaf hook (ParamEmit.cpp
`genLpClassify812`), 808's text is untouched.  Switch of the pass:
`R11U812_OFF`.

| Law | Switch | Rule |
|---|---|---|
| § genLpOvfKeeps812 | `R11U812_GENKEEP_OFF` | an untyped block localparam whose initializer is a `+ - *` that 808's rule keeps: no value, no typespec, param_assign RHS the operation with each operand reduced (literal: its own BIN/OCT constant; fitting inner `+`: UINT constant at its first operand's span; overflowing inner: operation again); a gen continuous assignment reading the whole localparam reads an unbound ref_obj |
| § genLpConcatBitLeaf812 | `R11U812_CATBIT_OFF` | a select operand selecting one bit through every packed dimension of a parameter whose elaborated value is a nested concatenation is the bit walked per index (Surelog's var_select reduce, concatElementPosition): BIN size 1, no decompile, at the parameter name's span |
| § genLpBitSelLeaf812 | `R11U812_BITSEL_OFF` | a one-index bit select of a `[N:0]` vector parameter (reduceBitSelect): BIN size 1, decompile `1'b<bit>`, at the value constant's start, one column wide |

Clauses, pairs and abstentions: `CLAUSES`.  The abstentions are residues
(cases under `cases/`, base bytes): typed localparam g21, decimal and
parameter leaves g24 g25, a localparam read by another parameter g14,
partial readers g15 g19 (moved toward golden by the first law, not equal),
case equality g18, module-scope localparam g20 (pass 807's site), part
select g09, package parameters g11 c03 c09, folded-constant values c01 c04
c05 c08 c11 (golden keeps the var_select), the row select c12, ascending
and offset ranges g29 g30 (golden reduces these too; the index mapping is
not measured), c06 (the instances the laws reach are equal; an older
override-location difference and the default `'0` var_select remain).

## Grid (final binary, both views, gc on)

Equal cases moved to tests/probe/r11u812repro/cases (31, each STRICT_EQUAL
in the default and the elaborated view): 24 converted from not equal (G g01
g03 g04 g05 g07 g08 g12 g13 g16 g17 g23 g26 g27 g28 g31 g32 g33, C c02 c07
c10 c14 c15 c16) and 7 fit twins equal on base and final alike (g02 g03f
g04f g06 g16f g17f g26f, c13).  Objects neither golden nor base has
(idlist23 keys): 0 on every cell, both views.

Switch identity: `R11U812_OFF=1` on the final binary gives the base's bytes
on all 108 cells of the pass and on the target, both views.

Held-out neighbours: 1145 case directories (tests/probe and tools/probe of
passes 152, 612, 690, 726, 745, 808 with verifiers, and every case whose
generate-block localparam initializer has a sized literal or a select under
`+ - *`), both views: 9 move, each toward golden (fewer golden-differing
dump lines), 0 objects above golden and base:
tests/probe/r11u726repro/cases/C/c01 (NOT_EQUAL baseline -> STRICT_EQUAL),
residues r11u726repro E e04, r11u411repro gs04, r11u808repro o23_gen,
v11u808repro st_gen_for_lp and st_gen_lp (-> STRICT_EQUAL), v11u726repro
d02, s01 and landing d02 (still not equal, closer).

Target: OverriddenTableSelect STRICT_EQUAL in both modes (default 2107
objects, testflags 2017), uhdm-cmp 0.

## Prediction (written before the gate)

- surelog: OverriddenTableSelect default and testflags convert to EQUAL.
  No other row moves.
- probe: tests/probe/r11u726repro/cases/C/c01 converts; the 31 cases of
  this pass are new EQUAL rows; no regression.
- uhdm2rtlil, svtests: no row moves.

## Gate (final binary; stages probe surelog uhdm2rtlil svtests; exit 0)

- probe: `regressions=0 conversions=1 changes=0 only-fresh=31`
  (CONVERSION r11u726repro/cases/C/c01 NOT_EQUAL -> EQUAL; the 31 cases of
  this pass EQUAL).
- surelog: `regressions=0 conversions=2` (OverriddenTableSelect default
  and testflags CMP_NOTEQUAL -> CMP_EQUAL).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

As predicted.

Content scan against the control sweep of the base (passes to 808): 34
databases moved, the 31 new cases of this pass, OverriddenTableSelect in
both modes and tests/probe/r11u726repro/cases/C/c01; every other database
reads strictly equal to the control's (2 of them raw-strict only, the
large tnoc and one canon arm, as in the control).

No independent verifier has run on this pass yet.
