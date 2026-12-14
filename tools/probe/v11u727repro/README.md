# Pass 727 verifier (v11u727repro)

Verifier of r11u727repro. Base e13c3ad63 (slang v12.2, Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4), in the implementer's worktree with the implementer's
patch applied. Both modes for every cell (default, and `-elabuhdm` /
`--elabuhdm`); probe cases are judged in default mode. Equality is judged
with collection on.

## Verdict per law

| Law | Verdict | Fixes (switch) |
|---|---|---|
| § caBitTableCallRunLastSel727 | ACCEPT-WITH-FIX | § runWriteForm727v (R11V727_RUNWRITEFORM_OFF), § runValueForms727v (R11V727_RUNVALUE_OFF), § runForContinue727v (R11V727_RUNFORCONT_OFF) |
| § defParamArgFormalTs727 | ACCEPT-WITH-FIX | § defParamArgConstSelLastRead727v (R11V727_PARGTSREAD_OFF), § defParamArgTypedefFormal727v (R11V727_PARGTSTYPEDEF_OFF) |
| § genPatSizeCastFolds727 | ACCEPT-WITH-FIX | § genPatCastWideLiteral727v (R11V727_CASTWIDELIT_OFF), § genPatCastNoParent727v (R11V727_CASTNOPARENT_OFF) |

Both target rows (uhdm2rtlil packed_func_formal_elem_width and
struct_array_elem_pattern_assign) get the implementer's bytes from the
verified binary, default and elab command lines; the gate below reads them.

## Reproduced

- The implementer's grid (145 cells: 96 under tools/, 49 under tests/), both
  modes, on the implementer's binary and on the verified one: all 49 tests/
  cases STRICT_EQUAL in default mode (c25_scalar_struct_lhs stays CMP_FAIL in
  elab mode on both binaries, a base difference). The verified binary gives
  the implementer's verdict on every one of the 145 cells in both modes.
- `R11U727_OFF=1` on the verified binary: the base's bytes on all 335 cells
  (implementer's 145, mine 190) x 2 modes. `R11V727_OFF=1`: the
  implementer's bytes on the same 670 runs.
- Each switch alone (the implementer's three, my seven): 670 runs each; every
  switch changes bytes only on the cells of its clause (RUNWRITEFORM 6
  cells, RUNVALUE 13, PARGTSREAD 3, PARGTSTYPEDEF 3, CASTNOPARENT 1 in elab,
  CASTWIDELIT 2, RUNFORCONT r16 only), exit 0 everywhere.
- Neighbours: 2850 probe cells of the passes 108 to 722 with their
  verifiers, both modes, verified binary against the base: 7 cells move per
  mode, the implementer's 7 (r11u579 B b19, r11u717 G g01/g03/g05, v11u579 C
  c01/c15/c19), all toward golden; 16 cells per mode are slang errors on
  both binaries (rc 3).
- Object lists (idlist, idnew, unreached, reached beyond golden) over 687
  cell databases (every grid, both modes, the neighbour movers): no FLAG.
  The implementer's binary had one (r11u717 g05 elab, 4 constants at 6:43
  parented by the operation where golden has none); fixed by
  § genPatCastNoParent727v.

## Master items

| cell | mode | objects golden/base/verified | beyond golden base→verified | golden's missing base→verified |
|---|---|---|---|---|
| f01 table builder forms | default | 1467/1402/1402 | 17→17 | 82→82 |
| f01 | elab | 1989/1961/1961 | 54→54 | 82→82 |
| f03 generate pattern casts | default | 2458/2722/2460 | 484→156 | 220→154 |
| f03 | elab | 2942/3220/2974 | 490→186 | 212→154 |
| f04 instances and overrides | default | 1524/1612/1528 | 152→53 | 64→49 |
| f04 | elab | 2486/2583/2499 | 161→62 | 64→49 |

- f01: the run law does not fire: every reader is `o[k] = T[i]`, a select
  on the left, which caBitTableCallWordFold579 leaves alone (a gap of 579).
  Golden folds TE (early return), TW (whole last), T33 and TS, and keeps
  TF, TC, TP, TN. TS[0] is 0 in golden where the LRM gives 8'hFD (the
  negative-value bug below).
