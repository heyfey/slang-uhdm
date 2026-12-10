# Pass 652 (r11u652repro): fields of a hierarchical path; `$bits` over a type golden keeps as a call

Implementer pass, slot B, base e7ef82d57 (slang v12.2, Surelog and UHDM
v1.96, uhdm2rtlil v0.71.4). Four laws, all switched (`R11U652_OFF` turns
every one off):

| law | switch | site |
|---|---|---|
| § pathOperandInvalidWidth652 | R11U652_PATHOPWIDTH_OFF | src/ExprEmit.cpp, the size stamp of a continuous assignment's struct pattern operand (patFlatAdjust loop) |
| § lvIpsAnyBoundSplit652 | R11U652_LVIPSSPLIT_OFF | src/ExprEmit.cpp, pass 634's written `a[i].m[b +: w]` split (`split634`) and the names inside the base and width |
| § modTdParamBitsKeepsCall652 | R11U652_TDPARAMBITS_OFF | src/TypeEmit.cpp, the `$bits` fold of a typedef's range (`modTdWidthReadsModParam652`) |
| § caOpOverParamPartSelKeeps652 | R11U652_OPPARAMPS_OFF | src/ModuleEmit.cpp, the elaborated continuous assignment's general fold (`skipGeneralFold`) |

## Table by cause

Every target was open on the base in both modes (control sweep of
e7ef82d57). Rows: `d` the default mode, `t` the test's own flags.

| test | what differs first (base) | where, view | cause | taken |
|---|---|---|---|---|
| struct_array_elem_field_partsel_write (u) | hier_path full name | written `a[i].m[k*W +: W]` in an always block, definition view | golden splits the written indexed part-select whatever its base is (ref_obj for the member, unnamed indexed_part_select); pass 634 split only literal bases | yes, § lvIpsAnyBoundSplit652: STRICT_EQUAL d, t |
| TypeParamPortBits (s) | hier_path vpiSize | struct pattern of a continuous assignment, operand `p.m` into a member of width `[$bits(..)-1:0]` | Surelog's adjustOpSize sizes a path operand from the target member's range with every bound that is not a constant read as 0 (CompileHelper.cpp:5718) | yes, § pathOperandInvalidWidth652: STRICT_EQUAL d, t |
| typeparam_port_bits_localparam (u) | hier_path vpiSize; behind it an elaborated `W_MEMBER[3:0] * W_PORT[3:0]` folded to 30 | the same pattern; then the elaborated continuous assignment | the size as above; golden keeps an operation over a part-select of a parameter in the elaborated view | yes, § pathOperandInvalidWidth652 + § caOpOverParamPartSelKeeps652: STRICT_EQUAL d, t |
| typedef_bits_child_port_actual (u) | constant where golden has sys_func_call `$bits` | struct member range in a module typedef, definition listing | golden keeps `$bits(T)` when T's width reads a parameter of the module | yes, § modTdParamBitsKeepsCall652: STRICT_EQUAL d, t |
| genscope_member_partsel_func_bound (u) | hier_path `r_q.ar.addr[31-:]` | generate scope, bound by an imported function call | several causes: the func_call's span ends at its name, the path's name decompiles `[31-:]`, golden folds the parameter argument with a param_assign parent and lists vpiTaskFunc | no (long tail; the function-call bound is its own cause) |
| typeparam_relay_member_range (u) | hier_path `r_i.b.id[2 - 1:0]` | elaborated port connection through a relayed type parameter | golden substitutes the localparam's value in the select's bound; near pass 647's connConstIdxAbstain647v ground; long typespec tail behind it | no |
| unit_typedef_bits_port_width (u) | sys_func_call `$bits` where ours folds | port width over a `$unit` typedef declared in an include-guarded header of another file | Surelog does not see the typedef from the other file: it writes an implicit logic_net and keeps `$bits`; a compilation-unit visibility cause, not a `$bits` rule | no |

## Golden's rules

**§ pathOperandInvalidWidth652.** In a continuous assignment's struct
assignment pattern, an operand that is a hierarchical path (a struct
member read, through a variable, a net, an interface instance, not a
parameter) gets the size of the TARGET member computed with every bound
that is not a constant read as 0. Surelog's adjustOpSize reduces the
operand with its own `invalidValue`, already set, so Bits() reads every
range bound that did not compile to a constant as 0: `[W-1:0]` is one bit,
`[W-1:2]` three, `[7:W-8]` eight, `[1:0][W-5:0]` two. A literal or sized
literal bound keeps its value; an operation of literals (`4+3`, `-1+8`)
is not a constant in Surelog's range and reads 0. A ref_obj operand, a
whole variable, a part- or bit-select, an operation, a concatenation, a
path rooted at a parameter (golden reduces it to the value) keep the
target member's width (the base's form). An always_comb pattern is equal
on the base. Grids SB (b, o, p) and SZ.

