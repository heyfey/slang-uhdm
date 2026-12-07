# Pass 615 verifier (v11u615repro)

Verifier of pass 615 (implementer: `tools/probe/r11u615repro/README.md`).
Base: 566f12eed (the branch head with pass 608), the implementer's patch
(written on 16652e87f) applied with `git apply -3`.

## Verdict

| law | verdict |
|---|---|
| § untypedOvValueSize615 | ACCEPT-WITH-FIX (two fixes, below) |
| § unitFileTypeNoNet615 | ACCEPT-WITH-FIX (one fix: an `include`d typedef / import) |

## 1. Reproduction

- The pristine binary is the base: with `R11U615_OFF=1` the implementer's
  binary (and the verified one) writes the pristine binary's bytes on every
  cell below (641 of 641 databases, probe-harness arguments
  `--single-unit --nobuiltin`); on the implementer's cases the pristine reads
  NOT_EQUAL where the patched one reads EQUAL (u05_s4d).
- The 281 census cases on the implementer's binary rebased on 566f12eed:
  143 NOT_EQUAL -> STRICT_EQUAL, 5 NOT_EQUAL -> STRICT_NOTEQUAL, 133 stay
  NOT_EQUAL: the implementer's numbers. The same on the verified binary.
- n11 (two files, typedef in the other one): golden, base and patched keep
  `logic_net w_t`; `R11U615_OFF=1` writes the base's bytes.
