# Pass 717, verifier (v11u717repro)

Verifier of r11u717repro on base 428a4b48b (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). I verified the implementer's tree in place and added
three fixes of my own, each switched (`R11V717_<NAME>_OFF`; `R11V717_OFF`
turns all three off).

Verdict per law:

| law (switch) | verdict |
|---|---|
| § tdCloneSysArgNoBind717 (`R11U717_TDCLONESYSARG_OFF`) | ACCEPT (pairs replaced) |
| § lawSCopySysArgClone717 (`R11U717_LAWSSYSARG_OFF`) | ACCEPT-WITH-FIX: § lawSCopySysArgName717v |
| § psBoundCallNameSpan717 (`R11U717_PSBOUNDCALL_OFF`) | ACCEPT (pairs replaced) |
| § hierSelCallBoundEmpty717 (`R11U717_HSCALLBND_OFF`) | ACCEPT (pairs replaced) |
| § gsBoundCallArgFolds717 (`R11U717_GSBNDCALLARG_OFF`) | ACCEPT-WITH-FIX: § gsBndCallArgTsParent717v |
| § unitExplicitImportTfListed717 (`R11U717_UNITEXPTF_OFF`) | ACCEPT (pairs replaced) |
| § evalLoopOuterIndexRuns717 (`R11U717_LOOPOUTERIDX_OFF`) | ACCEPT |
| § evalIfCondParamSelKeeps717 (`R11U717_IFPARAMSEL_OFF`) | ACCEPT |
| § pkgCallUintEnc717 (`R11U717_PKGCALLUINT_OFF`) | ACCEPT-WITH-FIX: § pkgCallUintLitSys717v |

Each verdict was measured in both modes (default and `--elabuhdm`). An
equality reading in this README is uhdm-cmp plus uhdm-strictcmp. Fields
the strict comparator does not reach (the fields of parentless objects,
the names of copied objects) were read in the object lists and the
order-free dump distance.

## The fixes

### § lawSCopySysArgName717v (`R11V717_LAWSARGNAME_OFF`, src/TypeEmit.cpp)

§ lawSCopySysArgClone717 gives a subroutine local of a package typedef its
own copy of the range, with the system call. In that copy it names the
call's argument by the typedef's qualified name, `pt::pt::cnt_t::LW`.
Golden names it `<typedef>.<parameter>`, `cnt_t.LW`: three copies in the
master's q02, the cells `A/a07 a08 a10 a12 a14`, and the implementer's
own `A/t03` and `M/m10`. Both comparators are blind to that name, so those
cells read STRICT_EQUAL while golden differs. The fix renames the copied
argument's references to `<bare typedef>.<name>`, and only when the source
name is qualified. Pair: `L/l01` (a local, so golden has two `cnt_t.LW`)
against `L/l07` (no local, so golden has one).

### § gsBndCallArgTsParent717v (`R11V717_GSFOLDTSPAR_OFF`, src/ExprEmit.cpp)

§ gsBoundCallArgFolds717 folds a module parameter into the argument of a
call in a generate-scope part-select bound. In doing so it wrote the fold
constant's declared `int_typespec` copy without a parent. Golden parents
that copy at the fold constant's `ref_typespec`. This showed as a new
parentless key, above both golden and the base, in the master's q01
(eight in default mode, four elaborated), in the C cells `g01-g13`, in
`P/g01`, in the implementer's `S/s15` (argument `SW+1`) and in the row
genscope_member_partsel_func_bound (`int_typespec 41:14 ^-`, three). The
fix sets the parent when the folded name is the argument of an
unqualified call: the name itself, or an operand under operators and
parentheses. A qualified call (`pk::iw(SW)`, S/s19) already wrote the
same unparented shape on the base; that case is an A line. Pair: `P/g01`
(the bound folds, so there is a copy) against `P/g03` (a bit-select index
keeps the reference, so there is no copy).

### § pkgCallUintLitSys717v (`R11V717_PKGLITSYS_OFF`, src/ParamEmit.cpp)

§ pkgCallUintEnc717 encoded every package call fold as UINT. On two shapes
that moved a fold away from golden:

