# Pass 621, verifier (v11u621repro): § constCallValueKind621

Verdict: **ACCEPT-WITH-FIX** (one law, § constCallValueKind621, three
verifier fixes under the law's pass: R11V621_RETJOIN_OFF,
R11V621_DIGITS_OFF, R11V621_CLASSFN_OFF).

Base 07cdd0197 (pass 619 landed between the implementer's base 318958a0e and
this one; the patch touches src/ParamEmit.cpp only and applied with
`git apply -3`). Direction everywhere: G / LHS = golden (Surelog v1.95), B =
the base binary, O / P = ours.

## 1. Reproduction

The implementer's 119 grid cells, both modes (default and `-elabuhdm` /
`--elabuhdm`), judged by `cell2.sh` (strict verdict of base and patched
against golden, `R11U621_OFF=1` byte identity, the object lists of base and
patched (`idlist`), `idnew.py`, and the param_assign constants field by
field: `pconst.py`): every number of the implementer's README reproduces
(85 cells EQUAL both modes; `R11U621_OFF=1` byte-identical to the base
binary on all 119 x 2; object lists identical, idnew 0 everywhere).

But six of the implementer's own residue cells already hold a constant
that is neither golden's nor the base's (FL b01r b02r i01r i02r l01r
l09r, the return form of a concatenation, a comparison and `->`): the
"every shape" return-form clause turned the base's (wrong) UINT into
another wrong constant (BIN at the return width where golden has the
operation unfolded, or BIN at one bit).

## 2. Attack grid (held out; `gen1.py`, `gen2.py`, `gen3.py`, P and B b37/b38 by hand)

| grid | axis | cells |
|---|---|---|
| B | function body forms: if/else and case with returns / stores of different kinds, early return in a loop, ternary, every comparison, `**`, `>>>`, `<<<`, `!`, `&x`, unary plus, `->`, `<->`, `inside`, concat, replication, `&&` / `\|\|` | 38 |
| L | flows through locals: while, do-while, repeat, for with a sum, a nested call, recursion, `$clog2`, `$signed`, casts (`int'`, `8'`, `unsigned'`), part / bit select of a local, a packed-element array, concat / replication stored, comparison feeding `*` / `+`, store to the function name after a local, static local with initializer, real operands, void helper | 40 (one illegal for slang) |
| T | the local's type: integer, int, int unsigned, longint, byte, shortint, logic [7:0], logic signed [7:0], bit [7:0], logic [31:0], reg [31:0], bit, logic; x 4 stores (`x*3`, `x\|3`, `5`, `x*-3`) | 52 |
| K | literal forms: `5_0`, `'d5`, `'h5`, `1'b1`, 5000000000, `64'd5000000000`, `'x`, `2.0`, a string, `-1`, `-'d1`, `-8'd1`, `5`, `'sd5`, `4'bz01`; x direct / return / `+ 1` / through a local | 60 |
| R | the return type: int, integer, int unsigned, longint, shortint, byte, bit, logic, logic [31:0], logic signed [31:0], bit [7:0], implicit, implicit [7:0], typedef of int, enum, time, real, integer unsigned; x 5 bodies | 90 |
| O | digits: values wider than a local or the return, unsigned returns holding a negative word, loops | 14 |
| S | where the call stands: typed parameter / localparam, untyped, an instance override, defparam, range bound, unpacked dimension, generate-if and generate-for, case item, continuous assignment, nested argument, enum value, struct pattern, an operand (`f(3) + 1`, `-f(3)`, `{f(3)}`), package, `$unit`, interface, class static, generate-block function, genvar argument, two instances with different overrides, a parent instantiated twice, automatic, module / package parameters read in the body, ranged and signed localparam | 37 (one illegal for slang) |
| P | parameters read in the body; the return form of a comparison per return type (logic, logic signed, reg, logic [31:0], implicit, bit) and operator (`==`, `<`, `!=`, `>=`, `===`, `==?`), one or two stores | 16 |

Every cell both modes; 464 cells x 2 = 928 judgements (B b37/b38 added last).

### What the implementer's binary did (pristine-right or -wrong, patched NEITHER)

