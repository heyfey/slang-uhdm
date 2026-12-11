# v11u676repro: verification of pass 676 (r11u676repro)

Verifier of pass 676 on base f8394d74a (Surelog and UHDM v1.96). The patched
binary handed over is byte-identical to the implementer's final binary (md5
45a2f903...). Two verifier fixes, both under their own switches:

| Law | Verdict | Fix and switch |
|---|---|---|
| § genProcWholeRefTakesBlockSel676 | ACCEPT | none |
| § genProcNetRefTakesBlockSel676 | ACCEPT | none |
| § genStructAliasScopeSeen676 | ACCEPT-WITH-FIX | § genStructTpMemberInGen676v, `R11V676_GENSTRUCTTP_OFF` (src/ModuleEmit.cpp) |
| § topParamSelFoldsAsChild676 | ACCEPT-WITH-FIX | § topParamSelStructValueKept676v, `R11V676_TOPSELSTRUCTVAL_OFF` (src/ModuleEmit.cpp) |

`R11V676_OFF=1` turns both fixes off; with it, the verified binary writes the
implementer's binary's bytes. `R11U676_OFF=1` turns the whole pass off.
Clauses: `CLAUSES` here (the fixes) and `tools/probe/r11u676repro/CLAUSES`
(the implementer's, with the verifier's corrections).

The direction is golden (Surelog) against ours. "d" is the default mode and
"e" is the elaborated mode (`-elabuhdm` / `--elabuhdm`).

## Findings and fixes

### 1. § genStructAliasScopeSeen676 was too wide: t01, s06, s21 (fixed)

The master's cell t01 had four keys above golden and the base, in both
modes. They are `struct_net 'k'`, `struct_net 'j'` and their two
`ref_typespec`s, in the instance `u1` (`T` overridden by the typedef `n_t`).
Golden writes `struct_var` for `k` (an anonymous struct in the generate
block) and for `j` (a typedef declared in the generate block), whatever `T`
is. It writes `struct_net` for `m` and `n` (a typedef declared at module
scope).

The base answered `var` for u1 and `net` for u0, because it reads `T = n_t`
as a re-typedef. The law answered `net` for both, because its clause says "a
member typed by a type parameter leaves a struct_net". That clause holds only
for a struct declared in the module. The implementer's grid (t02, t04, t07,
t08, t10, t12, t14) always declared the struct at module scope.

Golden's rule, from grid S (23 cells, both modes):

- A member typed by a type parameter makes the signal a struct_var when the
  struct is declared in a generate block. This holds for a typedef in the
  block (s01), a typedef in an enclosing block (s18), a loop of three
  iterations (s16), an interface (s19), the top module (s20), the second
  member (s14), `var` (s10), an unpacked struct (s09), and a default,
  overridden or vector value (s01, s06, s07, s21).
- For a struct declared in the module, the same member leaves a struct_net
  (s02, s08, s17).
- A plain typedef member leaves a net (s03 against s03b). So does a member
  of a module struct that holds `T` (s22).
- A module typedef OF `T` as the member leaves a net (s11, s13). The same
  typedef in the block makes a var (s12).
- The implementer's "typedef of a type parameter keeps the base's answer"
  wrote `var` for s11 and s13, where golden writes `net`. The fix applies
  that abstention only to the signal's own type (t25), not to a member.

Fix: § genStructTpMemberInGen676v adds the generate-declared-struct clause
and restricts the alias-of-parameter arm to the signal's own type.

Abstention: an anonymous struct (s04, t01 `k`) keeps the base's answer.
Golden writes a struct_var there. But the base's struct_var path drops the
second gen_scope of the elaborated view for an anonymous struct: in b01 (a
`bit` member, var on the base), golden has 2 gen_scope objects and the base
has 1. A first build that let s04 take the var was further from golden in
mode e (missing golden keys 17 -> 24). The abstention is a named residue.

