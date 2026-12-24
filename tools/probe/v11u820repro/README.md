# Pass 820, verifier (v11u820repro)

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

Base: the pushed head 7a7dd56119 (the implementer wrote the pass five
commits back; the master moved the patch with `git apply -3`). Cells are
run by the campaign's cell runner (Surelog `-parse -nobuiltin -nocache -sv
-mt 0 -mp 0`, our binary `--nobuiltin`), in four settings: d (default view,
`--single-unit`, the gate's), e (`-elabuhdm` / `--elabuhdm --single-unit`),
and dn / en (the same without `--single-unit`). Every verdict is uhdm-cmp
then the strict comparator. Every run: exit status 0 for our binary,
uhdm-dump and both comparators, except the slang rejects named below; no
`ERR:`, `SNT:` or `FTL` line in any Surelog log of a cell used as evidence
(the implementer's T, W and P cells included: 37 cells, 0 such lines).

## Verdict

| law | verdict | what changed |
|---|---|---|
| § patActualStaysInAssign820 | ACCEPT | no change to the law; it is the site of § patActualNotFold820v |
| § ternArmFoldLocated820 | ACCEPT-WITH-FIX | § ternArmFitsRet820v, § ternArmClassCallee820v, § ternArmSharedUntyped820v, § patActualNotFold820v |
| § pkgParamSharesBodyLit820 | ACCEPT-WITH-FIX | § pkgParamLitOwnForm820v |

`R11V820_OFF=1` gives the implementer's bytes (the rebased binary) and
`R11U820_OFF=1` the base's bytes on every cell (below).

## Item 1: the merge, the implementer's numbers, the switch-off identity

The rebased binary (md5 8f19e30a333d) on the 37 cells of the pass (14
equal cases under tests/probe/r11u820repro, 23 residue cells under
tools/probe/r11u820repro), d e dn en: every verdict of the implementer's
grid table reproduced (14 cases STRICT_EQUAL in all four settings; the
residues as its table says). The `--single-unit` setting changes no
verdict on these cells.

Switch-off identity of the rebased binary, d and e, 37 cells: with
`R11U820_OFF=1` 37 of 37 byte-identical to the base; each law's own switch
gives the base's bytes on exactly the cells only that law moves
(PATACTWALK: W w01 w02 w04, T t18; TERNARMLOC: the T cells and W w06;
PKGPARAMLIT: P p01 p08 p10 p12; P p13 is moved by laws 1 and 3).

The final binary (verified.bin): `R11U820_OFF=1` byte-identical to the
base, and `R11V820_OFF=1` byte-identical to the rebased binary, on all 182
cells of the pass and of this verification (own, mine, the moved
neighbours, the master's y01 y02), d and e, except L3/m11 (slang rejects
the source on both binaries: no database; the cell is dropped).

Neighbours (item 1 and (a)): every case under tests/probe and tools/probe
of r11u/v11u 497, 515, 516, 519, 521, 533, 537, 646, 691, 709, 712, 718,
729, 776, 795 (2625 cases, the residue directories included; the
implementer's 1169 were the tests/probe half), d and e, base against the
FINAL binary: 2618 byte-identical; 5 are slang rejects on both binaries
(rc 3) and 1 (r11u795 F f46) exits 4 on both; 7 move, all residues under
tools/probe, all toward golden: r11u537 T t02 t03 t04 t06 and v11u795 C c08
from not equal to STRICT_EQUAL (law 2), v11u533 TEB ca_call (18 to 10 dump
lines, law 2) and v11u537 T t15 (94 to 48, law 3 with § pkgParamLitOwnForm820v).
The directories of passes 497, 537 and 646 are byte for byte the base's
otherwise, both views (r11u537 D d02 and d11 included).

On an intermediate build of this verification, § patActualNotFold820v in
its first form (every whole right side skipped) moved r11u537 D d01 d03
d07 d08 and v11u537 P p12 p15 p20 p21: P p12 p20 p21 away from golden (a
fold at a local pattern element in the callee's body is 537's ground).
The final form keys on the arms of conditional operators only; those
cases are byte-identical to the base again.

## Item 2: law 1, the forms (grid L1, held out, 39 cells)

Golden types the body literal of a run in the ELABORATED listing only; the
pass leaves the definition listing's copy bare where the base typed it.

| form | cells | golden's typing | base | pass |
|---|---|---|---|---|
| import: wildcard, explicit, header import, `$unit` import, wildcard + scoped call | i01 i02 i04 i05 i06 | elaborated package listing only | the allPackages body literal typed | bare (as golden); the rest is law 2's package abstention |
| no import, scoped call | i03 | elaborated only | bare | bare (same bytes) |
| literal in an assignment, plain return, operand, false arm taken | b01 b03 b06 s11 | - | equal | same bytes |
| an `if` arm, a case item, nested `?:` | b02 b04 b05 | - | not equal (other causes) | same bytes |
| recursion, function-name assignment | b07 b08 | elaborated only | typed in the def listing | bare: b08 CMP_FAIL to STRICT_NOTEQUAL file, b07 toward (17 to 10 lines) |
| a pattern actual through an import, without, module function, nested call, pattern element a call, a task beside | p01-p06 | - | as before | same bytes |
| a nested call `vb(vb(1))`, a second function | n01 n02 | elaborated only | typed | bare: n02 STRICT_EQUAL, n01 STRICT_NOTEQUAL col |
| callee home: interface (import), `$unit`, module, module in two instances | h01 h02 h04 h05 | - | - | h02 h04 h05 STRICT_EQUAL (law 2 with the verifier's fixes) |
| callee home: a class's static method | h03 | golden writes no elaborated cont_assign | - | base's bytes (§ ternArmClassCallee820v) |
| call site: localparam initializer, variable initializer, always_comb, generate-if condition, generate scope, task, generate loop, two instances, port, parameter actual, 8-bit slice | s01-s12 | - | - | s01 STRICT_EQUAL; s07 s08 s10 s12 toward; the rest same bytes |

Typings golden writes that law 1 removes: 0 (every cell where the pass
removes a typing is a cell where golden's definition listing is bare).
Keys of the pass above golden's and the base's count: 0 over the grid.

## Item 3: law 2, the forms (grid L2, held out, 55 cells, and G, 10 cells)

Coverage: of the cells where golden locates the fold at the taken arm, the
verified law reproduces it in 36; the rest are named abstentions.

| axis | cells | golden | verified |
|---|---|---|---|
| arm: unsized decimal, zero, a value over 32 bits (longint) | a01 a12 a08 | located copy at the arm | STRICT_EQUAL |
| arm: sized, based unsized, `'1`, hex sized | a02 a03 a10 a11 | the body's own object (t07's reading) | abstains (base's bytes) |
| arm: negative, parameter, call, expression | a04 a05 a07 a06 | not a literal | abstains |
| arm value over the return type (`logic [1:0]` returning 5) | r03 | located copy, value 1 (the call's) | rebased: value 5 (a value golden does not write). Fixed: § ternArmFitsRet820v abstains (base's bytes; pair r11, `1` into `logic [1:0]`, STRICT_EQUAL) |
| return type: int, logic [3:0], int unsigned, byte, bit [7:0], implicit [7:0], a logic formal | r01 r02 r04-r08 | located copy | STRICT_EQUAL |
| return type real | r10 | - | abstains |
| condition: a formal alone, `!v`, two formals, `&&` | c01 c02 c03 c07 | taken arm | STRICT_EQUAL |
| condition: `$clog2`, `$bits`, a module localparam, an x, a 100-bit formal's bit, a written formal, a negative signed value | c04 c05 c08 c06 c09 c10 r09 | - | abstains (c09 moves toward: 11 to 7) |
| actual: localparam, expression, variable, genvar | x01 x02 x03 x05 | - | abstains |
| actual: sized `32'd1`, named `.v(1)`, default argument | x04 s10 s11 | located | x04 s10 STRICT_EQUAL; s11 abstains |
| nested arms | n01 n02 | the inner arm | n02 STRICT_EQUAL; n01 (t04's shape) toward, CMP_FAIL |
| callee: interface, `$unit`, class, package | h01 h02 h03 h04 | - | h02 STRICT_EQUAL; h01 abstains; h03 rebased located a constant of a continuous assignment golden does not write: fixed (§ ternArmClassCallee820v); h04 package abstention |
| site: localparam, variable initializer, always_comb, generate-if condition, generate scope, port, two instances, an operand | s01-s08 | - | s05 s07 STRICT_EQUAL; the rest abstain |
| LEFT SIDE without a typespec: two `o[0]`/`o[1]` assignments, a generate loop of 1, 2, 3 iterations, a generate-for with a nested if, two generate-if scopes, a generate-local variable | G g07 g01 g02 s09 g04 g05 g08 | ONE object: the body's arm constant, parented at the last assignment, size 64 | rebased: a located copy per assignment, size 32, with a cloned integer_typespec each (s09: 3 constants and 3 typespecs above golden's 1 and 0, a size golden holds otherwise). Fixed: § ternArmSharedUntyped820v; all seven STRICT_EQUAL, d and e |
| the same with a typed scalar left side | G g10 | a located copy per assignment | STRICT_EQUAL |
| the reference of the located fold | t01 and every law-2 cell | the fold's ref_typespec binds an integer_typespec CLONE parented at the ref_typespec | rebased: binds the function's own return typespec (key `integer_typespec 2:22 ^ref_typespec` 1/1/0, golden/base/rebased, in all 20 law-2 STRICT_EQUAL cells: invisible to both comparators). Fixed: § patActualNotFold820v (the pattern-actual walk reached the located fold and typed it first) |