- f02 (item 4): Surelog dies on it. The minimal source
  (cases/K/k12_same_idx_sum) is a module function whose packed formal is
  bound to a parameter, with
  `list = '0; for (int i = 0; i < 3; ++i) list[i] = sub[i] + list[i];`:
  Surelog runs past 60 s; k10 and k11 (`list[i] = sub[i-1] + list[i-1]`)
  end in `std::bad_alloc` at 4 GB. One iteration (k19), a literal actual
  (k18), the formal plus a literal (k16) and straight-line code (k13) end.
  Ours exits 0 in under 0.4 s in both modes on all K cells, f02 and r16.
  The run law abstains there (the parameter read); law 2 fires and matches
  golden on every K cell that has a golden, except k2 (typedef formal,
  fixed: abstains).
- f04 (item 5): golden folds the `SUB[i]` reads of instance a, c and gi[*].d
  and keeps them for b; golden's decision follows the first instance in
  depth-first declaration order (cases/I i06/i07: names do not matter;
  i09/i10: hierarchy does). The law abstains for the module because some
  instance overrides, so f04's SUB/OFF reads stay as the base wrote them; the
  gain in f04 is the cast law (30:37 `4'(k + 2)` folds to golden's 15 UINT
  constants, the 16 operations go).
- MultiDimParamFuncCall (item 6), by field: the patch folds SUB[0..2] to
  golden's 2, 3, 0 and binds SUB's definition typespec to gol's formal (16:44,
  golden's); OFF stays a bit_select as in golden; NEXT UINT:2 unchanged; both
  select the g_sub1_is_3 arm. Objects beyond golden 11→2 (default), 14→2
  (elab); golden's missing 12→3, 19→10. No key beyond golden and base. What
  remains: constant 28:42 parented by the func_call where golden has the
  param_assign; the logic_typespec 39:5 parent; the ref_typespec of the
  func_call `gsl`; in elab the contents of g_sub1_is_3. The verified binary
  writes the implementer's bytes on the row.

## Attack grid (scratch cells, copied under cases/)

Axes: loop kinds (for, while, do-while, repeat, foreach, while(1)+break,
continue, nested, two loop variables), statements (if/else-if, case, early
return, recursion, local declarations), the write form of the last write
(element, part select, indexed part select, bit of element, compound,
increment, whole, concatenation left side), the value form (literal bases,
x and z, unbased, negative by subtraction, negation, `$signed`, cast,
string, `$clog2`, widths 8/16/33/64/65/128), bound forms (literal, module
parameter, package parameter, formal, system function), instances and
overrides (order, depth, names, same value, unrelated parameter), law 2's
consumer reads (order, swapped reads, variable/parameter/genvar index,
typedef formal, interface function, 3-D), law 3's widths (1 to 128,
positive and negative) and 20 operators.

What the template fixes in every run-law cell and the cell that flips it:
the module is `dut` (cases/I: two modules, same function names i11); one
function (s19, s29 nested, r29 recursion); `bit` element (s31 logic + x);
packed 2-D return of 16-bit words (t05/t06/t10 65 and 128 bits, r26 8 bits);
the reader an `assign` (the implementer's m06 generate, m07 elaboration).

| grid | cells | default: base→verified | elab |
|---|---|---|---|
| A (body/value forms) | 61 | 20 converted, 13 equal before and after, 28 not equal (gaps and Surelog bugs) | same |
| S (statements, bounds) | 30 | 20 converted, 5 equal, 5 not equal | same |
| Q (whole-then-select) | 5 | 4 converted, 1 equal | same |
| I (instances) | 13 | 2 converted, 2 equal, 9 not equal (all abstained; i13 moves toward golden) | same |
| B (law 2 consumers) | 24 | all CMP_FAIL on base differences; judged on the typespec binding | same |
| C (law 3 widths, operators) | 40 | 34 converted, 6 not equal (abstained or toward golden) | same |
| K (f02 reductions) | 17 | 13 with golden, judged on the binding; 4 without golden | same |
| T, F | 2, 3 | 2 converted; F as above | same |

No cell is right on the base and wrong on the verified binary. Coverage
(grids A, S, Q, I, T, default): golden folds a reader in 92 cells; the
verified binary writes golden's fold at every such reader in 58 (the rest
are the gaps and Surelog bugs below).

## Breaks found and fixed

- § runWriteForm727v (ModuleEmit.cpp, R11V727_RUNWRITEFORM_OFF): the run
  abstains when the executed write's left side is a select of a select, a
  part select, a compound assignment to a select, or not a named variable.
  Golden: s05 `l[2][7:0] = ...` keeps where s05b `l[2] = ...` folds; s07 an
  indexed part select keeps; s10 bit of element folds to BIN:1 of size 16;
  s01 `l[1] += 3` folds T[0] = 3 (r17 14,0,0); r32 concatenation left side
  folds wrong halves; r05 part select last keeps. The implementer's binary
  folded each to the LRM value.
