# Pass 661, verifier (v11u661repro): generate-scope anonymous enums and block struct members

Adversarial verification of pass 661 (tools/probe/r11u661repro) on base
5a785412f (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). The
implementer wrote and gated the patch on c102ed266; it applies to this base
unchanged (src/ModuleEmit.cpp only).

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § genScopeAnonEnumVar661 | `R11U661_GENANONENUM_OFF` | ACCEPT-WITH-FIX: § genScopeAnonEnumLeftoverErased661v, § anonEnumValueNamesId661v |
| § defGenAnonEnumStmt661 | `R11U661_DEFGENANONENUM_OFF` | ACCEPT-WITH-FIX: § anonEnumValueNamesId661v, § defGenAnonEnumInitCall661v |
| § defGenBlkMemberTdCopy661 | `R11U661_DEFGENBLKMEMBER_OFF` | ACCEPT-WITH-FIX: § defGenBlkMemberDeclOrder661v, § defGenBlkMemberUdim661v, § defGenBlkMemberScoped661v |

`R11V661_OFF=1` turns every fix of this verification off and gives the
implementer's bytes; `R11U661_OFF=1` gives the base's bytes.

## Reproduction on 5a785412f

- The patch applied with `git apply -3` (no conflict); the rebuilt tree's
  binary has the md5 of the slot's rebased binary.
- The implementer's grid (64 cells: AE 30, BP 26, CP 8), both modes, on the
  rebased binary: every verdict as its README states (42 cells STRICT_EQUAL
  in both modes; e24 reads 106 objects in default mode and 104 under
  `--elabuhdm`, b14 207 and 262). By all objects: the only new key and the
  only new unreached objects in the grid are AE e17_inst_in_gen under
  `--elabuhdm` (`enum_var 's'` 8 against golden 4 and base 0; 4 enum_var and
  4 ref_typespec unreached; beyond golden 86 to 94), as reported.
- The four target rows through the harness on the verified binary:
  `CONVERSION` gen_enum_const_parent_shadow and
  genscope_struct_array_elem_member_write, default and testflags,
  `regressions=0 conversions=4`. Totals: golden 390/306 and 435/351 objects,
  verified the same; nothing unreached; the 4 keys beyond golden in the
  struct row are the base's own constant parents (rbeyond 4 before and
  after, invisible to strict).

## What broke, and the fixes

### 1. The doubled gen_scopes under `--elabuhdm` (the implementer's open question)

Root: UHDM's ElaboratorListener clones the gen_scope of a module
instantiated inside a generate block more than once and keeps one copy in
the design; Surelog saves with its garbage collection on (CommandLineParser
`m_gc(true)`), this exporter with it off (uhdm_main.cpp
`SetGCEnabled(false)`, kept on purpose for other leftovers). The base
already leaves these copies unreached (e17: 86 objects); once the law puts an
enum_var into the gen_scope, every unreached copy carries one more enum_var
and ref_typespec. Turning the garbage collection on is not this pass's
change (it moves every elaborated database). The fix collects only the
law's own objects:

**§ genScopeAnonEnumLeftoverErased661v** (`R11V661_ENUMGC_OFF`,
ModuleEmit.cpp `anonEnumLeftovers661v`, called after the adjuster): the
enum_typespecs the law wrote are recorded (src/law/LawState.h
`anonEnumTs661v`); after the adjuster, every object the listener walk from
the design does not reach whose parent chain meets an enum_var bound to one
of them (the law's variables and the elaborator's clones, which share the
typespec under `uniquifyTypespec(false)`) leaves the serializer; an
unreached gen_scope lets go of it in its variables, an operation in its
operands, an unreached ref_obj in its actual. When a reached object names
one (parent or actual), nothing is erased (guard; never taken on the grid).
It also takes a06's leftover: the adjuster replaces the `1 > 0` operand of
an initializer and the old operation stays unreached under the law's
variable (control a33: the base leaves the same object under a plain
`logic` variable; that one is not the law's and stays).

Also met: golden itself keeps BOTH gen_scope copies of a block in the
module (the original and the elaborated one) reached: the shared typespec
is parented at the original enum_var. The law reproduces it, so in the
elaborated mode cells the base's unreached original copies become reached
(e01: 17 unreached to 6, golden 0), toward golden.

Elaborated-mode multipliers, verified binary (all STRICT_EQUAL both modes;
totals g/p/n, beyond golden p/n, unreached p/n, new unreached):

| cell | mode | objects g / base / verified | beyond golden base / verified | unreached base / verified | new unreached |
|---|---|---|---|---|---|
| AE e16 two instances | elab | 176 / 175 / 201 | 25 / 25 | 47 / 25 | 0 |
| AE e17 instance in for2 | elab | 215 / 275 / 301 | 86 / 86 | 86 / 86 | 0 (rebased: 8) |
| M m01 instance in for3 | elab | 280 / 371 / 406 | 126 / 126 | 126 / 126 | 0 (rebased: 12) |
| M m02 instance in generate-if | elab | 143 / 170 / 187 | 44 / 44 | 44 / 44 | 0 (rebased: 4) |
| M m03 two levels | elab | 294 / 550 / 576 | 282 / 282 | 282 / 282 | 0 (rebased: 24) |
| M m04 instance array | elab | 214 / 222 / 252 | 38 / 38 | 82 / 38 | 0 |
| M m05 interface in for2 | elab | 222 / 204 / 230 | 11 / 11 | 8 / 8 | 0 |
| M m06 for3 block, two instances | elab | 360 / 326 / 388 | 28 / 28 | 100 / 28 | 0 |
| M m07 for3 block in for2 instances (sized + unsized values) | elab | 427 / 546 / 629 | 203 / 203 | 202 / 202 | 0 (rebased: 24) |
| M m08 member law, instances in for2 | elab | 315 / 388 / 411 | 98 / 98 | 97 / 96 | 0 |
| M m09 member law, two instances in generate-if | elab | 268 / 338 / 350 | 87 / 86 | 83 / 82 | 0 |
| M m10 member law in an interface | elab | 141 / 130 / 147 | 8 / 7 | 7 / 6 | 0 |
| A a14 for3, unsized values and initializer | default / elab | 136 / 91 / 136; 169 / 124 / 178 | 0 / 0; 9 / 9 | 0 / 0; 9 / 9 | 0 |
| A a08 byte base, unsized based values | default / elab | 74 / 59 / 74; 87 / 76 / 93 | 0 / 0; 6 / 6 | 0 / 0; 17 / 6 | 0 |
| S s16 member law, for3 | default / elab | 161 / 149 / 161; 188 / 191 / 203 | 1 / 0; 16 / 15 | 1 / 0; 16 / 15 | 0 |
| S s15 member law, for3, genvar bound | default / elab | 208 / 169 / 181; 244 / 220 / 232 | 1 / 0; 10 / 9 | 1 / 0; 16 / 15 | 0 |
| S s18 sized field bound / s17 unsized dims / s35 both | default / elab | 87 / 75 / 87; 97 / 80 / 97; 97 / 80 / 97 | 1 / 0 each; elab 7 / 6 each | 1 / 0; elab 7 / 6 | 0 |

In default mode every multiplier cell has no unreached object beyond the
base's and its beyond-golden count equal to or below the base's.

### 2. The block struct member: declaration order (s04)

`bag_t g; box_t b;` over `typedef struct packed {cell_t c;} box_t;
typedef struct packed {cell_t e;} bag_t;`: golden names the copy
`bag_t.e.cell_t.f` (the typedef declared last), the law `box_t.c...` (the
container used last): `struct_typespec 'cell_t' ^typespec_member 'c'`
reached, a key golden lacks (STRICT_NOTEQUAL fullname in both modes). Golden
pins the rule on further cells: the parent is the LAST member in the
block's declaration order written with the bare typedef name, whatever
uses it: an unused container (s25, s31), a member nested in an anonymous
member type (s29), under an unpacked dimension (s31), a member of a
variable's anonymous struct type (s36); an alias typedef is not such a
member (s30); a member under packed dims never is (s27, b24).

**§ defGenBlkMemberDeclOrder661v** (`R11V661_BLKORDER_OFF`): the winner is
computed over the block's struct/union typedefs and anonymous-struct
variables and nets in declaration order; only the winner's binding
re-parents and renames the copy. When the winner is not a direct member,
without dimensions, of a typedef a variable of the block names (its binding
is never written here), the law abstains for that typedef (base bytes:
s25, s29, s31, s36). s04 and s28 now STRICT_EQUAL in both modes.

### 3. An unpacked dimension on the member (s07)

`typedef struct {cell_t c [2];} box_t;`: golden binds an array_typespec over
the copy; the law bound the copy itself and left the struct builder's
array_typespec unreached (a new unreached `array_typespec ^ref_typespec` in
both modes). **§ defGenBlkMemberUdim661v** (`R11V661_BLKUDIM_OFF`): such a
member abstains (s07, s38: base bytes).

### 4. A package-qualified name (s14, s32)

`logic [pk::W-1:0] f` in the typedef, or `cell_t [pk::N-1:0] c`: golden
writes the parameter's value (a constant with its int_typespec); this
exporter keeps `ref_obj 'pk::W'` (the base already does so in the
gen_scope copy of the typedef: older), and the law's statement copy added
one more (a reached key above golden and base). **§ defGenBlkMemberScoped661v**
(`R11V661_BLKSCOPED_OFF`): a ScopedName in the typedef or in the member's
written type abstains. The bare name after a wildcard import is fine (s13:
golden's two `ref_obj 'W'` reproduced; s33).

### 5. A member value written with a name (a32, a26, a27, a31; a25)

`enum logic [1:0] {LO, HI = V} p;` in a block: golden's definition-listing
copy keeps the constant as `INT:0`, decompile `V`, no size (the twin, on the
value side, of the implementer's e21 base-type abstention); the laws wrote
the folded value (INT:3, size 2). A genvar value (a31): golden's elaborated
copy is UINT size 64. a25 (`HI = W` with W wildcard-imported, the block's
`LO` shadowing an imported `LO`): the law made the original gen_scope copy
reachable, whose `ref_obj 'LO'` golden substitutes (reached beyond golden
2 to 3). **§ anonEnumValueNamesId661v** (`R11V661_ENUMVALNAME_OFF`): both
laws abstain when an enum member's value or range holds a name. Pair a32
(abstains) / a39 (`HI = 3`, STRICT_EQUAL). The target rows' values are
literals (unaffected).

### 6. An initializer holding a call (a36)

`... p = p.first();`: in the definition listing golden's Rhs is a hier_path
(ref_obj + method_func_call); this exporter writes a func_call there for
every declaration of the block (controls a37 typedef'd enum, a38 logic: the
base, older). The law added one more `func_call ^assignment` golden lacks.
**§ defGenAnonEnumInitCall661v** (`R11V661_ANONINITCALL_OFF`): the statement
abstains when the initializer holds an InvocationExpression; the gen_scope
side (§ genScopeAnonEnumVar661) is right there and stays. Pair a36 / a41
(`= HI`, STRICT_EQUAL).

## The erase (§ defGenBlkMemberTdCopy661 and the collection)

- The third law erases only `logic_typespec` objects (114 erasures over the
  BP, S and M cells, both modes, from its trace); per key, no orphan child
  and no new unreached object in any cell.
- Every database of the grid (153 cells x 2 modes) goes through
  `uhdm-dump`, `uhdm-cmp` and `uhdm-strictcmp --parent 3` without a crash.
- A probe of reachability (scratch tool reachx: reached objects whose parent
  or actual is unreached or gone): 0 lines in every verified database.
- `--parent 3`: the parent differences left in the grid are on objects the
  laws do not write (port typespecs, constants under part and bit selects,
  a cast's typespec, import_typespec, the module-level enum of e20/e22 and
  the CP cells: the older constant-parent class).

## Attack grid (held out, built from the axes before reading the implementer's cases)

Cases: tests/probe/v11u661repro/cases/{A,M,S} (STRICT_EQUAL in both modes,
LAW files) and tools/probe/v11u661repro/cases/{A,S} (residues, controls).

Verified binary, final run (153 cells: the implementer's 64 and this
verification's 89), per grid; "golden differs" counts cells the base does
not read STRICT_EQUAL:

| grid | cells | mode | golden differs | verified STRICT_EQUAL there | STRICT_EQUAL in all |
|---|---|---|---|---|---|
| A (anonymous enum, held out) | 40 | default | 40 | 23 | 23 |
| A | 40 | elab | 39 | 24 | 25 |
| M (multipliers, held out) | 10 | default / elab | 10 / 10 | 10 / 10 | 10 / 10 |
| S (member law, held out) | 39 | default | 37 | 16 | 18 |
| S | 39 | elab | 37 | 17 | 19 |
| AE (implementer) | 30 | both | 27 | 22 | 25 |
| BP (implementer) | 26 | both | 26 | 17 | 17 |
| CP (implementer) | 8 | both | 1 | 0 | 7 |

The not-equal held-out cells are the abstentions and residues below (each
read by all objects: no key above golden and base, no new unreached).
Before the fixes, the held-out grid had 14 cells with a break (by key or
unreached): e17-class m01 m02 m03 m07 (elab), a06 (elab), a36, s04, s07,
s14, s25, s28, s32, and the reached rise of a25 (elab); after: none.

Axes varied, against what the implementer's template fixed (block `g`,
constants `A`/`B`, variable `s`, `if (1)`, a variable always driven, a
1-bit logic base; BP: one `T w;` never read):

- names: every cell renames block, constants and variables;
- the block: if, if/else untaken (a16), case (a17), for 1/2/3, nested for
  (a15), block in block (a18), `generate begin` (a19), two blocks with the
  same enum text (a03);
- the declaration: 1/2/3 declarators (a01), two anonymous enums (a02),
  `var` (a20), a net (a21: no law), in a function (a22) and an always
  block (a23) inside the block (no law), anonymous union (a24: no law),
  unused (a04, a29), driven by always_ff (a28);
- initializer: a constant, the second declarator only (a05), conditional
  (a06, a42), a method call (a36), constant per declarator in for2 (a30);
- base type: bit, signed vector (a07), byte with unsized based values
  (a08), a typedef (a09: abstains, older);
- values: implicit, sized, unsized based (a08, a14, m07), a member range
  `S[3]` (a10), a name: module parameter (a32), genvar (a31), package
  parameter qualified (a26) and bare after a wildcard import (a27), a
  shadowed imported name (a25);
- reads: case statement (a11), hierarchical `blk.p` (a12), a bound (a13);
- multipliers (elaborated): see the table above (for3, generate-if, two
  levels, instance array, interface, for3 twice, for3 in for2, member law
  in for2, generate-if with two instances, interface);
- the member law: union typedef (s01), bare and dims in one struct (s02),
  two containers in either use order (s03, s04), unused container (s25,
  s26), dims last (s27), `S v;` between (s28), nested member (s29), alias
  (s30), unpacked member dim (s31, s07, s38), anonymous struct variable
  (s36), three levels (s05), unpacked container (s06, s37), net (s08),
  array (s09), unused (s10), port of a child (s24), package typedef bare
  and qualified (s11, s12), package parameter in the field bound bare and
  qualified (s13, s39, s14) and in the dims (s33, s32), genvar bound in
  for3 (s15), for3 bare (s16), sized and unsized literals in bounds and
  dims (s17, s18, s35), hierarchical read (s19), two-field typedef (s20),
  signed struct (s21), union container (s22), two variables (s23), a
  container in an inner block (s34).

What every cell still shares: one file, a single top module (with or
without children), `--single-unit` off in the grid (the gate runs it on),
packed typedef S for the member law (the law requires it).

## Objects beyond golden (both modes, every cell of both grids)

- No key of the verified database stands above both golden's and the base's
  count, except M m08 under `--elabuhdm`: `ref_typespec ^struct_var 'r'`
  golden 5, base 8 (4 unreached), verified 9 (4 unreached): the base's own
  4 elaborator leftovers, unchanged; reached 4 to 5 = golden.
- New unreached objects: 0 in every cell.
- Reached objects beyond golden: never above the base's.

## Switch-off identity

- Whole probe set of this worktree (48,185 cases, every `dut.sv` under
  tests/probe, the gate's arguments `--single-unit --nobuiltin`), verified
  binary: `R11U661_OFF=1` against the pristine binary, default and
  `--elabuhdm`: 0 byte differences (exit status equal wherever the pristine
  binary fails or crashes); the three law switches set together against
  the pristine binary, both modes: 0; `R11V661_OFF=1` against the
  implementer's (rebased) binary, default mode: 0. The two cases moved in
  after the list (A a41, a42): the same, 0.
- Each fix switch alone, on the cells it acts on, gives the implementer's
  bytes: `R11V661_ENUMGC_OFF` (e17, m01, m02, m03, m07, a06 elaborated),
  `R11V661_ENUMVALNAME_OFF` (a25, a26, a27, a31, a32),
  `R11V661_ANONINITCALL_OFF` (a36), `R11V661_BLKORDER_OFF` (s04, s25, s28,
  s29, s31, s36), `R11V661_BLKSCOPED_OFF` (s14, s32, s39);
  `R11V661_BLKUDIM_OFF` with `R11V661_BLKORDER_OFF` (s07, s38: the order fix
  abstains there too, its winner carries the dimension).

## Residues (ranked by what they would move)

1. The definition listing renders a method call in an initializer as a
   func_call where golden writes a hier_path (a36, controls a37 a38: older,
   every declaration of a generate block).
2. A value written with a name: golden's definition copy keeps INT:0 and
   the name (a32, a26, a27; a31 also the elaborated genvar value; a25).
3. A package-qualified parameter in a block typedef: golden substitutes the
   value, this exporter keeps ref_obj (s14, s32, s39; older, gen_scope copy).
4. The copy's parent in a member this law does not write: unused container
   (s25), nested (s29), unpacked dim (s31, s07, s38), anonymous struct
   variable (s36).
5. The elaborated gen_scope's typedef copy folds sized/unsized literal and
   parameter bounds (s17, s35, s33; the implementer's b08 to b10).
6. The gen_scope initializer of a gen-block variable sizes the operands of
   `1 > 0` 1 where golden writes 64 (a06 default mode; control a33 on the
   base: older).
7. Older, no law: a typedef base (a09), a bound read from an enum constant
   (a13), net (a21), function and always locals (a22, a23), anonymous
   union (a24), a union typedef member (s01), three levels (s05), unpacked
   container (s06, s37: the elaborated gen_scope lacks the typedef), net
   container (s08), package typedef qualified (s12), union container (s22),
   alias typedef order (s30).

## Not taken (master's note 8)

Per-key counts of golden against the control sweep's databases (default):

- genscope_func_typedef_multirange: golden 2481, ours 2183 objects; −134
  `constant ^operation`, −128 `int_typespec ^ref_typespec`, −127
  `ref_typespec ^constant`, +118 `ref_obj ^operation`: F1 is most of it.
- genscope_func_stream_slice_param: golden 2596, ours 2277; the same F1
  shape (−138, −128, −127, +113).
- genscope_member_partsel_func_bound: golden 422, ours 421; a handful per
  cause (func_call vs return/operation, constant parents, the design-level
  struct_typespec), as the implementer lists.

I agree with the causes. The single cause that moves the most is F1 (an
outer localparam substituted as an INT constant with its own int_typespec
inside a for-generate nested in an if-generate: about 390 objects in each of
the two function tests), but neither test converts on F1 alone (F2 to F5
remain).

## Predicted movers of the gate (written before it ran)

- uhdm2rtlil: CONVERSION gen_enum_const_parent_shadow and
  genscope_struct_array_elem_member_write, default and testflags (4).
- probe: only-fresh = the implementer's 42 cases + this verification's
  51 cases; no other change.
- surelog: none. svtests: none (no sv-tests row is known to hold an
  anonymous enum variable or a block-struct member of a block struct
  typedef in a generate block that the laws do not abstain on; any mover
  is read against golden).

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, verified
binary (the md5 of this tree's build/slang-uhdm), exit 0:

    probe cases: EQUAL=45203 NOT_EQUAL=653 SLANG_FAIL=1 STRICT_NOTEQUAL=2330 (of 48187)
    [probe] regressions=0 conversions=0 changes=0 only-fresh=93 only-committed=0
    [surelog default] CMP_EQUAL=569 CMP_NOTEQUAL=54 DEFERRED=5 SLANG_REJECT=315 STRICT_NOTEQUAL=6 SURELOG_FAIL=24
    [surelog testflags] CMP_EQUAL=561 CMP_NOTEQUAL=52 DEFERRED=5 NO_DATABASE=3 NO_UHDM=1 SLANG_REJECT=316 STRICT_NOTEQUAL=10 SURELOG_FAIL=22 TIMEOUT=1 UNTRANSLATABLE=2
    [surelog] regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    [uhdm2rtlil default] CMP_EQUAL=1460 CMP_NOTEQUAL=112 SLANG_REJECT=108 STRICT_NOTEQUAL=19
    [uhdm2rtlil testflags] CMP_EQUAL=1460 CMP_NOTEQUAL=112 SLANG_REJECT=108 STRICT_NOTEQUAL=19
    CONVERSION gen_enum_const_parent_shadow default CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION gen_enum_const_parent_shadow testflags CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION genscope_struct_array_elem_member_write default CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION genscope_struct_array_elem_member_write testflags CMP_NOTEQUAL -> CMP_EQUAL
    [uhdm2rtlil] regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    sv-tests: BOTH_REJECT=330 DIFFERENT=171 EQUAL=1788 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 (of 2346)
    [sv-tests] regressions=0 conversions=0 changes=0

The 93 only-fresh probe rows are the pass's cases (42 + 51), all EQUAL.
Every mover was predicted above.

## Content scan

`scripts/content_scan.sh` of the gate against the control sweep of
5a785412f: 52783 pairs with different bytes: STRICT_EQUAL 52481,
NOT_EQUAL 203, STRICT_NOTEQUAL 2, RAW_STRICT_EQUAL 4, ONLY_SWEEP 93 (the
pass's cases). Of the 209 moved rows, 4 are the target rows (the gate's
conversions). The other 205 are the control's checkout path: the control
sweep ran from the main tree, this gate from the worktree, and the rows
whose database records an include or source path outside the test directory
(the bundled UVM rows of sv-tests and the Surelog suite, the ibex rows of
uhdm2rtlil, ApbSlave) differ in file names only. The pristine binary rerun
on this checkout's paths against the gate's database: 201 STRICT_EQUAL,
the 3 Tnoc rows (too large for the re-expanded walk) byte-identical, the
probe row r11u123canon arms/t07 byte-identical between the pristine and the
verified binary. No law of this pass fires in a row it does not convert.

## Landing check (master, land-change 1a)

On the head after pass 657 (the patch rebased over passes 657, 658
and 659; one conflict in src/law/LawState.h, both sides kept), the
landing binary against the binary of the head, 28 held-out cells under
`landing/`, both modes:

- `g01` to `g12`, the anonymous enum of a generate scope: two in one
  block, a loop of three beside a module-level enum, a loop nested in
  a block, an initializer read by `always_comb`, a holder instantiated
  twice and in a loop, a generate-case, names that shadow the parent's
  and an imported package's, the same enum text in two blocks, unsized
  values in a loop of three, a net with an initializer beside it, an
  interface's block, two declarators in a holder inside a generate-if.
- `t01` to `t12`, the typedef copy of a block's struct member: two
  members of one typedef, one typedef in two structs, three levels, a
  loop of three with an unsized dimension, a net, a variable and a
  child's port of the container, a holder twice and in a loop, a union
  as container, the typedef used directly beside a member, an enum
  beside it, an untaken else branch, dimensions from an imported
  parameter, an interface's block.
- `x01` to `x04`, with pass 657's kept `$bits(pk::alias_t)` bound in
  the same module, block or child (both cleanups run in one save).

| | default | elaborated |
|---|---|---|
| cells with a golden | 28 | 28 |
| exit status 0 | 28 | 28 |
| STRICT_EQUAL on the base | 0 | 0 |
| STRICT_EQUAL on the landing binary | 18 | 22 |
| from CMP_FAIL to STRICT_NOTEQUAL | 2 | 0 |
| nearer golden by dump lines, verdict unchanged | 7 | 5 |
| unchanged distance (t03) | 1 | 1 |
| further from golden | 0 | 0 |

Not equal after the pass: `g10` (default; the net initializer's older
cause), `t03` (three levels: the member the law does not bind), `t04`,
`t05`, `t07`, `t08` (default), `t11` (the scoped and unpacked
abstentions and older causes beside them), `x02` and `x03` (default;
strict fields only), `x04` (pass 657's net-initializer abstention).

Objects, all of them, split into reached and unreached (88 cell runs
with the clause pairs): no new unreached object, no key above golden's
and the base's count, the reached objects beyond golden rise in no
cell.

The first clause pair of every law of both tables rerun in both modes
(16 cells): every pair reads as its line says.

### The landing gate

Full gate on the landing binary (the head after pass 657 with this
patch), exit 0, `regressions=0` on all five stages:

    probe      regressions=0 conversions=0 changes=0 only-fresh=93 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    downstream regressions=0
    sv-tests   regressions=0 conversions=0 changes=0

Movers, all predicted: uhdm2rtlil gen_enum_const_parent_shadow and
genscope_struct_array_elem_member_write in both modes to CMP_EQUAL
(downstream gen_enum_const_parent_shadow from DIVERGENT to IDENTICAL).
Content scan against the control sweep of the head: the 93 new cases
and the four converted rows; no other row moved.