Keep or cut: kept. It does not fire on Earlgrey_f49474bc (r2 of the
implementer, and the trace of this verification), but its pairs carry it
and it converts 5 residue cells of passes 537 and 795.

## Item 4: law 3, the fields (grid L3, held out, 34 cells, plus x1-x3)

Golden at `parameter int unsigned L = pu::vb(N)` (P p01, field by field,
d view; `--parent 1`): the param_assign's Rhs IS the constant 3:27 of the
callee's ELABORATED package listing (one object, id 16): parent the
param_assign, vpiSize 32, UINT:1, decompile 1, vpiConstType 9, vpiTypespec
a ref_typespec named `top_racl_pkg` binding the parameter's int_typespec
8:13. The definition listing's copy is a separate object, bare, size 64.
The base: the elaborated body literal 3:27 under its operation, size 64,
typed by a ref named `prim_util_pkg::vbits` binding the integer return
typespec, and a fresh constant 8:30 under the param_assign. The pass: the
callee listing's literal itself takes the param_assign as parent, size 32,
the param's typespec through the base constant's reference; the base's
constant and the literal's earlier reference are left unreferenced (the
collection erases them). That is golden's object field by field (P p01
STRICT_EQUAL; the key `constant 3:27 ^param_assign` 1/0/1).

