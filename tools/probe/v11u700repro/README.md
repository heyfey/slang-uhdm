# v11u700repro: verifier of pass 700

Verdict: **ACCEPT-WITH-FIX** (five laws ACCEPT, one ACCEPT-WITH-FIX, one
fix added to a second law's copy step). Base d0896cfa3 (Surelog and UHDM
v1.96, uhdm2rtlil v0.71.4), worked in place in the implementer's worktree.

Direction everywhere: golden = Surelog (LHS), ours = RHS. Numbers are
golden / base / patched unless said otherwise. "Both modes" = default and
`--elabuhdm` (`-elabuhdm` for Surelog).

## Verdict per law

| Law | Verdict |
|---|---|
| § genFnGenLocalParamRef700 | ACCEPT-WITH-FIX: too wide; narrowed and widened by § genFnParentScopeFolds700v (below) |
| § genVecTypedefListed700 | ACCEPT-WITH-FIX: a genvar bound of the local's copy, § genVecTdBareNameBound700v |
| § genFnLocalTdBoundKeepsRef700 | ACCEPT |
| § loopCaLhsVarSelIdxFold700 | ACCEPT |
| § genLpVarSelIdxOpFold700 | ACCEPT |
| § spDottedCastBinKeepsOp700 | ACCEPT |

## The fixes

### § genFnParentScopeFolds700v (`R11V700_GENFNPARENT_OFF`, ExprEmit.cpp)

The master's cell k02 showed § genFnGenLocalParamRef700 keeping `ref_obj N`
at 24:24 where golden folds. The law's predicate was "the parameter is
declared in any generate block". Golden's rule, measured on the grids A1
and A2 (pairs below, every pair two cases that differ in the one property):
in a function or task of a generate block, a parameter read **folds exactly
when it is declared in the immediate parent scope of the function's block**
(generate arrays skipped): the parent generate block, or the module when
the block stands in the module. The function's own block and every scope
two or more levels out keep the reference; a genvar keeps the reference at
every level.

| Cell | read | declared | golden | base | implementer | verified |
|---|---|---|---|---|---|---|
| A1/a02 | K | own block | ref | const | ref | ref (EQUAL) |
| A1/a01 | N | parent block | const | const | **ref** | const |
| A2/b03 | N | two out | ref | const | ref | ref (EQUAL) |
| A2/b03b | K | parent block | const | const | **ref** | const |
| A2/b05b | K | two out (4 deep) | ref | const | ref | ref (EQUAL) |
| A2/b05c | L | parent block | const | const | **ref** | const |
| A1/a05 | genvar k | parent (loop) | ref | const | ref | ref (EQUAL) |
| A1/a06 | S | parent (loop) | const | const | **ref** | const |
| A2/b06 | genvar k | two out | ref | const | ref | ref (EQUAL) |
| A2/b07b, b07c, b07d | k / S / R | loop in loop | ref / const / ref | const | ref / **ref** / ref | ref / const / ref |
| A1/a08 | N (task) | parent block | const | const | **ref** | const |
| A1/a09 | N, h never called | parent block | const | const | **ref** | const |
| A2/b04 | W module param | grandparent (module) | ref | const | const | ref (EQUAL) |
| A2/b04c | W module param | parent (module) | const | const | const | const |
| A2/b01, b02, b05d | W, ML | module, 3-4 levels | ref | const | const | ref (EQUAL) |

