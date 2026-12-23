# Pass 805, verifier (v11u805repro)

Adversarial verification of pass 805 (tools/probe/r11u805repro), on the
base of the branch head (the pin move plus probe census 3), Surelog and
UHDM v2.3, slang v12.3. Direction everywhere: LHS, `<`, golden = Surelog;
RHS, `>` = ours.

## Verdict

| Law | Verdict |
|---|---|
| § memberSelectLeaks805 | ACCEPT-WITH-FIX (§ leakGapAbstains805v) |
| § wholeFormalAsgKeepsLeakRun805 | ACCEPT-WITH-FIX (§ leakGapAbstains805v) |
| § elabRealCastOperandFolds805 | ACCEPT-WITH-FIX (§ realCastFoldNarrow805v) |

Both targets stay converted in both modes (func_struct_member_select_write,
param_real_distinct_instances: uhdm-cmp equal, STRICT_EQUAL). Objects or
fields the verified pass writes that golden lacks or holds otherwise: 0 on
every cell of both grids in both views, with one named exception:
D d49_type_param (a parameter typed by a type parameter) holds two
`int_typespec` objects above golden's and the base's count, outside the
strict comparator's reached set; the cell reads STRICT_EQUAL in both views.

## What broke on the implementer's binary, and the fixes

Every break below is an older memberActualLeak gap that the new laws
reach: the older law's plain-member twin does the same on the base. The
pass's laws made the patched cell write a stamp golden does not have, or has
otherwise.

§ leakGapAbstains805v (`R11V805_LEAKGAP_OFF`, src/TaskFuncEmit.cpp,
buildMemberActualLeak). A stamp only pass 805 reaches (a select of the
member, or any member write after a § wholeFormalAsgKeepsLeakRun805 skip)
ends the run:

| Clause | Golden | Base twin | Cells |
|---|---|---|---|
| (a) class method | bare | old law stamps (T t04) | A a31 against Z z05 (B) |
| (b) anonymous struct variable | logic_var, bare | stamps (T t05) | A a25, U u06 |
| (c) rhs reads a member access | bare | stamps (T t01) | A a09 against T t02 (B); T t03, U u01 u07 |
| (c) rhs reads a local variable | stores the member's stored value | - | T t08 |
| (d) rhs reads a formal some call gives a constant | the folded constant | the body's select (T t11 t14) | B b09, T t12 t13, U u05 |
| (f) package another package imports | one listing | stamps the importer listing too (N n01) | N n03 n05, tools/probe v11u265repro VB vb12 |
| (g) struct nested in a function's return type | no copy | copies the struct under a ref_typespec (Y y01l-p) | Y y01g, lc805 y01 |