Coverage: net or var is golden's in 21 of 23 S cells. The two that are not
are s04 (the abstention) and s15 (`wire gen_t`, a net declaration, not this
site, the base's bytes).

### 2. § topParamSelFoldsAsChild676 folded a select golden keeps (fixed)

The PS2 abstention said "a packed struct or union parameter valued by an
assignment pattern or a cast". Its pairs q09/q03 and q11/q15 vary the type
and the value's spelling at once. On minimal pairs (grid W: the same value
line, with a struct typedef against a vector typedef, or the same typedef
with one value form changed), golden keeps the select for a struct parameter
in three cases:

- valued by an assignment pattern (w_s1);
- valued by a cast TO the struct type (w_s2);
- valued by any expression holding a user function call (w_s4, w_s9).

Golden folds the select for a struct parameter valued by:

- a size cast (w_s3, w_sb), `signed'` (w_s6) or a cast to a vector type
  (w_s7);
- a system call (w_s8);
- a literal (w_s5, w_sa), arithmetic (r07), a concatenation (r08) or a
  ternary (r09).

A vector parameter folds in every one of these forms (w_v1 to w_v9).

So the boundary is neither "a pattern or a cast" nor "any struct-typed
parameter". It is "a pattern, a cast to a struct or union type, or a user
call" (p03's `E`, a literal, folds).

What the implementer's law did on these cells:

- It folded the function-call forms w_s4, w_s9 and r13. That is a break:
  idnew 3, a constant golden does not write.
- It abstained on a size cast, `signed'` and a vector-type cast. Those are
  gaps, but not further from golden.

Fix: § topParamSelStructValueKept676v. It abstains on a pattern (by syntax),
on an explicit conversion whose type is a packed struct or union, and on an
initializer that contains a non-system call. It folds the rest.

- w_s4, w_s9 and r13 now hold the base's bytes.
- w_s3, w_s6, w_s7, w_s8 and w_sb now fold to golden's constant. Each still
  differs at the parameter's own value (golden folds the cast, ours keeps an
  operation), which is another cause.

### 3. The GS laws held (20 new cells, a01 to a20)

Every cell is equal to golden or holds the base's residue, with no key above
golden and the base, in both modes. The cells cover:

- two processes writing selects of one name (a01);
- the read in a process with no select (a02);
- a read in a continuous assignment only (a03, untouched);
- the select after the read (a04);
- two selects (a05);
- a nonblocking select (a06);
- a select under a `for` (a07, untouched, equal);
- a select in a called task (a08, the base's `task_call`/`func_call`
  residue);
- a block-local shadow (a09, untouched);
- three generate levels (a10; a11 keeps the base's Lhs `o` residue,
  improved 4 -> 2 lines);
- a child instantiated twice (a12);
- an interface (a13);
- a module variable written in two generate blocks (a14);
- a select at module level (a15);
- a loop of three with an unsized literal (a16);
- a port in two blocks (a17);
- a function local (a18);
- a generate `case` (a19);
- an unpacked element (a20).

The master's g01 to g05 convert to STRICT_EQUAL in mode d. Mode e was equal
on the base and stays equal. g06 is equal on both.

## The master's 11 cells (lc676/cases, copied under cases/L)

Each cell reads base -> implementer -> verified. idnew = keys above golden
and the base. go = golden's keys missing.

| Cell | d verdict | e verdict | idnew impl / verified | go d (base/impl/verified) | go e |
|---|---|---|---|---|---|
| g01-g05 | CMP_FAIL -> STRICT_EQUAL | STRICT_EQUAL kept | 0 / 0 | 0 | 0 |
| g06 | STRICT_EQUAL kept | STRICT_EQUAL kept | 0 / 0 | 0 | 0 |
| p01 | CMP_FAIL kept | CMP_FAIL kept | 0 / 0 | 12/12/12 | 14/14/14 |
| p02 | CMP_FAIL, base bytes | base bytes | 0 / 0 | 10/10/10 | 19/19/19 |
| p03 | CMP_FAIL kept | CMP_FAIL kept | 0 / 0 | 29/23/23 | 29/23/23 |
| t01 | CMP_FAIL kept | CMP_FAIL kept | **4** / 0 | 24/22/16 | 48/30/18 |
| t02 | CMP_FAIL kept | CMP_FAIL kept | 0 / 0 | 46/46/42 | 60/60/52 |

