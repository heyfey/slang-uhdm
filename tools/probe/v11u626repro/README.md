# Pass 626, verifier (v11u626repro)

Verifier of r11u626 (`tools/probe/r11u626repro/README.md`), on base 5c1edd50a
(the implementer's patch, written on 56cfb2266, applied with `git apply -3`;
it touches `src/ModuleEmit.cpp` only and needed no hand merge).

Direction everywhere: LHS, `<`, golden = Surelog v1.95; RHS, `>` = ours.

## Verdict

| law | verdict |
|---|---|
| § genTernArmReduced626 | ACCEPT |
| § genTernNetFolds626 | ACCEPT (two clause pairs replaced: the implementer's p11/p07 and p08/p16 vary two properties) |
| § genTernBoundArmKept626 | ACCEPT |
| § caFoldEncLogSize626 | ACCEPT |

No code change.  The clause table `tools/probe/r11u626repro/CLAUSES` is
amended: minimal pairs for the declaration-place clause and the net clause,
and five abstentions the held-out grid found (below).

## 1. Reproduction

* The patched binary is the build of this tree (md5 equal to the frozen copy
  the brief names).  With `R11U626_OFF=1` it writes the pristine binary's
  bytes on every cell below, so the pristine binary is the base.
* The implementer's 187 case directories (158 under `tests/`, 29 under
  `tools/`, `stray/x3` included), both binaries, default mode: 159
  STRICT_EQUAL on the patched binary (158 tests cases + x3), 28 not equal
  (exactly the 28 residues the implementer lists); pristine STRICT_EQUAL on
  10 of them, all still STRICT_EQUAL patched (T t17, t18 change bytes: the
  installed constant gains golden's parent).  Elaborated mode: 159
  STRICT_EQUAL patched, no cell equal on pristine reads otherwise.
* Objects (kind, name, line:col, parent kind, parent name) the patched
  database holds more of than both golden and pristine: none on the 187
  cells, either mode.

## 2. Switch-off identity

`R11U626_OFF=1`, and the four switches together
(`R11U626_TERNARMREDUCED_OFF R11U626_NETFOLD_OFF R11U626_BOUNDARMKEPT_OFF
R11U626_LOGSIZE_OFF`): byte-identical to the pristine binary on 187 x 2
modes (implementer) + 179 x 2 modes (this grid) = 732 databases each.
Each switch alone moves, on this grid (cells x 2 modes):
TERNARMREDUCED 89, NETFOLD 18, BOUNDARMKEPT 33, LOGSIZE 8.

## 3. Held-out grid (`gen_grid.py <out>`, 179 cells)

Built from the construct's axes, without the implementer's cases:

* U (63): the UNBOUND half, a gen-local `logic [31:0] q` in a named gen-if,
  module with a `K` parameter and an `L` localparam.  Varied: the selected
  SIDE (condition `1'b0`, arm in the false branch), the CONDITION form
  (`1'b1`, `1'b0`, unsized `1`, `(2 > 1)`, `L > 5`, `K`), nesting (inner
  ternary selected / not, in the true and the false arm), the arm FORM
  (sized DEC 16/33/64, HEX 1/8, OCT 12, `'0 '1 'x`, `8'bx1`, a string, a
  real, unsized based `'h1F` / `'d7`, signed `8'shFF`), every operator with
  mixed operand widths and orders (add 32+32 overflow, 8+8 overflow, 64+33,
  65+8, unsized+sized both orders, 1+1 bits, hex+unsized, sub to a negative,
  `**`, `%`, `/`, `<<` by a sized amount and overflowing, `>>>`, `^`, `&`
  reduction, `!=`, `===`, `>` mixed, `<` unsized, unary minus of DEC/HEX/
  unsized, `!`, `||`, `&&` inside an add), concatenations of mixed widths,
  `$bits(type)`, `$clog2(K)`, `K + 1`, `signed'()`; target types (`[3:0]`,
  `int`, `byte`, `logic`, `[63:0]`, `logic signed [7:0]`, `bit [15:0]`).
* L (57): where the assignment stands, three arms each (literal, add,
  false-side literal): gen-for, gen-case, three-deep nest with the target in
  the outermost block, an unnamed block, an interface, a child instantiated
  twice, a part-select Lhs, a concatenation Lhs, a struct-member Lhs, an
  unpacked element Lhs, the module's output port, a gen-local net with a
  child instance in the block, `always_comb` (procedural), an ancestor
  block's net, a module-body assignment, a net declaration assignment, a
  gen-for ancestor variable, a `tri` net, two assignments in one block.
* B (40): the BOUND half (module-body target): the false side, nesting,
  HEX/OCT narrower, equal and wider than the target, unsized based `'hF`
  `'d5` `'b101`, unbased `300` into 8 bits and `4294967295` into 4,
  unbased into `int` and into 64 bits, `8'd5` into `int`, 1-bit, `8'b1x01`,
  `'1`, a signed target, a signed literal, a `wire` and a `bit` target;
  condition a localparam, a package parameter, a genvar (gen-for, element
  target), an enum comparison, an overridden parameter of a child
  instantiated twice; an output-port target, a part-select target, a child
  instantiated twice, two folds in one block, a three-deep nest, an
  interface.
* N (8): `&&`, `||`, `!` folds: gen-local non-ternary at 8 and 1 bits, as
  the operand of an add, nested `!!`, a bound target, the module body, a
  module-scope ternary, a localparam initializer.
* Q (12): minimal pairs (below).

Every cell in both modes (`-elabuhdm` / `--elabuhdm`):

| | default | elaborated |
|---|---|---|
| golden differs from pristine | 152 | 152 |
| STRICT_EQUAL patched, of those | 109 | 115 |
| STRICT_EQUAL on pristine, not on patched | 0 | 0 |
| equal both, bytes moved | 9 (parent records 2 -> 1: the constant gains golden's `cont_assign` parent) | 9 (same) |

Not equal after the pass, default mode (43): each an abstention or another
cause, read against golden at the installed object:

| cells | first difference | class |
|---|---|---|
| L l07, l08, l09, l14 (12), Q q12 | golden installs the selected literal; ours keeps the ternary (a select / concatenation / member / element Lhs: law 23 reads a NamedValue Lhs only) | abstention, named |
| U u10, Q q10 (string), u27 (real) | golden installs the arm's constant; ours keeps the ternary | abstention, named |
| U u17 (65-bit add), u19 (`&` reduction), u30 (`^`), u38 (`signed'`) | caFoldEnc27 refuses the arm | abstention, named |
| U u13 `8'shFF` | moved toward golden (the literal, its typespec reference); left: the ternary operand's typespec in the definition | signed literal, as the implementer's t08 |
| U u23 `$bits(logic [12:0])` | moved toward golden (`UINT:13` at 64, parented at the cont_assign); golden's constant carries the `$bits` span (Surelog folds the type `$bits` at compile, the ternary operand is already a constant), ours none; the operand is our `sys_func_call` (base) | abstention, named |
| B b05-b07, Q q08 (unsized based literal into the bound half) | golden installs the literal (size -1) under the orphan clone; ours the law-22 mint | abstention, named |
| B b08, b10, bp01, bp02, bp09 (a localparam / package parameter / genvar / overridden parameter / enum constant read) | the law-22 mint stays | the implementer's parameter abstention |
| B b30 (`8'shF0`) | signed literal | the implementer's abstention |
| L l03 (3), B bp07, Q q02, q04 (a target two or more scopes from the assignment) | Rhs now golden's; the Lhs `vpiActual` differs (ours binds a variable golden leaves unbound in l03; golden binds the module-body variable ours does not in bp07/q02/q04) on pristine and patched alike; all six STRICT_EQUAL in the elaborated mode | another cause |
| B bp04, bp08 (part-select target, interface) | unchanged bytes | another cause |
| N n03, n04, n08 (module scope, localparam) | golden `UINT:1` at the target width; ours `BIN:1` at 1 | another site, not this pass |

Objects the patched database holds more of than golden and pristine
(kind, name, line:col, parent): two cells, both elaborated mode only:

* U u11 (`1'b1 ? 'h1F : 8'd0`), u12 (`'d7`): one extra `constant 5:23` with
  parent `cont_assign`, unreached (the compared trees are STRICT_EQUAL, the
  parent comparator reads only the known `logic_typespec` record).  An
  unsized literal has `VpiSize() == -1`, so `constant::DeepClone` copies it
  into the elaborated cont_assign and `UhdmAdjuster::leaveConstant` then
  installs a size-64 clone and leaves that copy behind.  The pristine
  binary leaves exactly the same extra object on the plain
  `assign q = 'h1F;` in the same scope (golden 2 parented constants, ours 3,
  both binaries: verifier cell `X x01`, not committed), and in these two
  cells the pristine binary had its own object golden lacks (the
  location-less `INT:31` mint).  Named residue of the base's elaborated
  pipeline, no worse than the base; not this pass's object.
* U u23: the location-less constant now parented at the cont_assign (the
  same object as pristine's, re-parented, see above).

Coverage: of the cells where golden installs the reduced arm (the U, L, Q
cells whose golden differs from pristine at the Rhs, both halves), the
patched binary reproduces it in 109 of 152 (default) and 115 of 152
(elaborated); every miss is one of the abstentions above.

What every cell shares (and the cell that flips it): one top module named
`dut` (L l06, l05, B bp02, bp05, bp08 put the construct in a child, twice,
and in an interface); a named gen-if block (L l01, l02, l04, l17 gen-for,
gen-case, unnamed); a constant condition (U u45/u46 parameter conditions,
B b08-b10 and bp01/bp02/bp09); the selected arm on the left (U u01, u02,
u05, B b01, b29, L *_fls); one assignment per scope (L l19, B bp06); an
`output` port reading the target (L l03, l04, l13, Q cells read nothing).
Not varied: a `defparam` override, a `bind`, a configuration.

## 4. Clause table: changes to the implementer's

* `genTernNetFolds626`, declaration place: the pair p11/p07 varies the
  declaration's place AND removes the inner block `h`; p08/p16 varies the
  place AND the reading `g.lv` / `lv`.  Replaced by Q q05/q06 (own-scope
  net), q01/q02 (an ancestor's variable) and q03/q04 (an ancestor's net):
  each pair moves one declaration line and nothing else; golden installs
  the literal at the cont_assign on the gen side and under the orphan clone
  on the module side (q02, q04 are residues in the default mode only for
  the Lhs binding above, STRICT_EQUAL elaborated).
* New abstentions: a select / member Lhs (Q q11 converts, q12 does not); a
  string or real arm (Q q09 / q10); an arm caFoldEnc27 refuses (U u19, u30);
  a `$bits(type)` arm (U u23); an unsized based literal on the bound half
  (Q q07 converts, q08 does not).

## 5. Cases

`tests/probe/v11u626repro/cases/` (136): the cells STRICT_EQUAL on the
patched binary in the default mode, each `LAW` naming the laws its trace or
its switch showed moving it, the controls (`always_comb`, module body, net
declaration assignment, fill arms) the law they fence.
`tools/probe/v11u626repro/cases/` (43): the residues above.

## 6. Gate

Predicted movers (written before the run): probe: the implementer's 55
conversions (r11u22 c02; r11u23 14; r11u27 Ua21, Ua22, X05; r11v22 13;
r11v23 24), only-fresh = 158 (r11u626) + 136 (v11u626) = 294; surelog,
uhdm2rtlil, svtests: none.

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
patched binary, after `scripts/law_index.py`: exit 0.

    probe:      regressions=0 conversions=55 changes=0 only-fresh=294 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0
                (BOTH_REJECT=330 DIFFERENT=173 EQUAL=1786 SLANG_ONLY=1
                 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1 of 2346)

The 55 conversions are exactly the implementer's list; the only-fresh rows
are the 158 + 136 new cases.  As predicted.  No uhdm2rtlil row's database
moved (below), so no downstream verdict can move.

## 7. Content scan

`scripts/content_scan.sh` of this gate against the control sweep of
5c1edd50a: 48441 STRICT_EQUAL, 4 RAW_STRICT_EQUAL, 294 ONLY_SWEEP (the new
cases), 254 NOT_EQUAL, 2 STRICT_NOTEQUAL (ApbSlave, a column: known noise).
Of the 256: 55 are the probe conversions (exactly the gate's list), 45
suite rows (surelog: four UVM rows and ApbSlave, both modes; uhdm2rtlil:
the ibex rows and prim_lfsr_perm, both modes) and 156 sv-tests rows (UVM
and constraint rows).  The pristine binary rerun in this worktree with each
row's gate command: all 45 suite rows byte-identical to this gate's
database, and a sample of 20 of the 156 sv-tests rows (every eighth)
STRICT_EQUAL under `uhdm-strictcmp --canon-fullname 2`: the checkout-path
noise, not this pass.  No open row's content moved.

## Landing check (master, land-change 1a)

The verified patch on the head it lands on (one landing after the
verifier's base; src/ModuleEmit.cpp merged without a conflict). 32
held-out cells (sources under `landing/`), default mode and
`--elabuhdm`, on what the grids above vary least: where the ternary
stands in the right side (alone, in parentheses, as an operand of an
add, two ternaries, inside a concatenation), the condition (a literal
0, a comparison of literals, a wide literal, a signal, a parameter),
an arm that is a signal (selected and not), the same literal in both
arms, a plain and an unsized based literal, the widths of target and
arm (8 and 8, 8 and 32, 64 and 8), the logical operators (inside a
ternary, a lone `!`, three `||`, with a signal), two assignments to
two variables in one scope, a generate-for (a literal condition and a
genvar condition), a child instantiated twice, two generate blocks
assigning two module variables, a net declaration assignment, and the
bound half with a plain decimal and with `&&`.

Read, both modes alike: 22 cells go from not equal to STRICT_EQUAL, 8
are equal on the head and stay, 2 keep the head's bytes (two
ternaries in one right side, a ternary inside a concatenation: the
law does not fire, named residues). No cell is further from golden.
The landing binary writes the bytes of the verifier's binary in all
64.

Objects: `idnew.py` prints nothing in default mode. In the
elaborated mode it prints one key in two cells, u01 (`1'b1 ? 'h1F :
32'd0`) and u02 (`'d7`): `constant 4:24 ^cont_assign`, the object the
verifier names above. Counted: golden 112 objects, head 121, patched
123; keys beyond golden 12 on the head and 12 patched (the head's
location-less constant is gone, the unreached copy stands in its
place); golden's keys we lack 3 on the head, 1 patched. The head
leaves the same unreached copy for `assign lv = 'h1F;` without any
ternary (u03: head and patched the same bytes). So the cell is no
further from golden than the head wrote it, by verdict and by count;
the copy is the elaborated pipeline's (an unsized literal is cloned
into the elaborated assignment and the adjuster installs a sized
clone beside it), a residue of the base that this law makes visible
in two more shapes. It lands named (the user's rule: a residue no
worse than the base does not hold a landing) and belongs to the
removal of unreached objects in the elaborated mode.

Pairs rerun: t01 / t12 differ in the selected arm alone, q03 / q04
in the line the net is declared on alone, w32_dec8 / w32_add in the
arm alone, n01 / n13 in `&&` against `&` alone.

### The landing gate

Full gate (five stages) on the landing binary, exit 0, no regression
in any stage. Movers, as predicted: 55 open probe cases convert
(r11u22 1, r11v22 13, r11u23 14, r11v23 24, r11u27 3) and 294 new
ones are equal; no mover in the Surelog suite, uhdm2rtlil, sv-tests
or the downstream stage. Bytes against the control sweep of the head:
no database of the Surelog suite, of uhdm2rtlil or of the downstream
stage moved. Content scan over the four stages that keep databases:
the 55 converted cases and the new cases; no open row moved.