- Census causes, five cases each (first strict difference on the verified
  binary): B holds 5 of 5 (golden's io_decl `vpiExpr` default: r10uvm143
  g143_a_shapes, r11u213verify SF/f02, r11u477 CD/cd08, cd22, v11u223
  A/a05_ctor_static). D holds 4 of 5 (the signal's typespec is the bound
  type: r11u108 f5a20, r11u291 TB/b06, b33, v11u111 y69); v11u442 VM/vm06 is
  another face (golden lists the class typespec's `type_parameter`). Z: two
  sampled (r10uvm202 g202_e_head a case_stmt, v11u304 VT/vt21 a package
  int_var), singletons as the census says.

## 2. Attack grid (held out; generator `gen_grid.py`, 296 cells)

`gen_grid.py <root>` writes `<root>/<axis>/<cell>/dut.sv`; the 88 cells that
read STRICT_EQUAL on the verified binary and that the pass moves (or that
guard a break) were moved to `tests/probe/v11u615repro/cases/` with a `LAW`
file; the other 208 stay under `cases/` here.  Every cell was run through
Surelog, the pristine, the implementer's and the verified binary, judged by
uhdm-cmp + uhdm-strictcmp, by the fields of every elaborated param_assign
constant (size, value, decompile, const type, typespec) and by object
identity (idlist195: every object the patched database adds or drops
against the pristine one, looked up in golden).

Axes (what the template fixes and the cell that flips it):

| axis | cells |
|---|---|
| OV the FORM of the override, default `4'h4` (a typespec) | 48: signed / negative sized, x/z digits, `'0 '1 'x`, 1/32/33/64/65/80 bits, `-5`, `-32'sd5`, string, real, `1ns`, concat, replication, `+`, ternary, `$clog2`, `$bits`, `int'()`, `4'()`, `8'(-1)`, `<<`, unsized 36-bit, `'d2^32`, `'b1`, `'sh8000_0000`, `==`, `!`, `~`, `-'sd5`, octal, `1.0e10`, `$signed`, `$unsigned`, `2147483648` |
| OW the same 48 over a plain `4` default | 48 |
| OP the OPERATOR (`- / % ** & | ^ >> < && == != ~^ <<< &` reduction, `+` wrap / mixed / unsized, ternary same / mixed / unsized / false, `2+3`, `2*3`, `7-2`, `-(4'd3)`) over `4'h4` and `4` | 52 |
| OQ minimal pairs of the fix clauses | 8 |
| UB the BASE of an unsized based literal (`'b101 'b0 'o7 'sb11 'h0 'd0 'o17 -'b1 'b1x`) | 20 |
| DF the FORM of the DEFAULT (every literal base sized and unsized, real, string, expression, signed, negative, `'1`, `$clog2`, concat, cast, paren) x override `4'd5` / `5` / `8'h15` | 60 |
| LC WHERE the override stands: positional, instance array, defparam + instance, four instances of three forms + one default, two same, relay one / two levels, relay of `'d9`, relay of a default, relay `W + 1`, generate-for genvar, generate-if, interface, program, bind, a body `parameter`, two parameters, a reader width, a localparam reader, defparam alone | 20 |
| RF / RX references: untyped / int / ranged / logic localparam, package typed / untyped (scoped and imported), enum constant, struct member, `P + 1`, `-P`, `(P)`, `1 ? P : P`, a chain, 40-bit, real, `$bits(x)`, a localparam `4'd3 * 4'd3`, a relay `Q * 2`, a user function, a class specialization, `'sb1`, a localparam `'b1` | 24 |
| UM § unitFileTypeNoNet615: typedef / import in an `include`d file, module in an `include`d file, an `include`d class, forward typedef, interface type parameter, a module-local typedef of the same name, a module-header import shadowing a $unit typedef, two modules, a $unit explicit class import, a typedef of a class, a body `parameter type`, an overridden type parameter, an enum in a generate loop, `q_t [1:0]`, a typed value parameter beside | 16 |

Every cell has one child module, one or a few instances, the parameter
named `W` (`T` for types), and the single-file probe harness; multi-file
`--single-unit` is covered by n11 and the include cells.

### Breaks found on the implementer's binary (pristine right, patched wrong, or a value neither has)

| cell | golden | base | implementer |
|---|---|---|---|
| OV/o22 `1'b1 ? 4'd5 : 8'd6` | 4 | 4 | 8 |
| OW/o44 `4'd3 * 4'd3`, OP/p01-p04 `- / % **`, p21 | 32 | 32 | 4 |
| OP/p13 `4'd5 + 'd1` (over `4'h4`) | 4 | 4 | 32 |
| OP/p15 `1'b1 ? 'd5 : 'd6`, RF/r12 `1 ? P : P` (`P = 'd5`) | -1 | -1 | 32 |
| OP/p16 `1'b0 ? 8'd5 : 4'd6` | 4 | 4 | 8 |
| UB/b09 `-'b1` | 32 | 32 | -1 |
| OW/o31, UB/b02 `'b1`, `'b0`; OV/o28 `3'd7 << 2` | 1 / 1 / 32 | 32 / 32 / -1 | -1 / -1 / 3 (neither) |

Cause: "the width of slang's type of the value" is Surelog's size only
where Surelog's evaluator sizes the form as slang does. UHDM
`ExprEval.cpp` reduceExpr: `+` the larger operand size (an unsized based
operand is -1, so `4'd5 + 'd1` is 4), `- * / % ** << >> & | ^` 64 (32
after the fits-32 step), a conditional the selected branch's constant; and
Surelog's lexer makes `'b0` / `'b1` tokens of their own
(CompileExpression.cpp:682, size 1).

### Fixes (each switched; with the switch the implementer's bytes)

- `R11V615_OPSIZE_OFF` (src/ParamEmit.cpp, § untypedOvValueSize615's
  integer arm): the law abstains unless the override's form is one whose
  size Surelog's evaluator gives as slang does: a literal, a cast, a
  concatenation, a replication, a system call, a scoped name, a member
  access, `!`, a reduction, a comparison, `&&` / `||`, `-` / `+` / `~` of
  such a form, `+` of two such forms neither of which is unsized based, a
  conditional of two sized literals of one width, a reference to a typed
  parameter or to an untyped one whose value is such a form (followed
  through overrides like the unsized test).
- `R11V615_TICKB01_OFF` (same site, the unsized test): `'b0` / `'b1`
  (and a reference or negation reaching them) abstain.
- `R11V615_INCROOT_OFF` (src/ModuleEmit.cpp, § unitFileTypeNoNet615): the
  "same file" test compares the buffers the `include`s resolve to (golden
  UM/m01, m02, m15: no net for a typedef / import in an included file or a
  module in an included file; m16 an included CLASS keeps the net like n05).

### Grid result on the verified binary

| | cells |
|---|---|
| pristine wrong, verified STRICT_EQUAL | 95 (+ 143 of the census) |
| pristine wrong, verified STRICT_NOTEQUAL | 3 (+ 5 of the census) |
| pristine wrong, verified wrong, bytes moved | 45: 34 elaborated param_assign rows, size TOWARD golden in 34 of 34 (no field away); 46 objects dropped, golden lacks all 46 (the `$unit` type nets); 0 objects added |
| pristine wrong, unchanged | 97 |
| pristine right, verified right | 118 + 2 STRICT_NOTEQUAL unchanged |
| pristine right, verified wrong | **0** |

Coverage of § untypedOvValueSize615 on the held-out cells where golden's size
differs from the base's: the law writes golden's size in all but the named
abstentions (OV/o44 and the 64-bit operators over a typespec'd default,
OQ/q05 and the mixed / unsized conditionals over `4`, OQ/q06, `'b0` /
`'b1`, RF/r04 a scoped `pk::P`, the value faces o27 `8'(-1)` UINT:255,
o39 `$signed(4'hF)` INT:-7, o48 `2147483648`, o28 `<<`, which keep the
base's value with golden's size or abstain).
§ unitFileTypeNoNet615: of the 11 held-out cells where golden has no net
and the base mints one (UM/m01, m02, m03, m07, m08, m09, m10, m11, m12, m14,
m15), the verified law removes it in 11 (the implementer's law in 8: not
m01, m02, m15); m04, m05, m06, m13, m16 mint as golden does on both.

### Clause table

The implementer's `tools/probe/r11u615repro/CLAUSES` (the "width of the
value" line narrowed) plus `CLAUSES` here (the fixes' boundaries and
abstentions, with their pairs: OQ/q01 `+` / q02 `-` / q03 `*`; q07 `'b101`
/ q08 `'b1`; UM/m01 include / r11u615 UN/n11 another file).