| cells | what | G | B | implementer |
|---|---|---|---|---|
| B b01, b03, b07 | two returns of different kinds, the executed one not the textually last | UINT:1 | UINT:1 (EQUAL) | INT:1 — **right to wrong** |
| B b26-b30, b32-b35; FL b01r b02r i01r i02r l01r l09r | a returned comparison / concat / `->` / `<->` | BIN size 1, or the operation unfolded | UINT | BIN at the return width |
| T bit8_negmul, bit_mul, bit_negmul, logic1_mul, logic1_negmul, logic8_negmul; O o02, o03, o06-o11, o14 | a value through a narrower local, or wider than 32 bits | INT:-9 / INT:9 / INT:3000000000 (the unmasked 64-bit word) | UINT:247 / UINT:1 / UINT:0 | INT:247 / INT:1 / INT:-1294967296 |
| R intuns_retneg, integeruns_retneg, time_retneg; O o04, o12 | an unsigned predefined return holding a negative word | INT:-3 | UINT:4294967293 | INT:4294967293 (time: `INT:0` with decompile 18446744073709551613) |
| L l33 | `t = x * 2.0` | UINT:6 size 64 | UINT:6 | INT:6 |
| S s22 | a class static function | the call unfolded | UINT:21 | INT:21 |
| P p13, p15, p16 | `return x == 3` for a bit return; `===`, `==?` | BIN size 1; call | UINT | BIN size 8 |

No cell anywhere added an object: the object lists of base and patched are
identical on every cell, both binaries (idnew 0).

## 3. The fixes (all under pass 621; with each switch set, the implementer's bytes)

1. **R11V621_RETJOIN_OFF** — `return <e>;` is a store to the return
   variable in the model, and the call takes the kind every store to the
   return variable agrees on. When they disagree, or one is not modelled
   (a comparison, a concatenation, `->` ...), the law abstains and the
   base's arms decide, return form included. One shape outside the model
   keeps the implementer's return-form reading, where golden shows it: the
   only store to a four-state packed return (logic / reg, not bit, not a
   predefined integer) is `return a <cmp> b` with `==`, `!=`, `<`, `<=`,
   `>`, `>=`: BIN at the return width (P p06 p09 p10 p12 p14, FL l02r); a
   bit return (P p13) and `===` / `==?` (p15, p16) keep the base's bytes.
2. **R11V621_DIGITS_OFF** — the law changes the kind only; golden's digits
   are the unmasked 64-bit word that flowed, ours slang's value at the
   declared types. The kind is taken only where SrlgFold (the existing
   replay of Surelog's 64-bit fold, extended under a flag that only this
   check sets with `for` / `while` / `repeat`, increments, element stores
   to and reads of a local unpacked array, and `**`) evaluates the call
   and its word prints the very digits we write (INT signed, UINT
   unsigned). Elsewhere the law abstains. Pair: T logic8_mul (`x * 3`
   through a `logic [7:0]` local, law INT:9 = golden) vs T logic8_negmul
   (`x * -3`: golden INT:-9, ours would print 247: abstains).
3. **R11V621_CLASSFN_OFF** — a static function of a class: the model stays
   off (golden does not fold the call at all; the base's fold is a separate
   residue).

## 4. Results on the verified binary