| axis | cells | golden | verified |
|---|---|---|---|
| type: int unsigned, logic [3:0], bit [7:0], logic [1:0] with 5 (masked to 1, size 2), bit, a localparam, a literal actual | P p01 L3 t03 t04 t08 t13 t12 t11 | one shared object | STRICT_EQUAL |
| type: int, integer, byte, shortint, longint, logic signed [7:0] | t01 t02 t05-t07 t14 | the shared object; the module's read of it is a UINT copy | the shared object as golden; still CMP_FAIL at the module's cast operand (INT:1 where golden UINT:1: an older cause, base and pass alike) |
| the value form when the base minted INT (the callee writes an int local) | X x1 against x3, v11u537 T t15 | the literal keeps UINT:v, vpiConstType 9 | rebased: INT:v, 7 written onto the callee listing's own object (away from golden in the callee listing). Fixed: § pkgParamLitOwnForm820v (x1 30 to 24 lines, t15 60 to 48) |
| an enum type, untyped (p07) | t10 | - | abstains |
| literal reached: second function, nested arm, case item, sized arm | r01 r03 r04 r06 | shared | abstains (named residues, base's bytes) |
| literal reached: the false arm taken, the function-name assignment, a local assigned from the `?:` | r02 r05 r07 | shared | STRICT_EQUAL |
| two parameters of one package taking one literal (P p06), two of different types (m03), two packages (m01) | p06 m03 m01 | ONE object under the LAST param_assign (p06, m03) | abstains (base's bytes; residues) |
| two parameters taking different arms, two packages with different actuals | m02 m13 | each its own literal | STRICT_EQUAL |
| a module that also calls the callee, a module localparam that calls it, a typedef that reads the parameter, the parameter unread | m04 m05 m12 m08 | shared | m12 m08 STRICT_EQUAL; m04 m05 toward (52 to 27, 41 to 18) |
| the parameter in an interface, a class, a module | m06 m07 p11 | not the law's ground | base's bytes (m07: Surelog logs an error, not evidence) |
| a wildcard import into the parameter's package (p09), an import plus a scoped call | m09 m10 | - | m09 abstains; m10 toward (61 to 36) |
| callee in `$unit` | m11 | - | slang rejects the source on both binaries: dropped |

The lifetime (code): the literal is a constant of a topPackages function
body, stamped and resized in stampEvalFuncLocals497, which runs after
every package listing is emitted; between the law and the save only the
design-final drains run, none erases a constant reached from a
param_assign, and the save-time collection erases only what no walk
reaches (the base's constant, whose typespec the law moved off first, and
the literal's earlier ref_typespec). The address-sanitizer run: see
"Sanitizer".

## Item 5: Earlgrey_f49474bc

See "Earlgrey runs".

## Earlgrey runs (earl/run.sh, one at a time)

| run | binary | exit | wall / peak | uhdm-cmp first difference | objects (golden / ours) | golden-only keys | ours-only keys |
|---|---|---|---|---|---|---|---|
| base default | pristine.bin | 0 | 8:22 / 6.95 GB | prim_util_pkg.sv 44:27 (the arm constant typed: law 1's cause) | 9182177 / 8614034 | 752866 | 184723 |
| pass default | rebased.bin | 0 | 18:09 / 6.96 GB (under load: four Earlgrey runs of other agents and two gates queued on the machine) | top_racl_pkg.sv 55:11, `packed_array_typespec top_racl_pkg::racl_policy_vec_t` under `work@prim_racl_error_arb` | 9182177 / 8614030 | 752868 | 184721 |
| base testflags | pristine.bin | 0 | 8:49 / 6.93 GB | 44:27, the same | 9109977 / 8552068 | 741004 | 183095 |
| pass testflags | rebased.bin | 0 | 18:03 / 6.85 GB (the same load) | 55:11, the same | 9109977 / 8552064 | 741006 | 183093 |

A quiet measurement was not possible: the machine never was (load 7 to
10 throughout); the base runs took 8 to 9 minutes, the pass runs 18, one
right after the other under the same lock, so the doubling is not
excluded as the pass's. The verified binary's own time is the gate's
Earlgrey row (both modes, below).

Keys whose count in the pass is above BOTH golden's and the base's: 0 in
either mode. Keys the base had at golden's count and the pass has below:
0. The keys that moved, each toward golden (golden / base / pass), the
same in both modes: `constant 17:45 ^param_assign` 4 / 6 / 5, `constant
44:27 ^operation` 14 / 15 / 14, `constant 44:27 ^param_assign` 2 / 0 / 1,
`ref_typespec '' 0:0 ^constant` 420543 / 389994 / 389991 (default; law 1's
removed stamps).

Law 2 does not fire on the row (no `§ ternArmFoldLocated820` and none of
its fixes in a trace of the implementer's r2; the verifier's law-2 fixes
can move it only where law 2 fires). The first difference the pass leaves
(the typedef copy of `racl_policy_vec_t` under prim_racl_error_arb, where
ours has the int_typespec of `RACL_POLICY_VEC_DEFAULT`) was not reduced:
the hour went to the law-2 breaks above. Not this pass's cause.

## Item 6: suite rows

A token search over both suites' sources for a parameter or localparam
initialized by a call (`= name(` or `= pkg::name(`) matches sources of 16
Surelog-suite test directories (Earlgrey_f49474bc, Earlgrey_nexysvideo,
IncompTitan, Verilator, ariane, Tnoc, Ariane2024, AzadiRTL, YosysBigSim,
black-parrot, YosysTests, Ibex, rggen, Google, Earlgrey_Verilator_0_1,
Earlgrey_0_1) and of about 60 uhdm2rtlil test directories (most of the matches are
module parameters). They were not run one by one: every one of them is a
row of the gate, and the content scan compares every row's database with
the base's control sweep (see "Content scan").

## Item 7: the master's y01 and y02

Keys (idlist23 minus the id), golden / base / verified, d and e, with and
without `--single-unit`: no key of the verified binary is above both
golden's and the base's count, no key the base had at golden's count falls
below it. y01 d: objects 498 / 520 / 517, key distance to golden 30 to 27;
y02 d: 324 / 320 / 318, 18 to 14; e: y01 24 to 21, y02 19 to 15. The keys
that moved (`ref_typespec '' 0:0 ^constant`, 34 to 31 against golden's 18)
moved toward golden. Both stay CMP_FAIL (the residues: law 2's package
abstention, the module-read value form above, p06's two-parameter
abstention).

## Object identity over every cell

Over 480 cell runs of the final binary (own, L1, L2, L3, G, the moved
neighbours, y01 y02; d e, and dn en for own and y): 0 cells with an object
(type, name, parent type) neither golden nor the base has; 0 keys above
both golden's and the base's count; keys below golden's count that the
base had at golden's: 6, all in one cell (G g08, e view) and all in
golden's weakly referenced tail (unreached objects: the base's surplus
copies of the gen scope `g[1]` that golden's tail also holds).

## Residues (ranked by closeness)

1. Law 3, signed parameter read by a module (L3 t01 t02 t05-t07 t14, X x1):
   the module's operand copy of the value is INT where golden writes
   UINT; an older cause of the parameter read, not this pass's.
2. Law 3, two parameters sharing one literal (P p06, L3 m03, m01): golden
   one object under the last param_assign.
3. Law 2, an arm value the return type does not hold (L2 r03): golden a
   located copy of the call's value.
4. Law 2, nested arms (T t04, L2 n01), a package callee (T t03 t16 t17),
   sized and based arms (T t07 t15, L2 a02 a03 a10 a11).
5. Law 2, a class static method (L2 h03, L1 h03): golden writes no
   elaborated cont_assign at all.

## Surelog bugs

None found that the LRM decides.

## Sanitizer

One address-sanitizer build of this tree's final sources (the 816
verifier's recipe: `-O1 -g -fsanitize=address -fsanitize-recover=address`
for the seven exporter sources and a scratch copy of the command line with
the live-set check after exportDesign and before Save; linked to the
tree's uninstrumented slang and UHDM; built under the build lock, one
compiler at a time). 193 cells (the pass's 37, every cell of this
verification, the moved neighbours, y01 y02), d and e,
`ASAN_OPTIONS=detect_leaks=0:halt_on_error=0`: 386 of 386 runs exit 0,
0 reports, 0 stale objects (parent, ref_typespec actual, ref_obj actual
outside the live set), the release binary's bytes. With freed memory
filled (`max_free_fill_size=1048576:free_fill_byte=190`): 386 of 386 the
same. Not Earlgrey.

## Gate prediction (written before the gate)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
verified.bin. probe: `regressions=0 conversions=0 changes=0`,
only-fresh = 14 (tests/probe/r11u820repro) + 71 (tests/probe/v11u820repro)
= 85, all EQUAL. surelog: no status moves; Earlgrey_f49474bc CMP_NOTEQUAL
in both modes. uhdm2rtlil: exactly the three base crash lines the master
named (`rp32_r5p_degu_soc_top`, `rp32_r5p_mouse_soc_top`,
`rp32_soc_vfriendly`, testflags, SLANG_REJECT -> SLANG_CRASH), no other.
svtests: no mover. Content scan against control/base817: the 85 fresh
probe cases and Earlgrey_f49474bc in both modes; no other row.

## Gate (verified.bin, every stage but downstream)

    probe       regressions=0 conversions=0 changes=0 only-fresh=85 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  REGRESSION rp32_r5p_degu_soc_top testflags SLANG_REJECT -> SLANG_CRASH
                REGRESSION rp32_r5p_mouse_soc_top testflags SLANG_REJECT -> SLANG_CRASH
                REGRESSION rp32_soc_vfriendly testflags SLANG_REJECT -> SLANG_CRASH
                regressions=3 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Exit status 1, from the three uhdm2rtlil lines only: the base binary dies
of a segmentation fault on those three rows in testflags mode (the
master's reading; not this pass's cause). No other REGRESSION line, no
SLANG_CRASH on another row, no `signal 9`. Earlgrey_f49474bc CMP_NOTEQUAL
in both modes, as predicted. The 85 fresh probe cases are EQUAL.

Content scan against control/base817: 87 rows moved, as predicted: the
85 fresh probe cases (ONLY_SWEEP) and Earlgrey_f49474bc in both modes
(NOT_EQUAL against the control: the moved keys of "Earlgrey runs"). Two
rows read RAW_STRICT_EQUAL (probe r11u123canon t07_nested_struct_dag16
and sv-tests tnoc): the raw walk's reading of a shared object, the same
two rows in every other pass's scan of this campaign; not moved content.
Every other row STRICT_EQUAL to the control.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 818 and 819 landed
(the merged sources hold exactly the verifier's change; every other file
equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 183 single-file cells (85 gate cases and 98 residue
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases, every view: 23 go from not equal to
  STRICT_EQUAL, 39 from STRICT_NOTEQUAL to STRICT_EQUAL, 23 keep the
  base's bytes. Residue cells: 36 move in each view (16 of them to
  STRICT_NOTEQUAL), none further from golden; the others keep the
  base's bytes. No run dies.
- 178 held-out cells of earlier landings and of this one, parse and
  elaborated view: 176 keep the base's bytes. `landing/z01` (package
  functions with a ternary return read by package parameters, ranges and
  assignments in two instances) and `landing/z02` (a `$clog2` arm and
  nested arms read by typed and untyped package parameters and an
  interface in two instances) move toward golden and stay not equal
  (differing dump lines against golden: 230 to 207 and 206 to 185 in the
  parse view, 316 to 293 and 353 to 332 elaborated). Two older held-out
  cells have no golden in the elaborated view (Surelog v2.3 dies of a
  segmentation fault on them).
- By object keys: no cell-view holds a key above golden's count and the
  base's. One gate case holds fewer objects than golden: G
  `g08_for3_scalar_lhs`, elaborated view, six keys (the generate scope
  `g[1]` with its variable, assignment and references). They stand in
  golden's weakly referenced tail, which nothing reaches from the
  design, and stood in the base's tail too; the case reads STRICT_EQUAL.
  Equality is judged on what the design reaches.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=85 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 85 fresh cases are the pass's own (14 of the implementer, 71 of the
verifier) and read EQUAL. The three rows of uhdm2rtlil recorded as
SLANG_CRASH read so, unchanged.

The content scan against the sweep of the head before the pass: the 85
fresh cases and the open row Earlgrey_f49474bc in both modes, whose
content moves and which reads CMP_NOTEQUAL as before. No other row of a
suite and no other probe case moved.
