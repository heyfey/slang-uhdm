# Pass 827, verifier (v11u827repro)

Base: the pushed head 305c061bbc (passes up to 836 and 831). The pass was
moved onto it by `git apply -3`; the one conflict (src/ModuleEmit.cpp) kept
pass 836's text. Pins: slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5.
No independent second verifier ran beside this one.

## Verdicts

| law | verdict |
|---|---|
| § ovFillHopUnsized827 (`R11U827_FILLHOP_OFF`) | ACCEPT-WITH-FIX: restated at the one-hop block for every form golden shows (§ ovFillChainAllForms827v); its own arm stays as the switch-off fallback |
| § genCaPkgCastCopyElabListing827 (`R11U827_GENCACOPYELAB_OFF`) | ACCEPT |
| macroInstConnInRange827 | DROPPED at the merge (no site); its cases are further cases of pass 836's law macroInstConnInRange836 |
| § ovFillChainAllForms827v (`R11V827_FILLCHAIN_OFF`, the verifier's) | new, under `R11U827_FILLHOP_OFF` too |

## 1. The merge (pass 827's 20 cells, four modes: default, elaborated, each with and without `--single-unit`)

Base binary (pristine.bin) against the merged binary (rebased.bin, md5
02a265eb7ec2): the 15 gate cases are STRICT_EQUAL on the merged binary in the
probe gate's mode (default, `--single-unit`). FH f01, f02, f03 stay CMP_FAIL in
the elaborated view at another difference (the `vpiActual` of `W` in the
formal's range, a base residue; the law moves them toward golden: 8 to 6 dump
lines). The five MQ cases read on the base exactly as on the merged binary
(pass 836's law; MQ are byte-identical). Switch identity on 80 databases
(20 cells x 4 modes): `R11U827_OFF=1` 80/80 the base's bytes, both law
switches set 80/80; each switch alone moves only its own law's cells.

## 2. The dropped law (group Q)

Pass 827's predicate (the range of the OUTERMOST macro usage) against pass
836's (the range's ends at their fully expanded locations), on pass 827's
MQ m01 to m06, pass 836's B cells (10) and 11 new cells (cases/Q): q01 a
macro inside a macro argument, q02 the name from one macro and the
connections from another, q03 the macro defined in an included file, q04
items before and after the instance in the macro, q05 a connection that is
itself a macro call in the body, q06 an instance array, q07 a parameter
override in the macro, q08 two instances of one statement from a macro,
q09 the instance starts in a macro and ends in the file, q10 starts in the
file and ends in a macro, q11 no macro. Implementer's final.bin (older base,
827's predicate) against the base (836's): 27 cells x 2 views, the same
verdict on every cell and the same bytes on every cell. Every cell is
STRICT_EQUAL on the base except m06 in the default view (its residue, the
default port's net). With `R11U836_MACROINST_OFF` set, m01 to m03, m05 and
q01 to q09 fall to CMP_FAIL: they are cases of pass 836's law; m04, q10 and
q11 do not reach it. No cell where 827's predicate reads equal and 836's
does not: nothing to state at 836's site. The pass's files: the five MQ
LAW files name macroInstConnInRange836, the five clause rows became one row
of that law (m01 against m04), the implementer's README says what happened.

## 3. Generality

### Law F: golden at n hops is the one-hop encoding

Grid cells/F, F2, F3, F4 (scratch; the kept ones under cases/F): values
'0, '1, 'x, 'z, 2'b0, 2'b11, 0, (1-1), 1'b0, 'h0 at one, two and three hops;
formals logic [W-1:0], int, int unsigned, byte, bit [3:0], logic, a package
typedef, a signed vector, logic [W+1:0], untyped, a type parameter's type,
an enum; hops logic [W-1:0], int, logic, bit, logic [3:0], untyped, signed;
places: generate-if, generate-for (3) in the hop and at the top, an
instance array, ordered overrides, two instances, a localparam hop, a
package parameter and a top localparam as the source, a defparam on the hop
and on the formal, an interface chain, two chains in one instance.

What golden writes (the leaf's param_assign Rhs):

| source | 1 hop | 2 and 3 hops | base at 2+ hops | implementer's law |
|---|---|---|---|---|
| '0 | `'b0` BIN:0 sized at the formal | the same | `<W>'b0` at the hop's width | fixed, multi-bit first hop only |
| '0 through a one-bit hop | | `'b0` sized at the formal | `'b0` size 1 | not reached (gap) |
| 'x, 'z | `'bX` / `'bZ` size -1 | the same | `x` UINT:0 at the formal's width | not reached |
| '1 | all ones at the formal (int: 4294967295) | the same | all ones at the hop's width | not reached |
| sized, decimal, expression | the literal's own | equal on the base | | |

So the implementer's law is one member ('0 through a multi-bit hop) of one
rule: a chain of overridden hops ending at a written unbased unsized literal
reads as that literal written directly at the formal (Surelog stores each
actual's Value with no adjustSize; only the formal sizes it). Pass 755's
scalarFillHopDecompile755 holds the one-bit case's decompile at the hop
round trip. The rule is now stated once, at the block that encodes a direct
unbased unsized override (unbasedZeroFillOvDeclWidth15's): the actual is
walked down the chain and the block encodes the source literal
(§ ovFillChainAllForms827v). The implementer's arm and 755's arm are not
reached on a typed formal with the walk on; 755's arm still serves the
untyped formal and the declaration-default hop.

Coverage on the grid (default view, leaf values against golden): 99 cells
the base had wrong are right; 76 right before and after; 32 wrong after:
17 '1 cells (abstention), 10 untyped formals, the defparam, type-parameter,
interface-reject and array cells (other differences, values right on the
array).

Abstentions:
- '1 (gap): golden is the one-hop encoding too, but the block's all-ones arm
  reached through a hop drops the elaborated `vpiActual` of `W` in the
  formal's range in the elaborated view (b_hint_o1, b_hwide_o1, r_hint_o1_h2,
  r_hwide_o1_h2 went STRICT_EQUAL to CMP_FAIL on a build with '1 included):
  '1 abstains, the base's bytes.
- untyped formal (gap): golden size -1; the one-hop encoding of an untyped
  '0 is wrong on the base too (size 32).
- defparam on a hop (boundary of golden: INT:0), defparam on the formal (the
  law does not reach it: base bytes).
- a hop at its declaration default: a boundary for '0 (2'b0, pair a_z0_h2 /
  z0_hopdefault), a gap for 'x (golden still 'bX, x_hopdefault).
- a localparam hop: a boundary for '0 (2'b0, c_lphop_z0), a gap for 'x
  (x_lphop, golden 'bX, the base writes no constant there).
- a sized 2'bxx source: golden 2'bxx (boundary of "unbased unsized"); the
  base's `x` UINT:0 there is a residue (sx_h2).

### Law I

Grid cells/I: typedef kinds enum, struct, union, vector, packed array, a
typedef of a typedef; ranges over literals, a package parameter, an
expression of parameters, another package's parameter; readers: a cast in a
generate-for (1 and 3 iterations), a generate-if, a module-body assignment,
a process, a function, a localparam default. 154 cells x 2 views. The law
fires on enum and struct in the three generate readers (24 cells); 15 go
CMP_FAIL to STRICT_EQUAL, the 6 literal-range cells change bytes and stay
equal, the 3 cells over another package's parameter stay CMP_FAIL at the
package listing itself (a base residue, the copy moves as the others).
Union, vector, packed array and the typedef of a typedef do not reach
genCaPkgTdCastCopy724 or the law (union fails in every reader on the
base: a gap of pass 724's law, not of this one). No cell went equal to not
equal.

Sharing or owning: golden's per-cast copy owns its base-type ref_typespec
(full name `work@dut.u0.g[0].pk::e_t`, parent the copy). The base's copy
shares the definition listing's ref (`pk::pk::e_t`), the law's copy shares
the elaborated listing's (`work@sub.pk::e_t`): the same field differs from
golden before and after, `strictcmp --parent 3` gives the same three parent
differences on base and patched. That is the byte move of the four
pass-724 probe cases (pc/q04_gen_enum, es/e02_fnarg, es/e05_fnarg_otherpkg,
ls/l14_plain_enum_op) and of tools/probe/v11u724repro/landing/c02: a
residue of pass 724's shallow copy, untouched. The kind check
`elaborated listing has the same kind` is a type-safety guard of the copy
(the shallow copy casts to the listing's class); it held on every cell.

## 4. Objects by place

tools/probe/v11u828repro/bin/placed.py (golden, base, patched dumps) on 760
cell databases of the grids (F, F3, I; both views) and the 84 moved
neighbour databases: added past golden 0, removed where golden has 0.

## 5. Neighbours

Probe directories (tests and tools) of the passes whose laws stand at the
edited sites: 15, 28, 62, 73, 80, 134, 146, 176, 260, 304, 427, 503, 535,
552, 650, 685, 693, 724, 734, 748, 755, 836: 3348 cells, both views, base
against the verified binary. 6612 databases byte-identical; 84 differ, all
keep their verdict (80 STRICT_EQUAL, 4 CMP_FAIL / STRICT_NOTEQUAL); 74 of
them differ in bytes only (identical dumps), 10 at the ref_typespec full
name above. 22 cells x 2 are rejected by slang on both binaries with the
same message (multi-file cases). Right before and wrong after: 0. No
binary died.

## 6. Earlgrey_f49474bc (default mode, run.sh; census defcensus5)

| | base | verified |
|---|---|---|
| run | 13:56, 7.05 GB, rc 0 | 13:06, 6.88 GB, rc 0 |
| definitions EQUAL / STRICT / CMP | 385 / 106 / 236 | 385 / 106 / 236 |
| instances EQUAL / STRICT / CMP | 27055 / 2309 / 3627 | 27636 / 2508 / 2847 |

Items: 581 CMP to EQUAL, 199 CMP to STRICT, worse 0, equal before and not
after 0. Groups: F (prim_flop_en.sv:10:44) 483 to 0; I (prim_mubi_pkg.sv:22:23
129, aes_pkg.sv:312:21 81, lc_ctrl_pkg.sv:60:23 60) to 0. Object keys
(idlist23): golden-only 746861 and ours-only 184606 on both (the key listing
does not separate the moved objects).

## 7. The master's cells

y01: default CMP_FAIL before and after (818 dump lines both), elaborated
CMP_FAIL to STRICT_EQUAL (law I). y02: STRICT_EQUAL, byte-identical. y03:
CMP_FAIL, byte-identical (no unbased unsized chain). Nothing added past
golden by place.

## Cases

tests/probe/v11u827repro/cases: F (32, LAW ovFillChainAllForms827v, the '0
cells also ovFillHopUnsized827), I (10, genCaPkgCastCopyElabListing827), Q
(11, macroInstConnInRange836). Residues under tools/probe/v11u827repro/cases
F (13) and I (5).

## Gate

Prediction (written before the gate): `regressions=0` in the four stages;
movers only fresh probe cases of r11u827repro (15) and v11u827repro (53),
all EQUAL; no suite row converts; Earlgrey_f49474bc stays CMP_NOTEQUAL in
both modes with moved content; content moved in four probe cases of pass
724 and two uhdm2rtlil rows (law I), probe cases of pass 755 (d01, d16,
h10, h15, h21, h26, landing z01: bytes only).

Result (verified binary md5 54bd84098990, stages probe surelog uhdm2rtlil
svtests, exit 0): probe `regressions=0 conversions=0 changes=0
only-fresh=68 only-committed=0` (the 68 fresh cases all EQUAL: 15 of
r11u827repro, 53 of v11u827repro); surelog, uhdm2rtlil and svtests
`regressions=0 conversions=0 changes=0`. As predicted.

Content scan against the control sweep of the base (83 rows moved, 68 of
them the fresh cases):
- probe r11u724repro pc/q04_gen_enum, v11u724repro es/e02_fnarg,
  es/e05_fnarg_otherpkg, ls/l14_plain_enum_op: the copy's base ref full
  name (section 3, law I), still EQUAL.
- uhdm2rtlil ff_whole_array_reset_varselect_elem_write and
  genscope_enum_array_port, both modes: the same full name; dump distance
  to golden unchanged, still EQUAL.
- surelog Ibex, both modes: four struct_typespec copies of
  ibex_pkg::pmp_cfg_t (the casts of g_no_pmp_tieoffs.g_outputs[0..3]) end
  at 266:44 as golden's 110 copies do; the base ended them at 331:2 (golden
  writes 331:2 only on its 6 listings, the base on 10). Toward golden (law
  I), still CMP_NOTEQUAL at an earlier difference.
- uhdm2rtlil rp32_r5p_degu_soc_top, rp32_r5p_mouse_soc_top,
  rp32_soc_vfriendly (testflags): two parameter values `x` UINT:0 size 6
  become golden's `'bX` size -1 (law F, the 'x chain); 6 dump lines nearer
  golden each, nothing added past golden by place, still CMP_NOTEQUAL.
- surelog Earlgrey_f49474bc, both modes: moved content (section 6), still
  CMP_NOTEQUAL.
Not in the prediction: Ibex and the three rp32 rows (both toward golden).
The 755 cases moved bytes only (STRICT_EQUAL in the scan).

## Landing check (master, land-change 1a)

The verified patch applied on the head (the verifier's base plus pass
838, which edits other functions of `src/ExprEmit.cpp`; the merge was
clean, and the lines this pass adds to each source are exactly the
verifier's). The tree's build is the landing binary. Base binary: the
head's build.

- The pass's own 91 cells (68 gate cases and 23 evidence cells), each
  in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases, parse view: 40 were not equal on the
  base and read STRICT_EQUAL, 26 were equal and keep their bytes, 1 is
  equal with other bytes (`v11u827repro/cases/I/enum_lit_genca`: the
  full name of the base type reference of an enum copy, which no
  comparator reads: golden holds the name ours now writes once and the
  name it wrote before once). One gate case reads an include file and
  is no single-file cell: the gate reads it. Elaborated view: 9 reach
  STRICT_EQUAL, 31 move and stay not equal (19 nearer to golden by the
  dump, 12 at the same distance, none further). Evidence cells: 5 move
  and stay not equal (3 nearer, 2 at the same distance), 18 keep the
  base's bytes. No run of the landing binary dies.
- By reached keys, on 180 cell-views: 2 are nearer to golden than on
  the base, 178 at the same distance, none further: the pass changes
  values and bindings, not which objects stand. No cell-view counts a
  reached key above golden and the base.
- 214 held-out cells of earlier landings (212 with a golden in the
  elaborated view, as on the base): 212 keep the base's bytes in both
  views. One (fill defaults relayed through instances) is STRICT_EQUAL
  before and after with an identical dump (the database file differs).
  The other is `landing/z01` below.
- The three cells written for this pass before the implementer's
  report: `landing/z01` (a package's enum with a parameter-sized base
  and casts to it in generate blocks) reads STRICT_EQUAL in the
  elaborated view, where it was not equal. In the parse view it moves
  and stays not equal at the same distance: three base type references
  of the enum copies change their full name, by place nothing is added
  and nothing of golden's removed. `landing/z02` (a package's packed
  struct with parameter-sized members and casts) stays STRICT_EQUAL
  and `landing/z03` (package parameters derived from each other, hop
  chains into child instances) stays not equal, both with the base's
  bytes.
- Cells right before and wrong after: 0.

### The landing gate

One full gate on the build of the tree. It exits 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=68
  only-committed=0`. The 68 fresh cases are the pass's (15 of the
  implementer, 53 of the verifier), all EQUAL.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`, the csv byte-equal to the baseline.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`, the csv byte-equal to the baseline.
- downstream: `regressions=0`, every verdict as in the baseline.
- svtests: `regressions=0 conversions=0 changes=0`, the csv byte-equal
  to the baseline.

The content scan against the sweep of the base lists the 68 fresh cases
and 15 rows whose content moved, the rows the verifier's scan lists:

- Earlgrey_f49474bc in both modes: the open row the pass works on. The
  database of the gate's default mode is byte-equal to the one the
  verifier's census read, so the census above is the landing binary's.
- Ibex in both modes and the three `rp32_*` rows of uhdm2rtlil in the
  mode with the test's flags: open rows, toward golden (the verifier's
  reading by field).
- Four probe cases of pass 724 and the uhdm2rtlil rows
  `ff_whole_array_reset_varselect_elem_write` and
  `genscope_enum_array_port` in both modes: EQUAL before and after. What
  moves is the full name of the base type reference of an enum copy,
  which the comparison against golden does not reach.

This commit promotes the 68 fresh probe cases.