**§ lvIpsAnyBoundSplit652.** A written indexed part-select of a member of
an array element (`a[i].m[b +: w]`, `-:` alike) is split by golden into
a hier_path spanning the base token, a ref_obj for the member and an
unnamed indexed_part_select, for any base and width (an operation, a
parameter, a variable, a parameter width), in always_ff, always_comb, a
task body and a continuous assignment. A reference inside the base or
width is named through the unnamed select (`<select>.k`). Pass 634 split
literal bases only and named its other bases as an abstention; this law
takes them over (634's residue cells h12, h16, h41, h42 now read
STRICT_EQUAL). A read keeps the base form (w02), as does a plain struct
variable (w06). The law abstains when the member carries an element
select of its own (`a[1].m[j][b +: w]`, m01, m03): golden writes a
var_select there (ref_obj `m`, the index and the indexed part-select
under it), a form neither the base nor this law writes; pass 634's
literal-base split (m02, m04) writes `ref_obj m[j]` there and stays as it
was. Found by the content scan of the first gate (two uhdm2rtlil rows,
below). Grid LI.

**§ modTdParamBitsKeepsCall652.** In the definition listing,
`$bits(<module typedef>)` written in a typedef's range (a struct
member's, a vector typedef's) stays a sys_func_call over a ref_obj when
the typedef's width reads a parameter or localparam of the module,
through typedefs and struct bodies; a literal width, an `int` and a
package parameter fold (base form). A module that is never instantiated
behaves the same. Under --elabuhdm golden's listing holds the folded
value: the law abstains in that mode. Grid TB.

**§ caOpOverParamPartSelKeeps652.** In the elaborated continuous
assignment, an operation (unary, binary, nested) with a part-select or
indexed part-select of a parameter among its operands is kept by golden
as an operation over the part_select (named after the parameter, literal
bounds). The part-select alone (q05), a concatenation of it (q10), the
whole parameter (q07) and literal operands (q20) fold as before. Every
operator measured (+ - * / % & | << == ~), a localparam, a parameter port,
localparams from `$bits` of a port, a member or a type. Grid PS.

The clauses and their pairs: CLAUSES.

## Grids and coverage

136 cells (SB 47, SZ 12, LI 37, TB 16, PS 24, after w04 was dropped:
slang rejects a non-constant base in a continuous assignment's left
side), each run in both modes against golden, the base binary and ours.
The table counts the 131 cells of the first grid; b26 (a pair partner,
equal on the base) and m01..m04 (the abstention, base bytes, open on the
base) were added after it and change no column but the cell count.

| mode | cells | golden differs from the base | ours STRICT_EQUAL among them | cells moved | broken (equal on base, not ours) |
|---|---|---|---|---|---|
| default | 132 | 74 | 61 | 64 | 0 |
| --elabuhdm | 132 | 74 | 55 | 64 | 0 |

(The 74 are the cells not STRICT_EQUAL on the base; the --elabuhdm column
counts fewer because of the residues below that differ only in that mode.)

Objects neither golden nor the base has (idnew.py, idlist195), per moved
cell: 0 in substance. The keys it prints are renames of the base's own
objects, read one by one:
- LI l03, l04, l18, l22, w11 (--elabuhdm), l20, l21 (both): the base's
  `indexed_part_select 'data'` now `ref_obj 'data'` plus an unnamed
  indexed_part_select (the split), and the operation under it keyed by
  its new parent; same object count as the base. Under --elabuhdm the
  base already holds an unreached operation beside the folded base the
  elaborator writes (golden saves with garbage collection); the law
  renames its parent, it neither adds nor removes it.
- PS q19 (both): the indexed part-select's two bound constants (3:16,
  3:21) are written unparented, as the base writes them in the definition
  copy; golden parents them at the select. strictcmp --parent 3: 2
  records (the base had 10). Residue by parent only: q19 reads
  STRICT_EQUAL, the parent comparator names it.