- § runValueForms727v (ModuleEmit.cpp, R11V727_RUNVALUE_OFF): golden stores
  0 for a negative result of a subtraction, negation or `$signed` outside a
  cast (t02 `-16'd3`, t03 `16'd0 - 16'd3`, t20, t21 `n - 10`, t22, t24, t26
  `$signed(16'hFFFD)`, t01 signed literal); a cast wraps first (t18
  `16'(-3)` and t11 `16'(-n)` fold FFFD/FFFC). An x or z literal written
  keeps the call (t09, t17; t19 not executed folds; t12 zero folds). An
  element needing more than 64 bits keeps it (t05, t06; t10 small 65-bit
  folds). The implementer's binary folded the LRM values on t01-t03,
  t05, t06, t09, t17, t20-t22, t24, t26. The run now abstains on each;
  t23 `(16'd2 - 16'd3) + 16'd4` is a gap (golden folds 3).
- § runForContinue727v (ModuleEmit.cpp, R11V727_RUNFORCONT_OFF): a
  `continue` in a for loop of the builder: Surelog does not finish (r16,
  6 GB), so no golden; the run abstains.
- § defParamArgConstSelLastRead727v (UhdmExporter.cpp,
  R11V727_PARGTSREAD_OFF): golden binds by the consumer read by the LAST
  continuous assignment (x01/x02/x19/x20: swapping the two reads swaps the
  formal), not the last declared consumer; a variable index (x15) leaves the
  own typespec while a parameter (x21), a parameter expression (x23) and a
  genvar (x22) rebind.
- § defParamArgTypedefFormal727v (UhdmExporter.cpp,
  R11V727_PARGTSTYPEDEF_OFF): with a typedef formal golden binds a copy of
  the typedef's typespec at the formal (4:40); the law bound the typedef's
  declaration (2:11). It abstains (x05, x06, K k2); an anonymous formal
  (x24) rebinds as golden.
- § genPatCastWideLiteral727v (ExprEmit.cpp, R11V727_CASTWIDELIT_OFF): a
  literal wider than 64 bits in the operand keeps the operation (p_lit65,
  op_big65u; p_lit64 folds).
- § genPatCastNoParent727v (ExprEmit.cpp, LawState.h, uhdm_main.cpp,
  R11V727_CASTNOPARENT_OFF): in elab mode the UHDM elaborator's clone gives
  the folded constant the operation as parent; golden's has none (c25, c26,
  r11u717 g05). The constants the law makes are recorded and their parent
  is cleared after the elaborator, before the save. Nothing is erased.

## Residues (ranked by suite rows touched)

1. Run law gaps where golden folds: case (r03, r38), do-while (r14), repeat
   (r19), loops past the step bound (r28), whole-write-last of a decimal,
   binary or concatenation value (r07, r08, r10; only the hex literal r09
   keeps in golden), overridden instances (i01, i02, i04, i06, i07, i08,
   i10, i12), the 579 reader with a select left side (f01), t23.
2. Base differences of 579 that this pass does not touch: r12 nested
   parameter, r21/r35 negative values, r24/r25 65/128-bit, r06
   part-then-element, s31.
3. Law 2: b09 (call under an operator), x06, x18 (interface function).
4. Law 3: `3'(LP)`, `W'(j)`, `signed'(4'(i))`, `pk::idx_t'(i)`, `$clog2`;
   negative widths 65/128 (Surelog bug below).
5. f03's first remaining causes: unlocated ref_typespec/logic_typespec
   copies (62), per-iteration localparam LP (48), unfolded casts (32).