Every run exits 0. No cell is further from golden than the base.

### t02: which declarations are this law's field

The law's field is a generate-block Variable of struct type. That covers
`k0`, `k2`, `k4`. It does not cover `k1` (a union), `k3` (an array) or `k5`
(`wire`, a net).

| Signal | Declaration | Golden | Base | Verified |
|---|---|---|---|---|
| `k0` | package struct | struct_net | struct_net | struct_net |
| `k1` | packed union over the gen struct | union_var | none | none (another cause) |
| `k2` | unpacked struct with a `T` member | struct_var | struct_net | struct_var |
| `k3` | array of the gen struct | array_var | array_net | array_net (another site) |
| `k4` | `var gen_t` | struct_var | struct_net | struct_var |
| `k5` | `wire gen_t` | struct_var | logic_net | logic_net (another site) |

On the implementer's binary, the law fired on none of the six (base bytes).
With the fix it fires on `k2` and `k4`.

### p02: what golden writes at each place of `r[...]`

| Line | Place | Golden | Ours (base = verified) |
|---|---|---|---|
| 7 | net declaration initializer | folds (unlocated constant) | keeps the select: a gap |
| 9 | process | keeps | keeps |
| 10 | port actual `r[4 +: 4]` | folds to a LOCATED constant (10:14) | keeps: a gap |
| 13 | operand | keeps | keeps |
| 14 | ternary arms | keep | keep |
| 15 | concatenation | keeps | keeps |
| 18 | generate block assignment | folds | keeps: p13, a gap |
| 3 | child operand | keeps | keeps |

"Whole right-hand side" is golden's boundary: an operand, a ternary arm and
a concatenation keep the select, against p01 of the implementer. So is
"continuous assignment against process" (p01 against p19 of the
implementer). "Top module, not in a generate block" is the reach of the
exporter's arm, not golden's boundary: golden folds in a generate block, a
net declaration initializer and a port actual too. Those are named
abstentions (CLAUSES), with p02 as their residue.

### p01 and p03: per assignment (elaborated `Rhs`, both modes the same)

p01:

| Line | Select | Result |
|---|---|---|
| 11 | `r[7:4]` | the base already folded (law 520) |
| 12 | `ra[2:5]` | the base already folded |
| 13 | `ri[19:16]` | the base already folded |
| 14 | `rs[7:4]` | law fired: BIN:1111 size 4 decompile 1111, as golden (base wrote UINT 15) |
| 15 | `r[HI:LO]` | the base already folded |
| 16 | `m[1]` | left, not this law: golden writes a located `1'b0` of size 1, ours UINT 10 size 4 |
| 17 | `pk::R[7 -: 4]` | law fired: BIN:1001, as golden (base UINT 9) |
| 18 | `m[1][2:0]` | left, not this law: golden keeps a var_select, ours folds UINT 2 |
| 19 | `r[3]` | the base already matched golden |

p03:

| Line | Select | Result |
|---|---|---|
| 8, 12 | `W[99:64]` (36 bits), `W[39:0]` (40 bits) | the base already folded, with golden's 36-bit and 40-bit BIN strings |
| 9 | `X` with x/z bits | golden folds to BIN 1x1z; the law abstains (p16): a gap |
| 10 | `E[3:0]`, a struct valued by a literal | law fired, BIN 1010 as golden |
| 11 | `N[7:4]`, an enum | law fired, BIN 1100 as golden |
| 13 | `E.c` | golden folds a member select; ours keeps a hier_path (another cause) |