- Parent records (strictcmp.parent.bin --parent 3) do not rise in any
  cell equal on the base. They rise in three cells open on the base
  (LI l20, l21 38->40 and 26->28: the split's new ref_obj; SZ s12
  --elabuhdm 12->17: package struct typespec parents, the base's cause).

Switch off: `R11U652_OFF=1` on 253 cells (this grid, r11u634repro,
v11u634repro) in both modes on the final binary: 506 of 506 runs write
the base's bytes.
Each switch alone moves exactly its grid (PATHOPWIDTH: 25 cells of SB, SZ;
LVIPSSPLIT: 15 LI; TDPARAMBITS: 6 TB; OPPARAMPS: 18 PS).

Equal cases (STRICT_EQUAL in both modes, 113) are under
tests/probe/r11u652repro/cases; the 23 residue cells stay under
tools/probe/r11u652repro/cases.

## Residues

| cell | cause |
|---|---|
| SB b05 | a member typed by a package struct parameter member: size converted, an end column of another cause stays |
| SB p01, p04 | --elabuhdm: full names of a path rooted at a struct localparam (base, another cause); default equal |
| SZ s01, s04, s05, s06 | --elabuhdm: full names through a type parameter port (base); default equal |
| SZ s07 | a type parameter whose default struct has another member width: another first difference |
| LI l19 | a parenthesized base: column (base) |
| LI l20, l21 | an operator width is spelled `4+4` where golden writes `4 + 4` (base) |
| LI l23 | element index a select of a variable: golden names it `bb[[0]]` |
| LI w08, w09 | a two-dimensional element and a select under a concatenation left side |
| LI m01..m04 | a member with its own element select before the indexed part-select: golden's var_select form (the law abstains; m02, m04 are pass 634's literal-base split) |
| TB t07 | a literal-width typedef in a vector typedef's range: golden keeps the call there too, with an extra typespec (another cause) |
| TB t13 | a typedef of a packed array of a parameter-width typedef: folded at another site the law does not reach |
| TB t15 | `$bits(q::f_t)`: golden folds, ours keeps (another cause) |
| PS q08 | a bit-select operand: golden folds to UINT, ours INT |
| PS q23 | the select as a conditional's condition: folded by another arm |

Targets not taken: genscope_member_partsel_func_bound,
typeparam_relay_member_range, unit_typedef_bits_port_width (table above).

## Predicted movers (written before the gate)

Conversions, both modes (4 tests, 8 rows):
- uhdm2rtlil: struct_array_elem_field_partsel_write,
  typeparam_port_bits_localparam, typedef_bits_child_port_actual
- Surelog suite: TypeParamPortBits

Content movers among open rows (not conversions): rows with a written
indexed part-select of an array element's member over a non-literal
base; continuous-assignment struct patterns with a path operand into a
member whose range reads a parameter; module typedef `$bits` over a
parameter-width typedef; elaborated continuous assignments with an
operation over a parameter part-select. No regression expected.

## Gate

First gate (binary before the m01..m04 abstention), `probe surelog
uhdm2rtlil`: exit 0; probe regressions=0 (113 new cases EQUAL), surelog
regressions=0 conversions=2 (TypeParamPortBits d, t), uhdm2rtlil
regressions=0 conversions=6 (struct_array_elem_field_partsel_write,
typedef_bits_child_port_actual, typeparam_port_bits_localparam; d, t):
exactly the prediction. Its content scan against the control of
e7ef82d57: 170 moved pairs = 113 new probe cases + 8 conversions + 49
open rows. Rerunning the base binary on each open row's own command line
gives our bytes for 45 of them (ibex_*, prim_lfsr_perm, the bundled-UVM
rows, ApbSlave: the checkout path in `__FILE__` strings and include
paths, not content). Two tests (4 rows) moved in content:
block_local_packed_struct_array_dyn_write and
dyn_elem_member_slice_compound_write, a written `a[i].key[j][cnt*W +: W]`
that the law split into `ref_obj key[j]` + an unnamed select where golden
writes a var_select. The law now abstains there (cells m01..m04); on the
final binary both rows write the base's bytes again (checked on their
own command lines).

Second gate, on the final binary (prediction: the same 8 conversions,
no regression, no open row moved in content): exit 0; probe
regressions=0 conversions=0 only-fresh=113; surelog regressions=0
conversions=2 (TypeParamPortBits d, t); uhdm2rtlil regressions=0
conversions=6 (struct_array_elem_field_partsel_write,
typedef_bits_child_port_actual, typeparam_port_bits_localparam; d, t).
Content scan against the control of e7ef82d57: 166 moved pairs = 113 new
probe cases + 8 conversions + 45 open rows + 3 RAW_STRICT_EQUAL (Tnoc d,
t and one r11u123canon probe case). The base binary on each of the 45 open
rows' own command lines, on Tnoc and on the probe case writes our bytes:
no open row moved in content.

No independent verifier ran in this pass; a verify-pass follows.

