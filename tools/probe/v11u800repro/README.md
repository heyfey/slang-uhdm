# Pass 800, verifier (v11u800repro)

Verdict: **ACCEPT** for both laws, no fix.

- § emptyForkJoinTail800 (`R11U800_EMPTYFORKJOIN_OFF`): ACCEPT.
- § sharedRetBinUnsignsIntTs800 (`R11U800_RETBINUNSIGN_OFF`): ACCEPT.

Base: the pushed head 2386ab7e95 (pass 796 landed). The implementer's patch, moved by the master onto that base, is applied unchanged. Both binaries were measured: the base binary is the master's landing build of the base, the patched one is the tree's build. Each cell was judged in both views (`-parse`, `-elabuhdm`) by golden v1.96, base and patched. Each cell's checks:
- exit status of our binary, of `uhdm-dump` and of both comparators;
- determinism (two runs give the same bytes);
- the per-object typespec measure (tsobj and objmeasure);
- keys (kind, name, parent kind) whose patched count is above both golden's and the base's.

Over every cell below, no key rose above both golden's and the base's count, and no typespec moved away from golden. The pass writes 0 objects or fields that golden lacks or holds otherwise.

## 1. The merge (item 1)

46 cells, both views:
- the implementer's 24 cases;
- its 4 residue cells (h13, h14, h17, h18);
- the 12 converted baseline cases;
- L_u1_it, a_intret, r11u273 FR/f03_unb1_int;
- v11u599 residue/s_fork_2;
- v131_a_faces and v131_i_decl.

| | parse | elab |
|---|---|---|
| the 12 conversions, base | CMP_FAIL | CMP_FAIL |
| the 12 conversions, patched | STRICT_EQUAL | STRICT_EQUAL |
| the 24 own cases, patched | STRICT_EQUAL | STRICT_EQUAL |
| L_u1_it, a_intret, f03_unb1_int (dump lines from golden) | 22 to 21 | 48 to 47 |
| s_fork_2 | CMP_FAIL to STRICT_EQUAL | CMP_FAIL to STRICT_EQUAL |

In the three cells that move toward golden, the only change is the removed `vpiSigned:1` of the return int_typespec. In s_fork_2 the only change is `vpiJoinType:1`; the rest of the dump difference is the order of the unreached tail.

The implementer says the four rgg8 cells still differ at uhdm-cmp in the elab view. On this base, with the strict comparator, all four read STRICT_EQUAL in the elab view as well.

Exit status 0 everywhere.

Switch-off identity:
- `R11U800_OFF=1` gives the base's bytes on 46 of 46 cells, in both views.
- `R11U800_EMPTYFORKJOIN_OFF` leaves exactly the 13 law-2 cells moved.
- `R11U800_RETBINUNSIGN_OFF` leaves exactly the 17 law-1 cells moved.

Each switch alone isolates its law.

Neighbours of passes 794, 795 and 796 and their verifiers keep the base's bytes on the patched binary (part of the 1342-cell byte run of item 6).

## 2. Law 1 against pass 131's grids (item 2)

The cells:
- tests/probe r10v131repro (9 cells);
- tests/probe r10uvm131repro (g131_a, c, d, e);
- the tools/probe arms g131_b_homes.sv, v131_d_homes.sv, v131_j_edge.sv and v131_k_null.sv, copied to cells.