So the implementer's law wrote a reference golden does not write on every
"parent block" row (11 cells), and missed golden's reference for a module
parameter of a nested block (5 cells, the base's gap). The fix keeps the
reference unless the parameter is declared in the immediate parent scope
(the narrowing, under `R11V700_GENFNPARENT_OFF`) and keeps it for a module
parameter of a nested block (the widening, `R11V700_GENFNMODP_OFF`, under
the same switch and under `R11U700_GENFNLOCALP_OFF`).

k02 (the master's cell), golden / base / implementer / verified:
`ref_obj 'N' 24:24` 0 / 0 / 1 / 0, `constant 24:24` 1 / 1 / 0 / 1 (both
modes); idnew 1 to 0; golden objects missing 73 / 70 / 68 (default), 83 /
70 / 68 (elab); ours beyond golden 35 / 8 / 8 (default), 39 / 13 / 12
(elab). `ref_typespec ^constant` 20 / 25 / 13 / 14: golden's six above
ours are the constants of the second, unparented `param_assign` golden
writes for every generate-block localparam (K, M, N, S x3: spans `8:24-25`
beside the folded `8:24-29`), which ours never writes, base or patched (the
fold side's residue below). The base's five too many were the folds of the
reference sites.

### § genVecTdBareNameBound700v (`R11V700_TDBARENAME_OFF`, ModuleEmit.cpp)

§ genVecTypedefListed700 builds a local's copy of a ranged generate-block
typedef with its computed bounds folded bare. A bound that is a bare genvar
name (`typedef logic [k:0] t_t;` in a loop) was written as a located
constant parented at the range, where golden writes a bare constant (no
location, no parent): six objects (`constant 3:20 ^range`) neither golden
nor the base has in D/q10 (implementer's residue r_genvar_bound). The fix
un-locates and un-parents that bound: D/q10 reads STRICT_EQUAL in both
modes; the literal bound of D/q3 stays as written (equal). A bare
PARAMETER bound (D/q11, `[W:0]`) is the residue: golden binds the
parameter's own declaration constant (`1:32`) there; ours keeps the
implementer's located copy (golden objects missing 0, six constants of ours
golden writes elsewhere). Making the copy abstain there was measured and is
worse (the base path then moves the listing object itself: 24 golden
objects lost, six new keys).

## The master's eight items

1. **k02**: see the first fix. Rule: immediate parent scope folds; own
   block, two or more out, and genvars keep the reference; tasks and
   functions alike (a08); called or not (a09); operand position does not
   matter (a11 first operand, a12 bare return).
2. **The index folds** (grid B, both modes). k03: golden 2022 objects,
   golden's missing 593 / 369 / 369 (default), 785 / 369 / 369 (elab); ours
   beyond golden 106 / 10 / 10. The 369 by construct: 160 at line 10 (golden
   writes a second, unparented copy of each of the 16 `top_loop`
   continuous assignments with its var_select and folded constants; base
   the same), 124 `int_typespec ^ref_typespec` (golden gives each folded
   constant's ref_typespec its own int_typespec copy, ours points at the
   shared one; neither comparator reaches it), 67 `ref_typespec` at 0:0,
   10 at line 19 (the indexed part-select `r[N*j +: N]` in the loop of `g`:
   golden folds N, ours keeps `ref_obj N`, base the same: a gap of no law
   of this pass), 8 of the package parameter. Ours beyond golden: those 10
   `ref_obj N`. Pairs: B/c01 (loop LHS var_select, law fires, EQUAL) against
   c02 (RHS), c03/c03b (generate-if), c04/c04b (module scope), c05
   (bit-select), c06 (indexed part-select), c07 (part-select), c08 (RHS
   indexed part-select): all EQUAL on the base and untouched. One hop
   against own block against two hops: d01 / d03 / d02 (and d04 the outer
   block a loop, d05/d06 the RHS): golden folds one hop only, keeps the
   reference in its own block and two hops out; all EQUAL on the verified
   binary. That is the same depth rule as item 1. Two instances, one
   overridden: k03 line 16 has no golden object missing. The folded
   constant field by field: STRICT_EQUAL on c01, d01, d04, d06, e01 (value,
   INT/UINT, size, typespec, span, name `work@top.g.h[0].m`). Package
   parameter: golden folds `p::K` with a span ending at column 21 where the
   token ends at 22 (a Surelog quirk of the scoped name, a gap not a
   boundary; base and patched keep `ref_obj p::K`). Passes 696/697: 696
   names a hier_path component's index, 697 binds a block VARIABLE in a
   select index; these laws fold a PARAMETER inside a var_select index. B/e01
   puts a block variable and an enclosing-block localparam in one index in
   a child instance: STRICT_EQUAL both modes (e02 the variable alone, equal
   on base). No shape is claimed by two laws with different answers.
3. **§ spDottedCastBinKeepsOp700** acts only inside law 109's deferred
   rebuild of a struct parameter's elaborated PATTERN VALUE, on a cast
   `Cfg.M'(<integer literal>)` whose `Cfg` is a struct parameter valued by
   a BIN constant (case C) or a bailed struct_var (case B). k04 has no such
   value (its casts sit in a localparam of a vector type, a function body, a
   continuous assignment, an always_comb and a top-level package-qualified
   cast), so the law is not reached there: base bytes in both modes, as
   the master measured. Width grid C (default mode): widths 2, 3, 4, 8, 16,
   64 and the second member at widths 3 and 16 all STRICT_EQUAL; no
   database of the grid (both modes) holds a vpiSize of four digits or
   more (the base wrote such sizes at widths 8, 16, 64 and under two
   instances). The elaborated view keeps the base's `actual` difference
   (STRICT_NOTEQUAL actual on base where it compared). An OR of two casts
   without a shift (e_lit_plain, e_lit_sized, e_lit_unsized_based,
   e_lit_fill, e_lit_hex): the base folds the whole member value to a
   constant and the law is not reached (golden keeps the casts): a gap. Two
   instances (C/e_two_inst, the implementer's sc10): the one key above
   golden's and the base's count (`ref_typespec ^operation` 6 / 3 / 7) is
   the base's own ref_typespec on u1's pattern operation (present at the
   same place in the base dump); the law adds golden's six cast typespecs
   beside it. Older probe conversions: r11u109 f1/c01_x64, r11u180 S/s01,
   r11u195 S/s01 convert in the gate (below).
4. **§ genVecTypedefListed700** (grid D: a generate-for of three in two
   instances, W 8 and 4, both modes): the ranged local binds a copy (q1,
   q7 `bit`, q9 two variables), the scalar local the listing (q2), a
   literal bound stays (q3), a net binds the listing (q5), an unpacked
   element is the elaborated copy (q6), a computed genvar bound folds bare
   (q12): all STRICT_EQUAL, no golden object lost against the base, no new
   object beyond golden. q4 (initialized local) and its inline twin q4b keep
   the base's fill-literal size (-1 against 8); q8 (signed) keeps the base's
   vpiSigned on the variable. k01: golden's missing 552 / 182 (default), 537
   / 187 (elab); nothing the base had is lost, nothing new beyond golden.
   The 182: 121 of the packed 2-D typedef `half2_t` (not listed: the
   packed-array abstention), 30 of the second, aliased `word_t` listing
   golden writes per gen_scope for `alias_t` (the alias abstention), 15 of
   golden's unparented duplicate continuous assignments of the cast line,
   16 ref_typespecs. The step in uhdm_main.cpp only sets the parent of each
   listing object back to the gen_scope the emitter listed it in (no object
   created, none erased); later uses of the shared object (a net binding
   the listing, the definition view's declaration) set its parent while the
   design is still being emitted, so the emitter has no last word in place.
   Golden's parent is that gen_scope (q5, gt08 equal).
5. **§ genFnLocalTdBoundKeepsRef700**: gf03 against the exact module twin
   F/f02 (the same text without the generate block; equal on base and
   patched, the law does not fire) is the boundary; gf03 against gf04
   (inline-typed local) the other. A generate-for of three (F/f03) converts.
   The task local is not a gap: the law fires there (22 to 6 diff lines,
   ours beyond golden 6 to 3); what is left is golden's `func_call` for
   `always_comb tk(..)` (a base cause). The initialized local and the
   unpacked array local are gaps: golden keeps the typedef's bound
   references there too, the law does not reach. F/f08 (two instances)
   moves nearer (go 23 to 22, beyond 4 to 1) and keeps the base's
   return-variable location of the second instance.
6. **Converted rows by object identity** (verified binary, both modes,
   golden from the cache, base from the control sweep):
   genscope_func_typedef_multirange: golden 2481 objects, missing 437 / 134,
   ours beyond golden 135 / 0; genscope_func_stream_slice_param: 461 / 134,
   137 / 0; StructParamPatternInitCast: 53 / 25, 26 / 22. The genscope
   rows' 134 are golden's objects only (none of ours, no parent of ours):
   128 `int_typespec` copies golden parents at each folded constant's
   ref_typespec, and the 6 objects of golden's second, unparented
   param_assign of the generate localparam `NumSboxes`.
   StructParamFuncBodyFieldCompare (open): CMP_FAIL both modes, golden's
   missing 31 / 15, ours beyond 33 / 29.
7. **The gate**: below.
8. **Next divergence of StructParamFuncBodyFieldCompare** (for the next
   pass, not taken): the `|` operation of member M_SW: golden vpiSize 64;
   the `Cfg.XLEN` constant beside it is the package's `unsigned'(64)`
   value with an int_typespec; ours parents it at a `$unsigned`
   sys_func_call and writes no typespec. The constant's typespec and parent
   come from the package parameter's elaborated value (a cast over a
   function call), not from a cast law of this pass.

## Switch-off identity

Every case of the pass and of this verifier (184 case directories, both
modes, 368 cells): `R11U700_OFF=1` on the verified binary equals the
pristine binary byte for byte (368/368); the six implementer switches set
together equal it too (368/368); `R11V700_OFF=1` equals the implementer's
binary (368/368); `R11V700_GENFNPARENT_OFF` with `R11V700_TDBARENAME_OFF`
equal it too (368/368).

## Grid axes and what they share

Axes varied: the declaring scope of the parameter (own block, parent block,
two and three levels out, module), the block kind (generate-if, generate-for
of three, loop in loop, if in loop, loop in if), genvar against localparam
against module parameter and localparam, function against task, called
against uncalled, operand position, the index construct (var_select,
bit-select, indexed part-select, part-select), left against right side,
module scope, one and two instances (one overridden), cast widths 2 to 64,
first and second member, literal forms (plain, sized, unsized based, fill,
hex), typedef forms (ranged, scalar, `bit`, signed, literal bound, genvar
bound, computed genvar bound, bare parameter bound), declarations (variable,
net, initialized, unpacked array, two variables). Shared by every cell of a
grid and not varied: the parameter type is `int` everywhere (A, B); every
function returns a vector type (A); the generate-if condition is always
true (A, B, D).

## Residues (ranked by how often the corpus shows them)

1. The fold side of item 1 (A1/a01, a10, A2/b04c): golden writes the
   folded constant as INT (const type 7), ours UINT (9); golden lists a
   second, unparented param_assign per generate-block localparam.
2. k03 line 19: an indexed part-select `r[N*j +: N]` in a loop of a block
   whose localparam is N: golden folds, ours keeps the reference (base).
3. A package parameter in a var_select index (golden folds at a span one
   column short).
4. D/q11: a bare parameter bound of a generate-block typedef.
5. C/e_lit_*: an OR of casts without a shift (the base folds the member).
6. F: initialized and array locals of § genFnLocalTdBoundKeepsRef700.
7. A1/a08b (`always_comb t(..)` is golden's func_call), A1/a12b (golden
   folds a call of a function returning a bare localparam).

## Cases

Equal in both modes (51): tests/probe/v11u700repro/cases/{A1,A2,B,D,F}.
Residues (42): tools/probe/v11u700repro/cases/{A1,A2,C,D,F,K} (K: the
master's four cells, copied).

## The gate (verified binary, md5 7bf926b7e0e053f86f3405dd4a77b659)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit status 0.

- probe: `regressions=0 conversions=3 changes=0 only-fresh=101
  only-committed=0`; conversions r11u109repro/grid/f1/c01_x64,
  r11u180repro/cases/S/s01, r11u195repro/cases/S/s01 (NOT_EQUAL to EQUAL);
  the 101 fresh cases (50 of the implementer, 51 of the verifier) all EQUAL
  and strictly equal.
- surelog: `regressions=0 conversions=2 changes=0`; StructParamPatternInitCast
  default and testflags.
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`;
  genscope_func_typedef_multirange and genscope_func_stream_slice_param,
  default and testflags.
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL 1791 of 2346).

Movers against the prediction above: identical, row by row.

## Content scan against the control sweep of d0896cfa3

57300 pairs differ in bytes; 56978 STRICT_EQUAL, 1 RAW_STRICT_EQUAL; 101
ONLY_SWEEP (the new probe cases); 220 moved pairs:

| Rows | Pairs | Reading |
|---|---|---|
| the three probe conversions, the three suite conversions | 3 + 6 | gate conversions |
| r11u109repro/grid/f1 b01, b02, b03, b04, c05 (open) | 5 | toward golden: golden's objects missing 23/23/27/23/30 to 15/15/15/15/23, ours beyond 31/31/32/30/24 to 29/29/29/28/23, no new key; order-free distance 164/164/179/155/195 to 158/158/160/151/178 |
| StructParamFuncBodyFieldCompare (open), both modes | 2 | toward golden: missing 31 to 15, beyond 33 to 29 |
| Tnoc (open), both modes; sv-tests generated/tnoc (open) | 3 | toward golden: `tbcm_onehot`'s generate-block function reads its own block's localparam HALF_WIDTH; golden's `ref_obj HALF_WIDTH` at four sites x 132 instances now written; ours beyond golden 340061 to 339138, no new key; the 663 objects of the base that matched golden keys there were the base's wrong folds (constants and their ref_typespecs), matching other golden objects by key only |
| ibex rows (17 x 2), prim_lfsr_perm x 2, SimpleUVM, MiniAmiq, SeqDriver x 2 each, Scoreboard, ApbSlave x 2, 156 sv-tests rows | 201 | path noise: the pristine binary run in this worktree on each row's command line is STRICT_EQUAL (`--canon-fullname 2`) to the gate's database, every one |

uhdm2rtlil rows whose bytes moved while the verdict stayed open: none
besides the path-noise rows (the two genscope rows converted).

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 696 to 699, built
in the main tree, against the binary of that head. Four held-out
cells (`landing/`) and the sixteen cases of the eight clause pairs,
default and `-elabuhdm`: every run exits 0, no cell is further from
golden than the base by order-free distance, none holds more of
golden's objects missing or more objects beyond golden, no key
stands above golden's and the base's count and the object lists
flag nothing. Distance of the dumps to golden (base to patched;
golden's objects missing, base to patched), default mode:

| cell | distance | verdict |
|---|---|---|
| k01 vector, scalar, two-dimensional, alias and `bit` typedefs in a generate-for of two and three under two instances; a variable, a net, initialized variables, a function of the block, a nested generate-if | 3587 to 1164 (552 to 182) | CMP_FAIL |
| k02 functions and a task in a generate-if and a generate-for; parameters of the own block, the enclosing block, the module and a package; a genvar | 432 to 414 (73 to 68) | CMP_FAIL |
| k03 index arithmetic with module, block and package parameters on both sides, indexed part-selects, a procedural loop; two instances, one overridden | 3577 to 2009 (593 to 369) | CMP_FAIL |
| k04 casts sized by a member of a struct parameter at a pattern default, a function-valued and a local override | 282 to 282 (the law abstains: base's bytes) | CMP_FAIL |

Named: k02 and the second cases of the two function-parameter
pairs hold one or more `ref_typespec` under a constant fewer than
the base (k02 20 / 25 / 14): the base folded at sites where golden
keeps the reference, and golden's remaining ones belong to the
second, unparented param_assign of each generate-block localparam,
which ours does not write before or after (the verifier's item 1).
The elaborated view of the cast pair's first case reads
STRICT_NOTEQUAL by the base's `actual` difference, on the
verifier's binary as well. The clause pairs read as the laws
state.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil genscope_func_typedef_multirange and
genscope_func_stream_slice_param convert (default and testflags);
their downstream verdicts move from DIVERGENT to IDENTICAL; Surelog
StructParamPatternInitCast converts (default and testflags); three
older probe cases convert through the cast law (r11u109repro
grid/f1/c01_x64, r11u180repro S/s01, r11u195repro S/s01); 101 new
probe cases, all EQUAL; sv-tests: no mover. Content scan against
the sweep of the previous head: these rows and cases, and the open
rows the verifier names as moving toward golden
(StructParamFuncBodyFieldCompare, Tnoc in the Surelog suite and in
sv-tests, r11u109repro grid/f1 b01 to b04 and c05); every other
database is identical.