- A body returning a sized literal (`return 32'd8`, R/b16). Golden
  writes `DEC:8` with vpiConstType 1. The base wrote INT, the
  implementer's binary UINT, and the order-free distance went from 44 to
  46.
- A body whose system call is not `$clog2` or `$bits` (`$countones`,
  R/b08). Golden keeps the sys_func_call; the law turned the base's INT:1
  into UINT:1.

The fix: the law abstains when the function body holds a system call other
than `$clog2` or `$bits`, or a sized integer literal. Those bytes are the
base's. Pair: `P/r05` (`return 8`, golden UINT, converted) against `P/r06`
(`return 32'd8`, base bytes).

## The master's items

Golden / base / patched below are the verified binary's numbers (patched =
`verified.bin`).

1. q03 (the evaluator folds): the parented `constant 0:0 ^cont_assign`
   counts (golden 8 / base 2 / patched 0) are an artifact of counting. The
   base's two were its wrong folds of `f_down(32'd4)` at line 70, where
   golden keeps the call. I read each call place in both instances, at
   genvars 0 and 1 and the literal:
   - The patched binary equals golden for f_down (keeps), f_never (folds
     0/1), f_inner (keeps), f_part (keeps), f_bare (keeps) and f_nest
     (folds 4/5).
   - f_member: golden keeps, and the base and patched both fold. This gap
     predates the pass.
   - Ours writes the gen-scope fold constants without a parent, on the
     base and patched alike.
2. q01:
   - The parentless `int_typespec 23:14` (eight default, four elaborated)
     were the gsBoundCallArgFolds717 copies. § gsBndCallArgTsParent717v
     parents them, and the key is gone.
   - The 14th `ref_typespec ^constant` is the base's: constant 27:35, the
     literal `4` argument of mx in the definition view.
   - The fold values are c0 = 8 and c1 = 16, both INT, as golden writes.
   - Residue (the base's): the hier_path `q[t].ar.addr[iw(SW) - 1:0]`
     with an element-select root keeps its rendered bound.
3. q02: the sixth `$clog2` copy is the copy lawSCopySysArgClone717 gives
   the `automatic cnt_t c` local. Golden has two such call copies as well,
   and patched now has two. The count stays above golden by one because of
   the base's extra `pt::cnt_t` copy, parented at module_inst. The real
   break was the copy's argument name (`pt::pt::cnt_t::LW`, golden
   `cnt_t.LW`), fixed by § lawSCopySysArgName717v: patched now writes four
   `cnt_t.LW`, as golden does.
4. q04 (the encoding law): patched matches golden for A, B, D, E, F (a
   negative value stays INT), G, H, J and K in both modes. C (size 8
   against 32) is the base's. I (a body calling the user function lg) is
   golden UINT and ours INT: the law's abstention, as on the base.
5. Keys golden and ours do not share on the three converting rows:
   - func_const_table_packed_elem_select: every unshared key is identical
     on the base.
   - genscope_member_partsel_func_bound: only the three `int_typespec
     41:14 ^-` were the pass's, and § gsBndCallArgTsParent717v parents
     them. The constant 52:61 parents and the struct_typespec ar_t parent
     are the base's.
   - func_const_eval_packed_param_bit: `constant 0:0 ^-` goes from base 6
     to patched 2, which equals golden.
6. The three probe conversions hold in both modes:
   r11u233verify N/n01 (default mode), r11u296repro RF/rf15_dim_slot and
   v11u236repro A/a17. I ran all 358 cases of r11u233verify, r11u296repro
   and v11u236repro (tests and tools) on the base and the verified binary,
   both modes. No case equal on the base was lost. Nine tools cells of
   r11u233verify (F f01 f02 f04 f05 f06 f17 f20 f23 f24) move and stay
   CMP_FAIL. Their order-free distance is equal or lower (f02 28 to 26,
   f24 47 to 43). The moves are an INT to UINT change on package
   parameters golden writes no value for.
7. enum_funcsized_member_replication: the order-free distance goes from
   124 to 120 in both modes; go/oo are unchanged (21/8). Field by field:
   DecLcStateWidth is INT:5 on the base and UINT:5 on patched and golden,
   at the package parameter, both module parameters and the four
   param_assign Rhs. Golden writes INT:5 at the two range 21:26 places;
   the base and patched both write UINT:5 there (the base's). The row
   stays open.
8. The B pairs: every pair whose cases differ in more than one property
   was replaced by a one-property pair (`tests/probe/v11u717repro/cases/P`,
   `L`). The coverage lines (instance counts: m01/m02, m10/t03, s01/s09,
   m05/m06, m07/r01, s06/m04, u12/m08) were dropped, as was the m09/s16
   B line, where golden folds on both sides; s16 is an A line already.
   Abstentions found by the verifier are A lines in this directory's
   CLAUSES; the r11u717repro CLAUSES name these replacements.
9. Switch identity, both modes, on every cell: my 132 grid cells, the
   implementer's 198, and the 358 item-6 cases (1376 cell-modes). In
   every cell:
   - all switches off (`R11U717_OFF` + `R11V717_OFF`) gives the base's
     bytes;
   - only mine off (`R11V717_OFF`) gives the implementer's bytes;
   - each of the 12 switches alone changes bytes only in cells where its
     own law traced (moves: PSBOUNDCALL 146, IFPARAMSEL 86, PKGCALLUINT 66,
     LOOPOUTERIDX 66, UNITEXPTF 64, GSBNDCALLARG 46, TDCLONESYSARG 34,
     GSFOLDTSPAR 29, LAWSSYSARG 24, LAWSARGNAME 24, HSCALLBND 24,
     PKGLITSYS 10);
   - every exit status is 0.

   Suite rows that can reach the laws: in Surelog tests, 11 explicit-import
   files, 24 call-in-select-bound files and 4 typedef-syscall-bound files;
   in uhdm2rtlil, 72, 229 and 9 files; in sv-tests, 0, 0 and 0. These are
   55 uhdm2rtlil rows plus the 6 named rows (58 distinct), and I ran them
   in both modes:
   - all off equals the base, and only mine off equals the implementer,
     on every row slang accepts (104);
   - the other 12 row-modes are the six SLANG_REJECT rows of the baseline;
   - the only rows that move are the four named ones.

## Residues (tools/probe/v11u717repro/cases)

- `P/r01`: the module's `assign o = P` read of an imported package fold
  keeps INT where golden copies the UINT fold. The parameter itself
  converts. This is the base's.
- `P/r03`: the import copy of an untyped package localparam stays INT on
  the parameter and in the definition view; only its elaborated Rhs moves
  to UINT. Golden is UINT on all of them. The package's own fold converts.
- `P/r04`: `f(21) + 1` is not a bare call. Golden folds UINT and the law
  abstains.
- `E/e03 e05 e08 e11 l05` (else-if, nested if, case, a wildcard-imported
  package parameter, while loop): golden keeps the call; ours folds, as
  the base does.
- `U/u06`: golden lists the imported subroutine before the module's own;
  ours lists it after.
- `L/l05`: law 18's operation copy keeps the qualified argument name (the
  base's; invisible to both comparators).
- `R/b08`, `R/b16`, `P/r07`: the abstentions of § pkgCallUintLitSys717v.
- `M/q01-q04`: the master's cells, with the residues listed under items
  1-4.

## Prediction of the gate's movers (written before the gate)

- uhdm2rtlil stage: func_const_table_packed_elem_select,
  genscope_member_partsel_func_bound and func_const_eval_packed_param_bit
  convert to EQUAL in both modes (default and testflags).
  enum_funcsized_member_replication moves bytes and stays open. No other
  row changes status.
- probe stage: r11u233verify/cases/N/n01, r11u296repro/cases/RF/rf15_dim_slot
  and v11u236repro/cases/A/a17 convert to EQUAL. The new cases of
  tests/probe/r11u717repro and tests/probe/v11u717repro are new rows, all
  EQUAL. No case leaves EQUAL.
- surelog stage: no row changes status (the content scan may list byte
  movers among the 39 reaching files).
- svtests stage: no row moves (no file reaches the laws).

## The gate and the content scan (measured on the verified binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` exit 0:

- probe: regressions=0 conversions=3 changes=0 only-fresh=208
  only-committed=0. The three conversions are the predicted ones, and all
  208 new cases (129 r11u717repro, 79 v11u717repro) are EQUAL.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=6 changes=0: the three predicted
  rows, each in both modes.
- svtests: regressions=0 conversions=0 changes=0.

Every mover is the one predicted.

The content scan against the control sweep of 428a4b48b moved 219 rows:

- the 208 new cases;
- the 3 probe conversions;
- the 8 row-modes of the four named uhdm2rtlil rows (three conversions
  and enum_funcsized_member_replication, item 7);
- 2 RAW_STRICT_EQUAL (r11u123canon t07_nested_struct_dag16 and the
  sv-tests tnoc row). Neither fires a 717 law (traced: none), and both are
  in the other passes' scans of the same week.

No other row's content moved, so the surelog files that can reach the laws
keep the control's bytes.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 714 to 716 and
718 (`src/law/LawState.h` merged by hand: every pass's block is
present), against that head's binary. Four held-out cells
(`landing/q01` to `q04`) and the 24 cases of the twelve clause
pairs, both modes; every run exits 0, every cell is legal for
both tools in both modes.

| cell | default: distance base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| q01 calls in part-select bounds, two imports, two instances | 846 to 636 (80 to 57; 131 to 124) | 2252 to 900 (299 to 97; 205 to 170) |
| q02 typedef bounds with a system call: formals, locals, a task | 147 to 132 (23 to 21; 21 to 22) | 151 to 144 (25 to 23; 19 to 20) |
| q03 loops over an outer index, parameter selects in conditions | 340 to 252 (49 to 43; 23 to 13) | 470 to 302 (57 to 41; 29 to 19) |
| q04 package folds over types and function bodies | 289 to 149 (18 to 18; 3 to 3) | 289 to 149 (18 to 18; 1 to 1) |