6. Parent comparator (`--parent 3`) on the 200 equal databases (my cases
   and the implementer's, both modes where equal): 81 equal; the rest
   differ in parents the base writes the same way (a folded func_call
   argument parented by the func_call where golden has the param_assign,
   129; a concatenation operand parented by the operation, 7; the c03
   integer_typespec, 4; the c04 cont_assign's instance name, 1).

## Surelog bugs (internal record, not filed)

- Negative values in evalFunc: `l[0] = -16'd3;` (and `16'd0 - 16'd3`,
  `n - 10`, `$signed(16'hFFFD)`) in a constant function stores 0 in the
  element; LRM 1800-2017 11.4.3 / 11.8.2: the result is the 16-bit two's
  complement FFFD.
- A compound assignment to an element, `l[1] = 16'd2; l[1] += 16'd3;`,
  folds T[0] = 3 and T[1] = 0; LRM 11.4.1: l[1] = 5.
- A bit of an element, `l[2][0] = 1'b1;`, folds to a 16-bit BIN:1 of the
  wrong element; LRM 11.5.1.
- A size cast of a negative value wider than 64 bits, `65'(k - 3)` with
  k = 1: UINT 18446744073709551614 at size 65; LRM 6.24.1: the 65-bit two's
  complement (1_FFFF_FFFF_FFFF_FFFE).
- `for (...) begin if (...) continue; ... end` in a constant function
  (cases/AL/r16_continue), and the f02 reduction (cases/K/k10-k12): Surelog
  does not end (timeout at 60 s, or bad_alloc at 4 GB). LRM 13.4.4 allows
  both.

## Suite rows with the constructs (fenced scan of the corpus trees)

- Function-built table selects: 6 sources (surelog MultiDimParamFuncCall,
  FuncInModule, LogicArrayParam; uhdm2rtlil packed_param_array_elem_if_arm,
  func_unbound_module_param_ref, packed_func_formal_elem_width).
- Generate-scope pattern member casts: 7 sources (struct_array_elem_pattern_assign,
  genfor_local_unpacked_array_pattern_assign and five vendored RTL files of
  the equivalence designs).

## Predicted movers (written before the gate)

- probe: the 49 r11u727repro cases and the 103 v11u727repro cases are new
  rows, all EQUAL; no existing case moves.
- surelog: no row moves (MultiDimParamFuncCall moves content toward golden
  in both modes and stays not equal).
- uhdm2rtlil: packed_func_formal_elem_width and
  struct_array_elem_pattern_assign, both modes, to EQUAL; no other row.
- svtests: no row moves.
- content scan: the two target rows (both modes), MultiDimParamFuncCall
  (both modes), the new probe cases, and the known r11u123canon
  t07_nested_struct_dag16.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary (the tree's build), exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=152 (the 49
  r11u727repro and 103 v11u727repro cases, all EQUAL)
- surelog: regressions=0 conversions=0 changes=0
- uhdm2rtlil: regressions=0 conversions=4 changes=0
  (packed_func_formal_elem_width and struct_array_elem_pattern_assign,
  default and testflags, CMP_NOTEQUAL to CMP_EQUAL)
- svtests: regressions=0 conversions=0 changes=0

Movers equal the prediction.

Content scan against the control sweep of e13c3ad63: content moved in 158
rows: the 152 new probe cases, the four converted target databases, and
surelog MultiDimParamFuncCall in both modes (toward golden, read by field
above; the verified binary writes the implementer's bytes there). Raw bytes
only, content equal: r11u123canon t07_nested_struct_dag16 (the known
exception) and the sv-tests tnoc row. No other row.

## Landing check (master, land-change 1a)

The verified patch on the head with passes 721 to 724 (one merge
conflict, in `src/law/LawState.h`: both blocks kept), three
held-out cells of the master (`landing/`; a fourth has no golden:
Surelog does not finish on it, the K cells above) and the 16 cases
of the eight B pairs, both modes, base = the head's binary. Every
run exits 0; slang and Surelog accept every cell in both modes.
Order-free distance to golden (base to landing; golden's objects
missing; objects beyond golden):

| Cell | default | elaborated |
|---|---|---|
| f01_table_builder_forms | 424 to 424 (82 to 82; 17 to 17) | 600 to 600 (82 to 82; 54 to 54) |
| f03_generate_pattern_casts | 2894 to 1128 (220 to 154; 483 to 155) | 3104 to 1388 (212 to 154; 489 to 185) |
| f04_instances_and_overrides | 774 to 218 (64 to 49; 152 to 53) | 884 to 310 (64 to 49; 161 to 62) |

No cell is further from golden, none holds fewer of golden's
objects than the base, no key stands above golden's and the
base's count, and no new object lacks a parent. f01 keeps the
base's bytes (every reader there has a select on its left side:
the run law's named gap). Of the 16 pair cases six convert in
the default mode and five in the elaborated one, two were equal
before, the others keep the base's distance or come nearer (they
are the abstention sides of their pairs).

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil packed_func_formal_elem_width and
struct_array_elem_pattern_assign convert (default and testflags);
the downstream row of packed_func_formal_elem_width goes from
EQUIVALENT to IDENTICAL; 152 new probe cases, all EQUAL; Surelog
and sv-tests: no status mover. Content scan against the sweep of
the previous head: the two rows, the new cases and the open
Surelog row MultiDimParamFuncCall in both modes (toward golden:
item 6 of the verification). The sv-tests tnoc database reads
strictly equal to the previous head's (its dump holds the sweep's
work directory).
