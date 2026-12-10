# v11u647: verification of pass 647 (tpPkgAggCopyBare647, defGenCfcMidOpIdxSel647, elabHpMidOpIdxSel647)

Verifier, slot B. Base `c00b8f0b6` (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`,
Surelog and UHDM v1.96, uhdm2rtlil v0.71.4), the implementer's patch applied on it.
Direction everywhere: LHS, `<`, golden = Surelog v1.96; RHS, `>` = ours.

## Verdict

| law | verdict | what broke | fix (switch) |
|---|---|---|---|
| § tpPkgAggCopyBare647 | **ACCEPT** | nothing: 37 held-out cells (who writes the net, the copies, the override's shapes), no unreached count above the base's, no reached object golden lacks; 24 / 23 of 35 golden-differs cells convert (default / `--elabuhdm`), the rest are named residues no worse than the base | none |
| § defGenCfcMidOpIdxSel647 | **ACCEPT-WITH-FIX** | it fired on ANY expression index: a call (`x.ent[fi(d)]`) took the base's decompile `x.ent[fid]` as the path's full name (golden `x.ent[]`), `%`, `<<`, `^`, `&`, a conditional and parentheses gave full names golden spells otherwise; a literal select after the law's component kept the unspaced path (`x.blk[d-2].ent[1]`) | § opIdxSpelled647v: `+ - * /` over names and integer literals, a leading minus on the first leaf, no parentheses (`R11V647_SPELL_OFF`); § opIdxSpelledTail647v (`R11V647_SPELLTAIL_OFF`) |
| § elabHpMidOpIdxSel647 | **ACCEPT-WITH-FIX** | (1) `--elabuhdm` CRASHED in `Serializer::Save` on a nested or signed index (`[-d+4]`, `[d-2+1]`, `[d*1-2]`, two instances, a nested fill): the sweep erased an object a surviving unreached object still named as its parent. (2) unreached counts ROSE above the base's under `--elabuhdm` (h15 +2, b11 +8, a37 +2) and in the default mode (a07, a09, b04, b12, a35, a31). (3) the index-parent clause was the shape of one test: golden puts the index at the select when UhdmWriter CLONES the elaborated continuous assignment, which the operand beside the path does not decide (p15, p21, p23, p26, b16, b17 wrong one way, p17, p18, p28, p30 the other). (4) the if / case generate abstention was not golden's boundary (b01, b02, b08, b09 golden writes the law's form there); the boundary is a MODULE PARAMETER read in an elaborated generate scope (golden substitutes its value, in a loop too: a07, a09, a35, b04, b12) and a constant index in an elaborated port connection (golden folds it: b05, a31). (5) spelling as in the definition-view law. (6) a path on a left side is another form in golden (l01, l03, a23, b13-b15) | § caCloneIdxAtSel647v (`R11V647_CLONEPAR_OFF`), § genParamIdxAbstain647v (`R11V647_GENPARAM_OFF`), § connConstIdxAbstain647v (`R11V647_CONNCONST_OFF`), § lhsAbstain647v (`R11V647_LHS_OFF`), § opIdxSpelled647v, § opIdxSpelledTail647v, § elabHpMidOpIdxLeftovers647v (`R11V647_SWEEP_OFF`) |

## 1. Reproduction

The implementer's binary rebuilt on this base: the target struct_port_array_elem_member_partsel
converts (default and testflags, CMP_NOTEQUAL to CMP_EQUAL); the implementer's grids (PK, HP, HQ
52 cells; TA 39 and SG 10, both modes) read as reported: 33 of 42 golden-differs cells right,
TA and SG untouched (49 of 49 byte-identical to the base). Switch-off: `R11U647_OFF` 202 of 202.

## 2. Note 1: unreached objects, every cell, both modes

Method: `objwalk` (tools/probe/v11u619repro/bin/objwalk.cpp built against the worktree's UHDM) lists
every object of a database and marks it reached (an `UhdmListener` walk from the designs) or not;
U = all objects minus the reached ones, counted for golden (always 0: Surelog saves with garbage
collection), the base and the patched database in every cell of every grid (PK, HP, HQ, TA, SG,
VA, VP, VK, VB, VL and the five probe conversions: 232 cells x 2 modes).
Identity keys (kind, name, line:col, parent kind and name) give the reached objects the patched
database has more of than both golden and the base (`bin/newkeys.py`).

| binary | cells whose U rose above the base's | crashes |
|---|---|---|
| implementer's | 12 (`--elabuhdm` h15 +2, b11 +8, a37 +2; default a07, a09, b04, b12 +2, a35 +4, a31 +2) | 7 (`--elabuhdm` a01, a03, a07, a10, a15, a35, b18) |
| verified | **0** in either mode | 0 |

The verified sweep erases only what the law's path left: (a) the law's own select left unreached
and (a') the elaborator's unreached clones of it at the same position (their operator index), (b)
the operation the elaborator replaced at a recorded index's position, (c) the value constants its
evaluation left (unparented, at line 0 or at the index's own position, held by no reference), (d)
the operand the elaborator replaced in the operation the law's path stands in (`p & 'x`). A closure
then keeps every object a survivor names as its parent, operand, index, actual, path element,
range or side, and drops with an erased object the unreached ones parented at it.
Reached keys golden lacks: none from the laws. The remaining `newR` are the base's: VK k30 (20,
a localparam of the type's typespecs, equal count on the base), and two definition-view selects
under a concatenation / a port connection in a loop (p24, b11 `--elabuhdm`; the base writes the
same select, pass 161's ground).

## 3. Note 2: the index's parent, `--parent 3`

The clause is Surelog's: `UhdmWriter::writeCont_assign` (UhdmWriter.cpp:2131-2177 and 2293-2303)
clone_trees the ELABORATED continuous assignment when the right side holds a constant of size -1
(`'0 '1 'x 'z`, anywhere in it) or when the left side is a bare name bindVariable finds and the
right side an operation; clone_tree parents the select's index at the select. The definition view
and always blocks are never cloned. Grid VP (30 cells), VB b16/b17, l-cells: the verified binary
puts every elaborated index where golden does (`bin/ipar.py`, `bin/ichain.py`, both modes); the
remaining index-parent differences are the definition view's under a concatenation, a replication,
a `==` in a concatenation and a loop's port connection (the base's select). Other `--parent 3`
differences in the equal cells: the `$unit` typedefs' parent and the part-select bounds of a
cloned assignment (golden at the part_select, the base unparented; the base's, untouched).

## 4. Held-out grids (cases under tests/probe/v11u647repro/cases, residues under residue/)

Every cell: golden, base and verified binary, both modes (`-parse` / `-elabuhdm`; ours default /
`--elabuhdm`; `--nobuiltin`), judged by the strict comparator, the unreached count and the
identity keys. Generators: `bin/mkgrid.py` (VA, VP, VK), `bin/mkgrid2.py` (VB); VL written by hand.

- VA (38, note 3): index form (unary, parenthesized, nested, call, system call, conditional,
  genvar / parameter / localparam / literal only, `+ - * / % << ^ &`), component (base, first and
  second middle of three, both), tail (whole, bit, part, indexed part up and down), statement
  (module level, always_comb / always_ff in a loop, initial, nested loop, if / case generate,
  function, port connection, two instances, interface, unpacked base, left side).
- VP (30, note 2): beside the path a sized literal, an unsized decimal, `'0 '1 'x 'z`, a parameter,
  a net, another path; `?:` each arm and the condition, `==`, `&`, `|`, `+`, a concatenation, a
  replication, a unary operation, none; two levels; parenthesized and cast fill; always_comb,
  always_ff; module level.
- VB (18): if / case generate with a signal, a literal, a parameter, a genvar; a loop's always
  with a parameter; port connections at module level and in a loop; a generate block's localparam;
  left sides; module-level bare left sides with and without a fill.
- VK (37, notes 4 and 5): always_comb, always_ff, initial, a child's output, a task's output, a
  partial continuous assignment, a wire and a variable written whole, an unpacked array port, an
  unused body net, inout, two inputs, a packed array port, a function argument and return, body
  variables, alias of alias, array of a typedef member, an enum beside a scalar, a one-bit and a
  signed typedef, a struct alias override, two type parameters, a relay through a parent's type
  parameter, the default package struct, two overrides two instances, a generate loop instance, a
  localparam of the type, a generate block net, a module struct holding a package struct (637), an
  interface's type parameter (641), a union, an output first, a control.
- VL (3): left sides at module level and in a loop's always_comb.

| grid | cells | golden differs from base | implementer EQUAL (d / e) | verified EQUAL (d / e) | converted |
|---|---|---|---|---|---|
| VA | 38 | 37 | 19 / 16 (6 crash) | 20 / 20 | 19 / 19 |
| VP | 30 | 30 | 19 / 23 | 27 / 27 | 27 / 27 |
| VB | 18 | 18 | 4 / 4 (1 crash) | 10 / 10 | 10 / 10 |
| VK | 37 | 35 | 26 / 25 | 26 / 25 | 24 / 23 |
| VL | 3 | 3 | 0 / 0 | 0 / 0 | 0 / 0 |
| PK, HP, HQ (implementer's) | 52 | 42 | 43 / 43 | 43 / 43 | 33 / 33 |
| TA, SG (implementer's) | 49 | 40 | 9 / 9 | 9 / 9 | 0 / 0 |

No cell EQUAL on the base or on the implementer's binary is not EQUAL on the verified one; no
residue has more differing dump lines than the base's (`gn <= gp` in every open cell).
82 strictly-EQUAL cells (both modes) moved to tests/probe/v11u647repro/cases with LAW files.

## 5. Note 6: the five unpredicted probe conversions, and Rggen

r11u255repro C/c09 and E/e07, v11u255repro C/vc02_arm_exprsel, r11v178repro hx/x08_genfor (the
path laws: an operator index on a middle component in a generate loop) and v11u305repro
VT/vt21_tp_ovr_pkgstruct (the copy law: a package struct overriding a type parameter) read
STRICT_EQUAL in both modes on the verified binary, with no reached key golden lacks and no
unreached object added: they are the laws' ground, not an accident of a wider predicate.
Rggen: the only operator index inside a dotted path in its sources is a port connection's
`register_if[6+7*i+6].value[...]`: the BASE of an interface array (not a struct member path, the
laws' ground) indexed by a genvar expression, which golden folds in an elaborated port connection
anyway (§ connConstIdxAbstain647v). Its databases in this gate are canonically identical to the
control's (`uhdm-strictcmp --canon-fullname 2`: STRICT_EQUAL, 323999 objects): no law fires there.

## 6. Switch identity (232 cells x 2 modes)

| switches | reference | identical |
|---|---|---|
| `R11U647_OFF=1` | the base binary | 464 / 464 |
| the three law switches together | the base binary | 464 / 464 |
| `R11V647_OFF=1` | the implementer's binary | 457 / 464 (the 7 others: both crash, the implementer's crash) |
| the seven verifier switches together | the implementer's binary | 457 / 464 (same 7) |

## 7. Residues (tools/probe/v11u647repro/residue; CLAUSES names each)

- elabHpMidOpIdxSel647: a module parameter read in an elaborated generate scope (golden names the
  path by its value) and a constant index in an elaborated port connection (golden folds it): the
  law abstains, the base's bytes. Index forms golden spells otherwise (`% << ^ &`, a call, a system
  call, a conditional, parentheses, a unary minus on an operand): the law abstains. A left side
  (another form in every view). The definition view's select under a concatenation / replication
  (pass 161) and of an interface's or an unpacked base's path (a34, a37): other causes.
- tpPkgAggCopyBare647: a relay to a child's type parameter (golden parents one more copy there,
  k04, k26), an unpacked array port (k09), `--elabuhdm` member reads (k06), and the base's other
  first differences (k05, k10, k14, k19, k30); 637's and 641's ground untouched (k24, k32, k33).
- The target's own residue (the implementer's): the parent of a generate-local variable's
  typespec and of the literal bounds under `?:` (the base's).

## 8. Gate prediction (written before the gate ran)

- uhdm2rtlil: struct_port_array_elem_member_partsel, default and testflags, to EQUAL (2).
- probe: the five conversions of section 5; 124 new cases (42 implementer, 82 verifier), all EQUAL.
- surelog: none. svtests: none.
- regressions: 0 in every stage.

## 9. Gate (frozen verified binary; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`)

Exit 0. Every mover as predicted:

| stage | regressions | conversions | other |
|---|---|---|---|
| probe | 0 | 5 (the five of section 5) | 124 new cases, all EQUAL |
| surelog | 0 | 0 | |
| uhdm2rtlil | 0 | 2 (struct_port_array_elem_member_partsel default, testflags: CMP_NOTEQUAL to CMP_EQUAL) | |
| svtests | 0 | 0 | changes 0 |

## 10. Content scan against the control sweep of the base

`scripts/content_scan.sh`: 333 pairs moved. 124 + 5 are the probe cases above; 2 the target row.
The other 202 are the rows whose databases embed the checkout path (UVM rows of the surelog and
sv-tests corpora, ApbSlave, ibex, prim_lfsr_perm, and one row the control has no database for):
rerun with the BASE binary in this worktree (`noise.sh` in the verifier's scratch: the harnesses
with `SLANG_UHDM` set to the base binary and a filter of those rows) and compared with this gate's
databases, `uhdm-strictcmp --canon-fullname 2`: 45 of 45 surelog / uhdm2rtlil rows and 156 of 156
sv-tests rows STRICT_EQUAL. The last, sv-tests' rsd (SURELOG_CRASH, no golden; too large for the
re-expanded walk): the verified binary rerun with the trace on writes no line of pass 647 and the
base binary's bytes. No open row's content moved.

## Landing check (master, land-change 1a)

The patch was verified on c00b8f0b6 and lands on the head after pass 645
(src/ExprEmit.cpp, src/ModuleEmit.cpp, src/law/LawState.h and
uhdm_main.cpp are written by both; it applied without a conflict; the
landing binary is built on that head).

Held-out grid on what the verifier's 232 cells left unvaried: every cell
of VA, VP and VB uses the same two typedefs at file level, the same loop
(`d` from 2 to 3) and the index `d-2`, and every VK cell the same
package and child. 27 cells, both modes, on the landing binary against
the base's, read by the list of all objects, `idnew.py` and, on seven
cells, `--parent 3`; the cells are under `landing/`.

- Where the structs are declared (g01 to g03): in a package and named
  qualified, in a package and imported in the module header, in the
  module's body with a variable as the path's base.
- The shape of the path's ground (g04, g16, g17): an ascending member
  range, a union as the indexed member, a path four components deep.
- The loop (g05 to g08, g19): from zero with `d+1`, descending, step
  two, two nested loops with `d+e`, an unnamed block.
- The index's leaves (g09 to g13): the genvar minus a module parameter,
  a parameter first with three leaves, a literal first, a sized literal,
  a based literal.
- The design (g14, g15, g18): the module twice with the parameter as the
  loop bound, three levels of hierarchy, two paths in one assignment.
- The copy law (c01 to c08): a package struct inside the package struct,
  a member typedef of another package, three instances with one
  override, the child two levels down, a header import with a bare
  override, non-ANSI ports, a type parameter without a default, two
  scalar typedefs beside a plain bit.

What the grid read:

- No cell is further from golden than the base: in all 54 readings the
  count of objects beyond golden and of golden's objects missing falls
  or stays.
- 20 cells reach STRICT_EQUAL in both modes: c01 to c06, c08, g01 to
  g08, g11, g15, g17 to g19.
- Not equal before and after, nearer golden: c07 (a type parameter
  without a default: all 72 missing objects of golden gained; the five
  objects beyond golden are the base's); g09, g10, g14 (a module
  parameter in the index: § genParamIdxAbstain647v abstains, two
  objects nearer); g16 (a union member, another cause first).
- g12 and g13 read STRICT_NOTEQUAL `fullname` where the base reads
  CMP_FAIL (objects beyond golden 11 to 3 and 14 to 7). Named residue:
  with a SIZED literal in the index (`d-2'd2`) one view keeps the base's
  select (at the index's position, the operation parented at the
  select) where golden has the law's form; with an UNSIZED BASED literal
  (`d-'h2`) golden parents the index at the select and the part-select
  bounds at the part-select, which is its form for a right side holding
  an unbased unsized constant (§ caCloneIdxAtSel647v): on golden an
  unsized based literal counts like `'0`; the law's predicate does not
  hold it. One `idnew.py` key in g13, default mode: that index
  operation at the path where golden has it at the select.
- `idnew.py` prints keys in 13 elaborated readings (g01 to g04, g06,
  g08, g11, g12, g15 to g19; four keys, six or eight with a deeper path
  or two paths): the path, its base reference, the law's select and the
  part-select under the two unreached copies of the loop's continuous
  assignment the BASE leaves (two `cont_assign` beyond golden before
  and after). Read key by key on g04 and g17: the base holds four paths
  with the unspaced name beyond golden (two reached and wrong, two under
  the unreached copies); the patched database holds two, under the
  unreached copies, in the law's form; the total of objects is the
  same (257 and 257 against golden's 208) and the objects beyond golden
  fall from 62 to 50. The base's leftover copies, the class of pass
  645's landing/a03; their content changed, their number did not rise.
- Parents (`--parent 3` on g04, g08, g17, g18, c01, c03, c05, both
  modes): c01 and c03 equal; the others differ in the parent of a
  file-level typedef or of an import_typespec, the base's difference in
  cells the laws do not write (g01 and g03, with the typedefs in a
  package or in the module, are equal with parents).

Clause pairs rerun on the landing binary, both modes: the first pair of
each law (14 cells; sources diffed). Two pairs varied more than their
property: q02 / q01 (the loop's bounds and the left side's index change
with the path's index) and b10 / a07 (the ports differ). Written clean
(`landing/X_x1_name_index` against `X_x2_op_index`: the index a name
against an operation, nothing else; `Y_y1_block_localparam` against
`Y_y2_module_param`: the index over the block's localparam against over
the module's parameter): golden differs across both (36 and 40 objects
in the default mode); x1 is equal before and after and x2 converts; y1
converts and y2 keeps golden's substituted value out of reach (not equal
before and after, two objects nearer). The other pairs differ in their
property alone, golden differs across each, the side the clause names
converts, and the control is equal before and after (pk04, q02) or
converts too (a20, p01) or is the named residue (a07, a11, b05).

### The landing gate

Full gate on the landing binary at the head after pass 645: exit 0,
`regressions=0` on all five stages. uhdm2rtlil 2 conversions
(struct_port_array_elem_member_partsel, default and testflags, to
CMP_EQUAL); downstream the same test from STATUS_DIFF to IDENTICAL;
probe 5 conversions (r11u255 C/c09 and E/e07, v11u255
C/vc02_arm_exprsel, r11v178 hx/x08_genfor, v11u305
VT/vt21_tp_ovr_pkgstruct: the five the verifier predicted) and 124 new
cases, all EQUAL; Surelog suite and sv-tests no mover. Content scan
against the control sweep: the two converted suite rows, the five
converted probe cases and the new cases, nothing else; no open row's
content moved. Byte comparison: Surelog suite 0 of 1252, uhdm2rtlil 2 of
3182, downstream 1 of 1595.