Patched, every one of them reads STRICT_EQUAL in both views. Every cell where the base suppressed the tail moved to golden: the 8 conversions, v131_d_homes (CMP_FAIL, gp 36 to gn 28, golden's join types and end labels; the rest is outside the fork) and v131_j_edge (CMP_FAIL to STRICT_EQUAL).

No cell remains where golden v1.96 leaves an empty fork's join type or end label unwritten, so nothing of pass 131's suppression is still true on v1.96. The cells without an empty fork keep the base's bytes: g131_b_homes, v131_k_null, v131_a_faces, v131_i_decl, and the g131_a and d arms.

Pass 131 has no switch of its own. With § emptyForkJoinTail800 on, `joinTailSeen131` is always true, so the 131 gate (the join type on named_fork and fork_stmt, and the end label on named_fork) is dead code in the default build. It is reached only under `R11U800_EMPTYFORKJOIN_OFF`. The span half of parBlockJoinTailAfterFirstItem131, the named_fork span from the `fork` token, is a separate statement and stays live and right. Whether to remove the dead gate is the master's decision.

Surelog v1.96 CompileStmt.cpp:407-475 shows the same:
- the end-label search now starts at `tempItem = item`;
- the compile loop has `isJoin(item)`, so an empty fork stays on its join keyword.

## 3. Law 1's predicate (item 3): grid tests/probe/v11u800repro/cases/E (20 cells), all STRICT_EQUAL in both views

| cell | what it varies | base | patched |
|---|---|---|---|
| e01 | `fork : n ; join_any : n`, `fork ; join_none` (a null statement) | equal | equal (slang's item list holds the `;`, the base already writes the tail) |
| e02 | only a variable declaration, named and unnamed | equal | equal |
| e03 | only a nested empty fork, named and unnamed | CMP_FAIL | equal |
| e04 | only an empty begin-end, named and unnamed | equal | equal |
| e05 | the statement-label form `lb: fork join_any`, `lc: fork join_none : lc`, `ld: fork join : ld` | CMP_FAIL | equal |
| e06 | `always @(posedge c) fork : q join_any : q`, an unnamed fork in an always | CMP_FAIL | equal |
| e07 | a function with `join_none`, named and unnamed | CMP_FAIL | equal |
| e08 | a class task (join, join_any, join_none) and a class function | CMP_FAIL | equal |
| e09 | the branches of an if without begin-end | CMP_FAIL | equal |
| e10 | case items, the default included | CMP_FAIL | equal |
| e11 | the bodies of repeat, for and while loops | CMP_FAIL | equal |
| e12 | after `disable fork` and `wait fork` | CMP_FAIL | equal |
| e13 | a generate-if and a generate-for of three iterations, with an instance of a module holding an empty fork | CMP_FAIL | equal |
| e14 | forks with one item and with two (law 131's own controls) | equal | equal (base bytes) |
| e15 | an interface | CMP_FAIL | equal |
| e16 | a non-empty fork that holds empty ones | CMP_FAIL | equal |
| e17 | forever in an automatic task | CMP_FAIL | equal |
| e18 | a program | CMP_FAIL | equal |
| e19 | only `automatic int k = 3;` | equal | equal |
| e20 | named forks of the three joins, no end labels | CMP_FAIL | equal |

In every moved cell, vpiJoinType (join 0, join_none 1, join_any 2), the end label, the span and the parent are golden's.

Coverage: of the cells where golden writes an empty fork's tail, the law reproduces it in all of them: 15 of my cells, 10 of the implementer's and 10 of pass 131's.

What all the cells have in common, and the cell that flips it:
- one file: kept, and law 1 reads the syntax only;
- the module `initial` home: e06, e07, e08, e15, e17 and e18 flip it;
- a label equal to the begin label: e05 uses the statement label;
- an unnested fork: e03 and e16 flip it.

## 4. Law 2's predicate (item 4): grids K, L and M

Same template as the implementer's h01: `module m(input logic [7:0] a, output logic [31:0] o)` with `function automatic int f(logic [7:0] address)`, inside a `dut` with one instance. A cell named "cleared" is one where golden clears the return int_typespec's vpiSigned.

| axis | cells | golden | patched |
|---|---|---|---|
| literal | k01 `4'sb0101`, k02 `'b1`, k07 `40'b1` | cleared | cleared (k01, k02 equal; k07 toward golden, its size is another rule) |
| literal | k03 `3'o7`, k04 `32'd5` | kept | kept (k04 equal; k03 has another first difference) |
| literal | k05 `'1` | cleared | cleared; the residue is the implementer's folded `'1` rule |
| literal | k06 `2'b1z` | x/z boundary as h17 | base bytes |
| return type | k10 int unsigned, k11 shortint, k12 longint, k13 byte | no int signed bit to clear | equal, base bytes |
| return type | k17 `int signed` | cleared | cleared, equal |
| return type | k14 logic vector, k16 enum | not an int_typespec | base bytes |
| return type | k15 typedef of int | cleared | cleared; the residue is a span of the return variable |
| left side | k24 int (keeps), k25 int unsigned (clears), k26 typedef logic (clears), k62 typedef signed logic (keeps), k28 bit signed (keeps), k29 integer (clears), k63 byte (clears), k60 struct packed (clears), k61 struct packed signed (clears) | as listed | the same, all equal |
| left side | k66 `wire signed [31:0]` and k67 `wire [31:0]` | both clear (the sign stands on the net, not on its logic_typespec) | the same, equal |
| left side | k64 an untyped `output o`, k68 an `int unsigned` port, k74 a signed port (keeps), k75 `wire logic` port | as listed | the same, equal |
| left side | k27 a 4-bit left side, k69 `assign #1`, k70 drive strengths, k71 two assignments in one statement (one signed) | cleared | cleared, equal |
| left side | k20 concatenation, k21 struct member, k22 bit select, k65 an implicit net | kept (untyped) | base bytes |
| home | k32 `$unit` function | cleared | cleared, equal |
| home | k30 interface, s11 package (as h14), k31 class static | k30 and s11 cleared, k31 kept | base bytes: abstention, no share by pass 273 |
| return form | k42 static function, k43 no argument, k73 a parameter argument, k79 a statement before the return | cleared | cleared, equal |
| return form | k41 two returns with a variable argument | kept, not folded | equal, base bytes |
| return form | k40 assignment to the name, k76, k77 and k82 two returns with a constant argument, k78 a local variable, k83 a call through a second function | cleared | base bytes: abstention, no share by pass 273 |
| place | k50 an instance in a generate-for of three | cleared | cleared, equal in both views |
| place | k51 a call in a generate-for, k52 and k53 in a generate-if, k23 a net declaration assignment | k52, k53 and k23 cleared | base bytes: abstention |
| place | k72 `f(a) + 0`, k81 a parameter | | k81 moves toward golden through its own `assign o = f(a)` |

Coverage, over the cells of my grid where golden clears the sign:
- the law reproduces it in 38 cells;
- it abstains in 11 cells (k23, k30, k40, k52, k53, k76, k77, k78, k82, k83, s11), plus k81's parameter reader;
- in every abstention cell, ours keeps the base's bytes and does not fold through fnRetLitRhsSharesDefConst273.

The rule Surelog applies there is the same adjustSize, but on a fold that ours does not share. These cells are residues of pass 273's reach, not of this law. In no cell does the law clear a bit that golden keeps.

## 5. The shared typespec (item 5): grid S, all STRICT_EQUAL in both views

| cell | readers | golden | ours |
|---|---|---|---|
| s01 / s02 | `assign o` unsigned and `assign q` signed, both orders | 1 int_typespec (4:22), unsigned | the same |
| s03 | continuous unsigned + `always_comb r = f(a)` | 1, unsigned | the same |
| s04 | continuous SIGNED + procedural | 1, signed | the same (base bytes) |
| s05 / s06 | two instances; type parameter override makes one left side signed, both orders | 1 (3:22), unsigned | the same |
| s07 | two instances, width override (W = 32, 16) | 1 return int_typespec, unsigned (plus 3 `parameter int W` typespecs, signed) | the same |
| s08 | `f = 0;` assignment to the return variable, a call in an initial | 1, unsigned | the same |
| s09 | three left sides: signed, int, unsigned | 1, unsigned | the same |
| s10 | two functions, signed and unsigned readers | each function's own int_typespec cleared or kept by its own readers | the same |
| s12 | two instances, both left sides signed | signed | the same (base bytes) |
| k71 | `assign o = f(a), p = f(a);` with p signed | unsigned | the same |

Golden holds ONE int_typespec for a function's return type, in both views and for every instance. adjustSize only ever clears the bit, so one typed, unsigned, folded continuous reader clears it for every reader: the return variable, the call sites, a signed left side, a procedural reader and every instance. Order and instance do not matter. A signed reader never sets the bit again.

Ours does the same on the same single object. Every reference to it reads equal under the strict comparator, so the bindings are golden's. No cell keeps a sign that golden clears, and no cell clears one that golden keeps.

## 6. Neighbours (item 6)

1342 probe case directories and 100 further probe `.sv` files with a `fork` or a based binary return, both views, base against patched bytes:
- every case directory of passes 131 (both numbering schemes), 273, 599, 794, 795 and 796 and their verifiers;
- r10rgg8repro;
- every dut.sv with `fork`;
- every dut.sv with `return <n>'b...`.

| result | count |
|---|---|
| SAME, in both views | 1322 |
| NODB on both binaries (slang rejects, exit 3) | 5 |
| exit 4 on both binaries | 1 |
| DIFF | 18 cells, plus 2 non-dut files |

The 18 DIFF cells are the 12 conversions, L_u1_it, a_intret, f03_unb1_int, s_fork_2, and the arms v131_d_homes and v131_j_edge (counted among the 1342 through the copied arm cells and as the 2 non-dut files). Each moved toward golden by the law's fields only, 0 objects above.

## 7. Suite rows (item 7)

The corpus sources were searched (Surelog tests and UVM, uhdm2rtlil tests, sv-tests, comments stripped):
- An empty fork (`fork [: n] join*` with nothing between): 4 files. Opentitan i2c_if.sv is in rows slang rejects. sv-tests 5.6.2--keyword_forkjoin is rejected by slang on both binaries. hdlconvertor p765 and uvm_alu_config_analysis are both run.
- `function ... int` with a binary-literal return read by a continuous assignment: 0 files.

Before the gate, base and patched were run on the rows' own command lines, two at a time:
- BuildUVMPkg, MiniAmiq, SimpleUVM, Scoreboard, SeqDriver, ApbSlave, YosysMarlann, YosysRiscv and YosysVerx, in default and testflags;
- p765.

19 row-mode pairs, every one byte-SAME. The other UVM rows (relative source paths) are covered by the gate and the content scan below.

## 8. The master's held-out cells (item 8)

| cell | view | golden / base / patched |
|---|---|---|
| y01 | parse | patched STRICT_EQUAL (base CMP_FAIL, gp 15) |
| y01 | elab | patched STRICT_EQUAL (base CMP_FAIL, gp 24) |
| y02 | parse | CMP_FAIL before and after, gp 292 to gn 290 |
| y02 | elab | CMP_FAIL before and after, gp 486 to gn 484 |

In y02 the patched binary clears exactly golden's two return int_typespecs: sub's f_bin (7:22) and top's g_bin (40:22). Golden keeps f_sbin (10:22, read by a net declaration assignment), f_dec, f_integer and f_vec, and ours does the same.

Left in y02, all base bytes:
- p::pk_one (2:22), the package abstention h14: golden has 1 of 2 copies signed, ours 4 of 4;
- a spanless int_typespec.

Keys above both golden and the base: 0 in both cells and both views.

## Residues (tools/probe/v11u800repro/cases), ranked

1. A fold that fnRetLitRhsSharesDefConst273 does not share, while golden clears the sign:
   - K/k23 net declaration assignment;
   - K/k30 interface;
   - K/k40 assignment to the function name;
   - K/k52 and K/k53 generate-if;
   - M/k76, k77 and k82 two returns with a constant argument;
   - M/k78 a local variable;
   - M/k83 a nested call;
   - L/s11 a package function (h14).

   The first difference is the fold itself: golden has a constant, ours a func_call.
2. The folded `'1` (K/k05) and the width of a wide binary literal (K/k07 size 40 against golden's 32).
3. K/k15 (typedef of int): the return variable's span (2:11 against golden's 4:22).
4. Neither law reaches these; base bytes:
   - K/k03, k06, k14, k16, k20, k21, k22, k31, k51;
   - L/k65, k72, s13;
   - M/k81.

## Surelog bugs

None found that the LRM decides. golden clears an `int` return type's vpiSigned through a shared object because an unsigned left side reads a binary literal. The return type `int` is signed by 6.11.1, but the UHDM field is Surelog's own bookkeeping and no LRM clause names it. A byte left side, signed by 6.11.1, counts as unsigned in adjustSize (k63). Both are quirks of the specification, reproduced.

## Gate

The prediction, written before the gate:
- probe: `regressions=0`, 12 conversions (the implementer's 12), 0 changes, only-fresh 89 (the implementer's 24 and my 65 cases, all EQUAL);
- surelog, uhdm2rtlil, svtests: 0 movers.
- content scan:
  - the 89 new cases;
  - the 12 conversions;
  - L_u1_it, a_intret and r11u273 FR/f03_unb1_int toward golden;
  - t07 and tnoc as the known noise.

The gate ran on verified.bin (md5 f12906bc62757d7a9edffc628ca9f050, the tree's build; no source change by the verifier) with stages probe, surelog, uhdm2rtlil and svtests. Exit 0.

| stage | result |
|---|---|
| probe | `regressions=0 conversions=12 changes=0 only-fresh=89 only-committed=0` |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

- probe: the 12 CONVERSION lines are exactly the predicted 12. All 89 fresh rows read EQUAL, strict column equal.
- svtests: the one TIMEOUT, uvm_tb_build_ss_tb, is TIMEOUT in the baseline and in the control as well.

The movers are exactly the prediction.

Content scan against control/base796 (`scripts/content_scan.sh`): 104 rows moved in content, exit 1 as usual. They are:

| rows | what |
|---|---|
| 89 | ONLY_SWEEP: the new cases |
| 12 | NOT_EQUAL: the conversions |
| 3 | NOT_EQUAL, the predicted moves toward golden: L_u1_it, a_intret and r11u273 FR/f03_unb1_int. Each removes one `vpiSigned:1`, the return int_typespec golden holds unsigned; the per-object measure moves no instance. |

Two more rows read RAW_STRICT_EQUAL, the known noise: r11u123canon t07_nested_struct_dag16 and sv-tests tnoc.

No row of the Surelog, uhdm2rtlil or sv-tests stages moved in content. No uhdm2rtlil row's bytes moved, so no downstream verdict can move.

## Landing check (master, land-change 1a)

The landing binary is the build of the main tree with this pass
applied on the head (the verifier's base was older: pass 797 stands
between and touches another site of src/ModuleEmit.cpp). Both
modes, collection on.

- The pass's 89 cases and the 12 converted baseline cases:
  STRICT_EQUAL in both modes, byte-identical to the verified
  binary's databases.
- Two held-out cells written before the verification, kept under
  `landing/`: z01 (empty forks, named and unnamed, of the three
  join kinds in tasks, a function, nested forks, an always block
  and a generate loop, with a null statement and with a lone
  declaration) goes from failing `uhdm-cmp` to STRICT_EQUAL in both
  modes. z02 (functions returning binary, signed binary and decimal
  literals as int, int unsigned, integer and a vector, read by
  unsigned and signed left sides in two instances of different
  widths, a package function, one function read by three left
  sides) fails `uhdm-cmp` before and after and loses two differing
  fields, the cleared signs of the two return typespecs golden
  clears. No key above golden's and the head's count, none of
  golden's objects lost. What is left there is the package
  function's return, named in the residues above.
- 130 further held-out cells of passes 745 to 797 and seven pair
  cells of pass 750: the head's bytes in both modes (two cells
  have no golden in the elaborated view, as before).

### The landing gate

One full gate on the landing binary: exit 0, no regression in any
stage. Probe: the 12 conversions the verifier predicted, no change.
The pass's 89 cases are fresh and EQUAL. No row of the Surelog,
uhdm2rtlil, downstream and sv-tests stages changes status.

Content scan against the head's sweep: the 12 converted cases, the
89 new ones, and three open probe cases that lose one `vpiSigned`
each, toward golden (r10rgg8repro L_u1_it and a_intret, r11u273repro
FR/f03_unb1_int). No other database changes even in bytes.