The strict comparator stops at the first divergence, and p01 and p03 diverge
earlier. So for those cells the value, size, format and decompile above are
read from the dumps. Where the law fires in a cell that is otherwise equal,
the strict comparator reads STRICT_EQUAL. That covers a struct wider than 64
bits selected at [71:64] (r16), a 70-bit indexed select of a 100-bit
parameter (r17), a negative signed parameter (r18), a parameter port (r19),
an unsized value (r12), W w_s5, w_sa, w_v1 to w_v4, w_v7, and every PS and
PS2 case of the implementer. So every value the law writes there is golden's
in value, size, format and decompile.

### 3 (brief). § genStructAliasScopeSeen676's abstention t25 and residues t13, t18, t23

- t25 (`typedef pl_t al_t` as the signal's own type): golden lists a
  logic_var, the base and ours a struct_var. The abstention keeps the base;
  it is named.
- t13, t18 and t23 have golden's net or var choice on the verified binary.
  - t13: an enum member's type parameter; the enum typespec differs.
  - t18: the typespec name `al_t` against `p::my_t`.
  - t23: the element typespec of an inline struct bound to a type parameter.

### 4 (brief). The first gate's finding

On golden, q01/q02 (pattern keeps, literal folds) and q04/q06 (the same in a
package) are minimal and hold. q09/q03 and q11/q15 are not minimal (type and
value at once). On minimal pairs (grid W), the boundary is "a pattern, a cast
to a struct/union type, or a user call". It is wider than the implementer's
"pattern or cast" by the call (the break above), and narrower by the size,
signed and vector-type casts (the gaps now folded). q10 (the child arm folds
a struct-pattern select golden keeps) is the base's: a residue, unchanged.

## Switch-off identity

There are 204 cases: the implementer's 110 and the verifier's 94. Each case
runs in both modes, so 408 cells. Every check below is byte for byte:

| Setting | Compared with | Cells |
|---|---|---|
| `R11U676_OFF=1` | pristine | 408 of 408 SAME |
| the four `R11U676_*` law switches | pristine | 408 of 408 SAME |
| `R11V676_OFF=1` | the implementer's binary | 408 of 408 SAME |
| both `R11V676_*` switches | the implementer's binary | 408 of 408 SAME |

The implementer's 79 cases under tests/probe/r11u676repro are STRICT_EQUAL
in both modes on the verified binary. Grids S, A, Q, W, L, B and the
implementer's 110 cases read no FLAG: no key above golden and the base, no
cell further in reached objects. Of the cells that moved, 80 are closer to
golden and 0 are further.

## Grid axes and what every cell shares

- S: where the struct is declared (generate block, enclosing generate block,
  module, anonymous), the member's form, the parameter's value (default,
  typedef, vector, two instances), the signal's qualifier (`var`, `wire`),
  packed or unpacked, the member position, if or loop of three, module,
  interface or top.
  - Every S cell has one struct signal.
  - Every S cell has a 4-bit `T` default; s07 and s21 override it.
- A: see section 3.
  - Every A cell uses a logic vector of 8 bits, except a20 (an unpacked
    array).
- Q, W: the parameter's type (struct, packed array, vector, signed, wide),
  the value form (literal, pattern, type cast, size cast, `signed'` cast,
  vector-type cast, user call, system call, arithmetic, concatenation,
  ternary, unsized), and a select of width 4 (W) or of 4, 8 and 70 bits (Q).
  - Every Q and W cell is a top module.
  - A child is the implementer's p10 and q10.

## Residues (under tools/probe/v11u676repro/cases)

| Cell | Cause |
|---|---|
| S s04 | the anonymous-struct abstention |
| S s05 | the base's anonymous gen struct, golden-only keys |
| S s06, s07, s21 | net/var now golden's; the strict name of the overridden typespec is another cause |
| S s09 | unpacked struct: var now golden's, other keys |
| S s11, s13 | net now golden's; other keys of the alias-of-T typespec |
| S s12 | the base's other keys |
| S s15 | `wire gen_t`, a logic_net |
| S s19 | interface: var now golden's, other keys |
| A a08 | `task_call` against golden's `func_call` (base) |
| A a11 | the generate-loop cont_assign Lhs `o` binding (base) |
| Q r06-r09, W w_s3, w_s6-w_s8, w_sb, w_v6, w_v8, w_v9 | the parameter's own value (a folded cast or system call in golden) |
| Q r13, W w_s4, w_s9 | the base's bytes: the `type` strict difference of the function-call parameter |
| L p01, p02, p03, t01, t02 | as in the tables above |
| B b01, b03 | the base's anonymous struct_var path (second gen_scope) |

## Predicted movers (written before the gate)

- surelog: PartSelectDeclRange d, t convert to EQUAL.
- uhdm2rtlil: genscope_comb_arrays d, t and typeparam_genscope_struct d, t
  convert to EQUAL.
- probe: only-fresh = 79 (implementer) + 59 (verifier) new cases. No
  conversion or change of an existing row.
- svtests (not run by the implementer): no regression. A row with a
  top-module `assign` of a parameter's part select whose only difference
  was that select may convert; none is expected to change otherwise.

## Gate and content scan

The gate ran `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the frozen verified binary (md5 dc8bf296...). Exit 0.

| Stage | Counts | Result |
|---|---|---|
| probe | EQUAL=47609 NOT_EQUAL=633 SLANG_FAIL=1 STRICT_NOTEQUAL=2314 | regressions=0, conversions=0, changes=0, only-fresh=138 |
| surelog | | regressions=0, conversions=2: PartSelectDeclRange default and testflags, CMP_NOTEQUAL -> CMP_EQUAL |
| uhdm2rtlil | | regressions=0, conversions=4: genscope_comb_arrays and typeparam_genscope_struct, default and testflags |
| svtests | EQUAL=1789 DIFFERENT=170 (of 2346) | regressions=0, conversions=0, changes=0 |

The movers are exactly the prediction.

The content scan (`scripts/content_scan.sh` against the base's control
sweep) found 345 pairs that moved in content:

- 138 are ONLY_SWEEP: the new probe cases.
- 6 are the conversions.
- Every other suite pair is checkout-path noise: ApbSlave, MiniAmiq,
  Scoreboard, SeqDriver, SimpleUVM, the 17 ibex rows and prim_lfsr_perm,
  each in both modes, plus Tnoc (RAW_STRICT_EQUAL). For these 47 rows the
  pristine binary was rerun on the row's own command line in this worktree.
  - 45 read STRICT_EQUAL (`--canon-fullname 2`) against the gate's
    database.
  - The 2 Tnoc rows are byte-identical to it.
- 157 sv-tests pairs moved (UVM, chapter-16, chapter-18, generated,
  testbenches). On a spread sample of 27 of them (every sixth), the pristine
  rerun reads STRICT_EQUAL on 26 and byte-identical on 1 (generated tnoc).

No open row moved, so no uhdm2rtlil row's bytes moved while its verdict
stayed not equal. The downstream stage cannot move on this pass outside the
two converted rows.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 675, landing binary against
the control binary of that head: 11 held-out cells (`landing/`) and
the first pair of every clause table, 23 cells, both modes. Every run
exits 0 and no cell is further from golden. Default mode: 11 convert
to STRICT_EQUAL, 7 stay equal and 5 stay open. Elaborated mode: 4
convert, 14 stay equal and 5 stay open. No cell holds a key above
golden's and the base's count, none fewer of golden's objects than
the base, none a new object without a parent that golden does not
have the same way; reached objects beyond golden over all cells 155
to 115.

### The landing gate

Full gate on the landing binary of passes 676 and 677 together (one
gate for the two passes), exit 0, regressions=0 on all five stages.
Of this pass: Surelog 2 conversions (PartSelectDeclRange in both
modes); uhdm2rtlil 4 conversions (genscope_comb_arrays and
typeparam_genscope_struct in both modes). sv-tests and downstream: no
row of this pass changed. Probe: 138 new cases, all equal; no older
case moved. Content scan against the control sweep: the converted
rows, and one open row that pass 677 moves.