(e) a member two subroutines write: golden keeps the write of the
subroutine called by the LAST continuous assignment in source order (B b01
f2, B b02 f1, T t15 f2, U u04, the target's member `b` = f_pos); our
emission keeps the last subroutine emitted. Only the winner's pass-805
stamps stay. Where the order is not one scope's source order, or another
subroutine's older-law stamp of the member stands beside (B b14), every
pass-805 stamp of the member is dropped (abstention).

§ realCastFoldNarrow805v (`R11V805_CASTFOLD_OFF`, src/ParamEmit.cpp,
emitParameters). Golden's operand constant is Surelog's evaluator's value,
computed one operation at a time on the six-decimal TEXT of each value
(bug record kept outside the repository):

| Clause | Cells |
|---|---|
| a parameter operand is read at six decimals, a literal exactly | Z z01 0.493828 / z02 0.493827 (B) |
| every operation's result is rounded before the next | Z z03 2.000001 / z04 2.000000 (B); W w07 w08 |
| a bare real literal keeps its own constant, text as written | D d21 / d22 `2.75` (B) |
| a call in the operand abstains | D d24 (`$itor(N) * 1.5`: golden 0.0) |
| a unary plus abstains | D d29 (golden keeps the `+` operation) |
| the parameter's value is not its initializer's (defparam of it) | D d63 (the implementer's binary wrote REAL 13.0 where golden has the defparam's 7) |
| a negative value that rounds to zero abstains | W w06 (golden stores the integer 0) |
| a value of 2^63 or more abstains | W w03 w04 w10 w16 w18 (W w05 5e18 converts) |
| a computed parameter value that does not survive six decimals abstains | W x01 w20, V v05 |

The implementer's span table and typing are unchanged.

## Numbers

Grid: tests/probe/v11u805repro/cases (145 cases, STRICT_EQUAL in both views
on the verified binary) and tools/probe/v11u805repro/cases (77 residues and
abstention cells), grids A (law 1 predicate), B (the shared member), C (law
2 predicate), D (law 3 casts, operands, parameters, overrides), V and W
(value texts), Z (pairs), T U N Y (the older-law twins and the breaks).
Every cell in both views: exit status 0 for both binaries, uhdm-dump and
both comparators, no key above golden's and the base's count (d49 named
above). D d11 (`signed'`) and d12 (a size cast) of a real are rejected by
slang (not cases).

Switch-off identity (275 cells, both views): `R11U805_OFF=1` gives the
base's bytes on every cell that compiles; `R11V805_OFF=1` gives the
implementer's binary's bytes on every cell; `R11V805_LEAKGAP_OFF` alone
moves 23 cells and `R11V805_CASTFOLD_OFF` alone 22, disjoint. The four
uhdm2rtlil targets in both modes: R11U805_OFF = base bytes; each implementer
switch isolates its law.

Implementer's cases (39 + 10 residues, both views) on the verified binary:
39 EQUAL, residues byte-identical to the base, as reported.

Item 3 (the shared member), golden: one subroutine writing a member twice
keeps the last write (B b03-b07); two continuous assignments of one
function with net actuals keep the body's expression (B b08); two instances
with different overrides of the index parameter (B b10) and two instances
without parameters (B b13) are equal; a never-called function stamps nothing
(B b11); a typedef reader is equal (B b12); two subroutines: the last
continuous assignment's (above); a constant actual: the folded constant
(abstention).

Item 5 (the override of the cast parameter itself): `#(.K(5))` (D d60) and
`#(.K(int'(X * 2.0)))` (D d61 d62 d67): the law does not fire on the
overridden instance (its Rhs is not a cast); golden writes, for d61, the
override's cast with its operand folded to REAL 3.5 at `X`, typed with the
override cast's own `int` (residue, the base's constant 4 stands). A defparam
of the parameter (D d63): abstains (golden constant 7). A defparam of the
operand's parameter (D d64): the fold reads the defparam's value (13.6,
golden's); two levels (D d65) and the top module (D d66) are equal.

Neighbours: 1684 probe cases, both views, base against verified binary:
1683 byte-identical, 1 rejected by slang in both (r11u666repro L l24_null).
Selection: every case of tests/probe and tools/probe of r11u633, v11u633,
r11u666, v11u666, r11u549, v11u549, r11u582, v11u582, r11u522, v11u522,
r11u612, v11u612, r11u618, v11u618, r10earl85 (1167), plus every probe case
whose source holds, inside a function or task, a select of a member on a
left side or a whole-variable assignment followed by a member write, or a
parameter given by a keyword cast with a real in the file (518, regex
scan). The implementer's binary moved one of them, tools/probe v11u265repro
VB vb12 (a stamp cloned into an importer package's listing: clause (f)).

uhdm2rtlil rows whose sources match the same scan (10 source files): the
two targets convert; struct_param_member_bit_select,
void_func_call_in_case_arm, func_call_output_select_actual_loop,
struct_param_func_loop, rp32_r5p_alu, rp32_r5p_bru, rp32_r5p_gpr_1r1w,
rp32_r5p_mdu, rp32_r5p_mouse, rp32_r5p_wbu: bytes equal to the base in both
modes; mixif_vhdl_real_to_sv and rp32_soc_vfriendly are SLANG_REJECT (the
latter's testflags run ends in a segmentation fault of the base binary as
well: not this pass). The Surelog (92 files) and sv-tests (46 files) source
matches are read by the gate and the content scan.

lc805 y01 / y02 (golden / base / verified, dump lines, keys above): y01
parse 341 -> 273, elab 352 -> 316; y02 parse 804 -> 279, elab 537 -> 327;
no key above golden's and the base's count in either view (the
implementer's binary had four in y01 elab: a copied struct `s_t`, clause
(g)).

Item 9, the two tests not taken (base binary): shift_selfdet_concat: the
definition view lacks `sink u`'s ref_module and its two ports (confirmed);
the elaborated port actual and the continuous assignments fold
`{1'b1 << P, 1'b0}` to a 2-bit 00 in golden (confirmed); also the low_conn
ref_obj spans differ (golden at the actual, 13:10, ours at the port
declaration, 8:27). shift_fold_port_actual: golden folds `P` in `e[P:0]` to
a constant 8 typed int whose parent is the param_assign, and `1'b1 << P` to
a 9-bit 256 at the `1'b1` span; ours keeps ref_obj P and the shift
(confirmed).

## Predicted movers (written before the gate)

- probe: only-fresh 184 (the implementer's 39 and these 145), no other
  change.
- uhdm2rtlil: 4 conversions (the two targets, both modes), nothing else.
- surelog, svtests: nothing moves.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary, exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=184
  only-committed=0 (EQUAL=67656 of 70236; 145 goldens built now).
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=4 changes=0: func_struct_member_select_write
  and param_real_distinct_instances, default and testflags, CMP_NOTEQUAL ->
  CMP_EQUAL (strict equal).
- svtests: regressions=0 conversions=0 changes=0.

The movers are the prediction, exactly.

Content scan against the base's control sweep: content moved 188 = the
184 fresh probe cases (ONLY_SWEEP) and the 4 target rows above (NOT_EQUAL
against the base, both equal to golden now). Other pairs that differ in
bytes: 70212 STRICT_EQUAL and 2 RAW_STRICT_EQUAL. The two RAW pairs are
probe r11u123canon arms t07_nested_struct_dag16 (byte-identical between
base and verified binary when run again, both views) and sv-tests tnoc
(no pass-805 law fires or abstains in it: a full trace of the row is empty).

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 804 (one more commit
than the head it was verified on; src/ParamEmit.cpp merged without
conflict, the applied change equal to the verifier's line for line); the
tree's build is the landing binary. Base binary: that head's build.

- The pass's own 271 cells (the 184 gate cases of both directories and the
  87 residue cells), each in four views (parse and elaborated, with and
  without `--single-unit`): the 184 gate cases STRICT_EQUAL in every view.
  160 or 161 cells per view stand nearer to golden by dump lines, the
  others keep the base's bytes, none stands further.
- 145 held-out cells of earlier landings and of this one, parse and
  elaborated view: 143 keep the base's bytes. `landing/z01` (selects of
  struct members written in two module functions, a task and a package
  function, a nested struct, a second write to one member, a parameter
  index, two instances) moves from 341 to 273 differing dump lines in the
  parse view and from 352 to 316 in the elaborated one. `landing/z02`
  (eight cast parameters over real operands, three instances with real
  overrides) moves from 804 to 279 and from 537 to 327. Two older held-out
  cells have no golden in the elaborated view (Surelog v2.3 dies of a
  segmentation fault on them).
- By object keys (kind, name, line, parent kind), over all cells and
  views: no object of golden's lost, no reached object beyond golden that
  the base lacks, and one key above golden's and the base's count: the two
  `int_typespec` of D d49_type_param named above (a parameter typed by a
  type parameter; the cell reads STRICT_EQUAL, and its objects beyond
  golden fall from 9 to 3).

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=184 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: func_struct_member_select_write and
param_real_distinct_instances, default and testflags. The 184 fresh probe
cases read EQUAL. The downstream verdict of param_real_distinct_instances
moves from STATUS_DIFF to IDENTICAL.

Content scan against the head's control sweep: content moved in 188 pairs,
the 184 fresh cases and the 4 converted rows. No open row's content moved.