Named counts. q01: the reference under a constant reads 14 where
golden has 13 and the base 6 (8 elaborated): the fourteenth is the
base's, the reference of the literal argument at 27:35 (item 2 of
the verification). q02: the `$clog2` call under a range at 9:18
reads 6 where golden and the base have 5: the sixth is the law's
copy for the local of the typedef; golden holds two such copies
and so do we, golden's second stands under another key (item 3);
the objects beyond golden rise by that one. q03: the unlocated
constant under a continuous assignment reads 0 where golden has 8
and the base 2: by the right-hand sides golden holds 28 calls and
12 constants, the base 20 and 22, the landing binary 24 and 16;
the two constants the base had there were folds of calls golden
keeps in another form, and the four calls still folded are the
struct-member form named in the residues.

B pairs: the first case of every pair converts (STRICT_EQUAL in
both modes) or, for § pkgCallUintEnc717 and
§ pkgCallUintLitSys717v, is nearer and not equal (the residue of
the listing's order and a line number, as the clause tables say);
the second case keeps the base's bytes in every pair but
§ lawSCopySysArgName717v, where it converts in the default mode
(it is the name's control and holds the copy of the first law).
No new object key without a parent; no cell further from golden.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil func_const_table_packed_elem_select,
genscope_member_partsel_func_bound and
func_const_eval_packed_param_bit convert (default and testflags);
three old probe cases convert (r11u233verify N/n01, r11u296repro
RF/rf15_dim_slot, v11u236repro A/a17: the end column of a call in
a part-select bound); 208 new probe cases, all EQUAL; Surelog, the
downstream stage and sv-tests: no mover. Content scan against the
sweep of the previous head: the three rows and the three probe
cases, the new cases, the open row
enum_funcsized_member_replication in both modes (the encoding of
its fold, nearer to golden, still not equal) and the sv-tests
tnoc database, whose bytes differ and which reads strictly equal
to the previous head's: its dump differs first in the path of the
sweep's own work directory (the generated `builtin.sv`), which is
the harness's and not the exporter's.