## 3. Switch-off identity (641 cells: the implementer's 345 less n11, the 296 here)

| switches | equal to | cells |
|---|---|---|
| `R11U615_OFF=1` | pristine | 641 / 641 |
| `R11U615_UNTYPEDOVSZ_OFF=1 R11U615_UNITTYPENONET_OFF=1` | pristine | 641 / 641 |
| `R11V615_OFF=1` | the implementer's binary (rebased) | 641 / 641 |
| `R11V615_OPSIZE_OFF R11V615_TICKB01_OFF R11V615_INCROOT_OFF` | the implementer's binary | 641 / 641 |
| `R11U615_UNTYPEDOVSZ_OFF=1` alone | pristine | 595 (the 46 others are the cells the net law moves) |
| `R11U615_UNITTYPENONET_OFF=1` alone | pristine | 396 (the 245 others are the cells the size law moves) |

## 4. Gate

Predicted movers (written before the run): probe: the 143 census
conversions, the 5 census NOT_EQUAL -> STRICT_NOTEQUAL changes
(r11u170verify tu/u03, r11u590 O/tp_ust, v11u590 N/lpt_unitst, v11u108
brk/f5/b07, v11u245 K/k01), the implementer's 41 new cases and these 88 new
cases (only-fresh); uhdm2rtlil: `untyped_param_unsized_override` in both
modes; surelog and svtests: none.

Observed (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the frozen verified binary, every stage run):

    probe       regressions=0 conversions=143 changes=5 only-fresh=129 only-committed=0
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=2 (untyped_param_unsized_override, default and testflags)
    svtests     regressions=0 conversions=0 changes=0