| grid | cells x modes | base EQUAL | implementer EQUAL | verified EQUAL | implementer NEITHER/AWAY | verified NEITHER/AWAY |
|---|---|---|---|---|---|---|
| B | 76 | 32 | 36 (b37/b38 not run) | 44 | 24 | 0 |
| L | 78 | 24 | 42 | 42 | 2 | 0 |
| T | 104 | 52 | 92 | 92 | 12 | 0 |
| K | 120 | 30 | 54 | 54 | 0 | 0 |
| R | 180 | 85 | 127 | 127 | 6 | 0 |
| O | 28 | 0 | 2 | 2 | 22 | 0 |
| S | 72 | 8 | 34 | 34 | 2 | 0 |
| P | 32 | 6 | 22 | 18 | 8 | 2 (p11, see below) |
| FK FL FN FR FV (implementer's) | 238 | 106 | 170 | 170 | 12 | 0 |
| all | 928 | 343 | 579 | 583 | 88 | 2 |

The verified binary loses no cell the implementer's made EQUAL but three
(both modes): B b04 (`f = x * 2; if (x > 1) return 1;`) and P p07, p08 (a
comparison return after another store): disagreeing stores, the base's
bytes now (abstentions; golden follows the executed store). It gains B
b01, b03, b07 back (the base's EQUAL). P p11 (implicit 1-bit return,
`return x == 3`): the constant's value, size, decompile and const type are
golden's; the typespec ref golden has is missing in base and ours alike
(a residue of the base, nothing the law adds).

Coverage: of the cells (x mode) where golden shows the flowed kind and the
base is not EQUAL, the verified law makes 240 EQUAL (583 - 343); the
implementer's tests/probe cases (85) all stay EQUAL both modes.

Switch identity, every legal cell (462 x 2 modes): `R11U621_OFF=1` and
`R11V621_OFF=1` (the latter against the implementer's binary) byte for
byte; `R11V621_RETJOIN_OFF=1 R11V621_DIGITS_OFF=1 R11V621_CLASSFN_OFF=1`
the implementer's bytes byte for byte; `R11U621_OFF=1` the base's bytes.

## 5. Master's questions

- Return types (R grid): the law fires for int, integer, int unsigned,
  integer unsigned, longint, shortint, byte, time and a typedef of int (all
  predefined integers; typedef cells keep an unrelated strict residue). It
  abstains for bit, bit [7:0], logic, logic [31:0], logic signed [31:0],
  implicit, implicit [7:0], an enum and real (only the `&&` / `||` shape
  clause and the comparison return-form clause reach those). An unsigned
  return holding a negative word abstains (DIGITS).
- Where the call stands (S grid): `constCallEncoding` has ONE caller, the
  elaborated (top view) fold of a module parameter whose initializer is
  DIRECTLY a user call (`stripImplicitConv(*init)` is a Call). A typed
  parameter or localparam reaches it and the law does not move them (s01,
  s02, s36: base bytes); an override, a defparam, a range bound, an
  unpacked dimension, generate conditions, a case item, a continuous
  assignment, an enum value, a struct pattern and an operand (`f(3) + 1`,
  `-f(3)`, `{f(3)}`) never reach it (base bytes in every cell). A nested
  argument (`g(f(3))`) reaches it for `g` only. Package / `$unit` /
  interface functions and automatic functions: the law converts (s18, s20,
  s21, s27); a class static function: CLASSFN.
- `&&` / `||`: the BIN set at the site has no § name (block-2 commits
  0f4131832 / aa0fe59a2, before the law index). No probe case of an
  earlier pass reaches it with `&&` or `||`: every probe case whose text
  has a function and `&&` / `||` (190) was run with `R11U621_TRACE=1`, both
  modes; the "logical UINT" trace fires only on this pass's FL cases. So
  (b): the older clause was never measured on `&&` / `||` (and
  § constCallFoldAdjustSize63 measured `return v && 1` UINT:1 on its own
  arm, tools/probe/r10earl63repro/f5_earl63.sv). The comparisons
  themselves stay BIN (B b26-b30: golden BIN:1 size 1; both binaries keep
  the base's bytes on the return form).
- Literals and operands: an unsized decimal (`5`, `5_0`, 5000000000) UINT;
  `'d5`, `'h5`, `'sd5`, sized and x/z literals, a real and a string read
  Unknown (base bytes); `-1` is unary minus INT (K k10). A parameter read
  in the body reads Unknown (P p01 p02: base bytes; p02's golden INT is a
  residue, cause P2); a parameter as an operand of `*` takes the operator's
  kind (P p04, S s28 EQUAL).
- Instances and modes: two instances with different overrides and a parent
  instantiated twice convert (S s25, s26); a genvar argument (s24) is not
  equal on both binaries for another reason (no change by the law). Every
  cell was run in both modes.
- Cause S: not touched; `tools/probe/r11u621repro/cases/RB` unchanged.

## 6. Gate and content scan

Prediction (written before the run): probe regressions=0, conversions=0,
only-fresh=206 (this verifier's cases); surelog CONVERSION
ConstFuncNegRangeArray default and testflags, nothing else; uhdm2rtlil no
mover; svtests no mover (sv-tests' chapter-13 constant functions return
`int` from parameter reads and formals, which read Unknown, or set typed
parameters).

Gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary, after `python3 scripts/law_index.py`), exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=291 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
                CONVERSION ConstFuncNegRangeArray default CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION ConstFuncNegRangeArray testflags CMP_NOTEQUAL -> CMP_EQUAL
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Observed = predicted (only-fresh 291 = this verifier's 206 cases + the
implementer's 85, all EQUAL). Downstream not run (the master's landing
gate).

Law trace over every suite row (`R11U621_TRACE=1`, both modes, the gate's
command lines, fenced list): the law fires in ConstFuncNegRangeArray (INT,
the conversion), CompoundAssignRhsAlias (open: UINT, then "digits abstain"
on all five functions), EvalFunc (EQUAL: `log2_2` UINT, the base's own
encoding), FuncCase (EQUAL: UINT then "digits abstain") and Tnoc (open:
INT then "digits abstain"). None of the open ones moved in content (below):
the law writes the base's constant there.

Content scan (`scripts/content_scan.sh` against the control sweep of
07cdd0197): 48323 pairs differ in bytes; 47825 STRICT_EQUAL, 4
RAW_STRICT_EQUAL, 291 ONLY_SWEEP (the new cases), 203 moved: the
conversion (ConstFuncNegRangeArray, both modes) and 201 rows of the known
worktree-path noise (9 suite rows: SimpleUVM, MiniAmiq, SeqDriver,
ApbSlave (a column) both modes, Scoreboard default; 36 uhdm2rtlil ibex /
prim rows; 156 sv-tests UVM / testbench rows). Every one of the 201 was run
again with the PRISTINE binary in this worktree from its cmds.txt line
(`noise.sh`, all of them, not a sample) and reads STRICT_EQUAL
(`uhdm-strictcmp --canon-fullname 2`) against the gate's database: the
pass did not touch them. No open row moved; no uhdm2rtlil row moved its
database bytes while staying not equal (a downstream verdict cannot move).

## 7. Residues (ranked by cells)

1. Return-variable stores that disagree (B b02, b04, b05, b06; P p07, p08;
   FK k13): golden follows the executed store; the model does not execute.
   SrlgFold's `resultSource()` could name the executed store where it
   replays the body: the next step.
2. Digits: golden's unmasked 64-bit word (O o02-o12, o14; T bit / logic1 /
   bit8 / logic8 negmul; R intuns / integeruns / time retneg): the base's
   bytes now; the value golden writes is SrlgFold's word, a second law.
3. A returned comparison for an int or bit return (B b26-b30, P p13): golden
   BIN at ONE bit; concat / `->` returns (B b32-b35): golden keeps the
   operation.
4. Implicit 1-bit return (P p11; FN f13): the typespec ref golden has.
5. A class static function (S s22): golden keeps the call.

## 8. Files

`cell2.sh <cell> <base bin> <patched bin>` (needs IDLIST, an object
lister) judges a cell in both modes; `pconst.py` prints the param_assign
constants of a dump; `swid.sh` the switch identity; `gen1.py`, `gen2.py`,
`gen3.py` write the grids (`atk/`); P and B b37 / b38 were written by
hand (their cases are here). Cases EQUAL in both modes on the verified
binary: `tests/probe/v11u621repro/cases/` (206, LAW
`constCallValueKind621`); the rest: `cases/` here (139).

## Landing check (master, land-change 1a)

The verified patch on the head it lands on. 75 held-out cells (sources
under `landing/`), default mode and `--elabuhdm`, on the axes the
grids above vary least: the argument, the number of calls and
parameters, and the instance structure.

- a01-a13, b01-b10, c01-c15 (38 cells), one function body the base
  already writes as golden does (`t = x - 9; g = t * 2`): the argument
  negative, zero, sized, hexadecimal, large, an untyped and a typed
  parameter, an expression, two arguments in both orders, none, a
  default, by name; two parameters from one function, two functions,
  the same call twice, `parameter`, the parameter read by a second
  one, passed to a second call, used in a range and in an assignment,
  the function declared after the call; the call in a child (once,
  twice, twice with different overrides, in a generate-for, under a
  parent that is there twice), in a generate-for and a generate-if
  scope, the function in a package (qualified and imported), the
  parameter in a package, the function in `$unit`, in an interface,
  the call as an override, an automatic function, the old declaration
  style.
- v_a01-v_c15 (33 cells): the same cells with a body the base writes
  wrong (`t = x * 7; g = t`: the read of a local takes the kind of its
  store).
- q01-q04: the clause "every store to the return variable agrees",
  rerun on cells that differ in one property (the verifier's pair
  b37 / b02 differs in the `else`, in the second expression and in the
  first): `if (x > 1) return x - 2; else return x - 1;` golden INT, the
  law fires and the cell is equal; `... else return 1;` with the first
  branch executed golden INT, the law abstains (the base's UINT: the
  named residue); the same body with the other branch executed golden
  UINT; two literals golden UINT.

Read, both modes alike: the 38 cells of the first set hold the base's
bytes (34 equal, 4 not equal before and after). Of the second set 27
go from not equal to STRICT_EQUAL, 4 hold the base's bytes (a large
argument, the call in a generate scope, the call as an override), one
moves toward golden without reaching it (v_b05: `P` takes golden's
kind, `Q = P + 1` stays the base's UINT where golden writes INT: the
kind of a parameter read as an operand, cause P2 of the implementer's
census) and one was equal. No cell is further from golden.

Objects: the list of all objects is the base's in 140 of 142
cell-modes. In v_b08 (the parameter read by a continuous assignment)
the patched database has two objects FEWER than the base, a constant
and its ref_typespec: the base wrote the folded value twice, golden
and the patched binary write it once (default mode: golden 44, base
46, patched 44).

Pairs rerun: logic8_mul / logic8_negmul differ in `3` against `-3`
alone, p06 / p13 in `logic` against `bit` alone; b37 / b02 as above.

### The landing gate

Full gate (five stages) on the landing binary, exit 0, no regression
in any stage. Movers: ConstFuncNegRangeArray of the Surelog suite
converts in both modes; 291 new probe cases, all equal; no mover in
uhdm2rtlil, the downstream stage or sv-tests. Bytes against the
control sweep of the head: the two converted databases and no other
(Surelog suite 2 of 1242, uhdm2rtlil 0 of 3132, downstream 0 of
1570). Content scan over the four stages that keep databases: the two
converted rows and the new cases; no open row moved.