The movers are the predicted ones (129 = the implementer's 41 + these 88).
The run's exit status was 1 for one reason only, read in its log: the clause
table check (`law_index.py --check`) refused line 5 of `CLAUSES` here, whose
clause text held a `|` (the bitwise-or operator) and so split into three
cases. The text was respelled ("bitwise and, or, xor"); `law_index.py
--check` now reads "law index current" (exit 0). No source, case or binary
changed after the run, so the stage results stand.

### Content scan (control: the sweep of 566f12eed)

`scripts/content_scan.sh`: 46829 pairs STRICT_EQUAL, 4 RAW_STRICT_EQUAL,
129 ONLY_SWEEP (the new cases), 363 NOT_EQUAL, 2 STRICT_NOTEQUAL (ApbSlave
in both modes, the known column noise of a worktree).

| moved rows | count | reading |
|---|---|---|
| probe, gate movers (143 conversions + 5 changes) | 148 | as predicted |
| probe, OPEN rows moved | 12 | all toward golden: r11u144 tq/d4 d5 d6 d8, r11u149verify tq/n06, r11u160 TP/t02, r11u213verify TC/c05, v11u206 A/a14 drop the `logic_net` of a `$unit` type golden lacks; r11u427 OT/ot11 (`B` size 4 -> 6, golden 6), XO/xo22 xo23 xo24 (three instances each, size 32 / 1 / 4 -> -1, golden -1); no field away, no object added |
| surelog suite | 7 | SimpleUVM, MiniAmiq, SeqDriver (both modes), Scoreboard: the pristine binary run in this worktree writes the gate's content (STRICT_EQUAL `--canon-fullname 2`): the worktree's `__FILE__` path, not the pass |
| uhdm2rtlil | 40 | 36 ibex / prim rows: pristine in this worktree STRICT_EQUAL to the gate (path noise); `untyped_param_unsized_override` both modes (the conversion); `packed_struct_array_fifo` both modes, an OPEN row: the one change is the dropped `logic_net work@packed_struct_array_fifo.d_t`, which golden lacks (toward; its downstream verdict may move at landing) |
| svtests | 156 | UVM and constraint rows (uvm, testbenches, chapter-16 / 18, generated uvm_classes / uvm-examples): a spread sample of 12 run with the pristine binary in this worktree, 12 of 12 STRICT_EQUAL to the gate (path noise) |

No suite row with an untyped-parameter override moved other than the
conversion: every other suite row the scan lists is the worktree's path.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 608, 614 and
613. 28 held-out cells (sources under `landing/`; goldens of Surelog
v1.95; judged by the lines the patched dump adds to or removes from the
base's dump against golden's, and by object identity). The verifier's
grid held one child, one parent and the single parameter `W` fixed;
these vary that.

- § untypedOvValueSize615, k01-k18: the overriding module instantiated
  twice (a literal override, a relayed untyped parameter with and
  without its own override, a relayed `int`), two parameters overridden
  together, a second parameter whose default is the overridden one, a
  dependent localparam in the body and in the header, the parameter
  used in a port range, typed and ranged neighbours in one override
  list, an ordered override with a defaulted second parameter, an
  interface instance, a generate-for (a literal, the genvar), one child
  three times (default, sized, plain), three levels of relay, a signed
  default, a bound instance, a parent localparam as the value. 15 from
  not equal to STRICT_EQUAL, 3 equal before and after (k03, k12, k16:
  the typed relay, the genvar value, the signed default: the law stays
  out).
- § unitFileTypeNoNet615, n01-n08, q01, q02: the parent twice, the
  child twice with one type override, the typedef written after the
  module, an enum, a `$unit` and a package type of one name, the child
  in a generate block, a plain vector typedef, a body variable of the
  type. 5 to STRICT_EQUAL (n01, n04, n06, n08, q01); n02, n05, n07 lose
  the net `work@child.d_t`, which golden lacks, and stay not equal on an
  older difference (distance 90 to 85, 57 to 54, 14 to 9 lines); n03
  and q02 unchanged.

A line the patched binary adds that golden lacks: 0. A line it removes
that golden has: 0 (the `vpiNet` / `vpiParent` / `vpiName` lines counted
below golden are the dropped net's own; golden has no net of that name
in the three cells). An object neither golden nor the base has: 0.
Right before and wrong after: 0.

Pairs rerun: u05 / u31 differ in `int` alone; u56 / u52 in the base of
the default's literal alone. The typedef-against-class pair n01 / n05
differs in the ports and the body too: q01 / q02 differ in the one
declaration (`typedef struct packed {...} C;` against `class C; int x;
endclass`, the child `#(parameter type T = C) (); T h;` in both): golden
mints no net `work@child.C` for the typedef and mints it for the class;
the law drops it in q01 (STRICT_EQUAL) and leaves q02 as the base wrote
it.

### The landing gate

Exit 0, `regressions=0` in the five stages, the movers the verifier's
gate read and no other: 143 probe cases to EQUAL (cases the pin move
had opened), 129 new probe cases, all EQUAL, five probe cases from a
structural to a strict difference; untyped_param_unsized_override to
equal in both modes, and its downstream verdict from DIVERGENT to
IDENTICAL. No Surelog-suite or sv-tests verdict moves;
packed_struct_array_fifo, the open row that loses a net golden lacks,
keeps its downstream verdict.

Bytes against the control sweep: 0 of 1242 Surelog-suite databases, 4
of 3132 uhdm2rtlil and 2 of 1570 downstream (the two tests above).

Content against the control sweep (`scripts/content_scan.sh`): moved in
160 probe pairs (the 148 gate movers and the twelve open rows of the
verifier's scan: eight drop a `$unit` net golden lacks, four move a
size to golden's) and in the four uhdm2rtlil pairs. No other pair moved
content; the 174 sv-tests pairs that differ in bytes alone hold the
path of their sweep directory.
