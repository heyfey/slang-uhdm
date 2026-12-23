# Pass 603, verifier (v11u603repro)

Verifier of r11u603repro (§ spliceConnPath603). Base f72fad7f4.
Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.

## Verdict: ACCEPT-WITH-FIX

§ spliceConnPath603: ACCEPT-WITH-FIX. Two fixes, both under the law's name:

1. **ELSEIFNUM** (`R11V603_ELSEIFNUM_OFF`, a break of the implementer's
   law). The law doubled an else-if body's path with the body's OWN name
   (`genblkN.genblkN`). Golden doubles with `genblk1` whatever N is: the
   conditional Surelog makes of an `else if` is the one generate construct
   of the else block, so it is numbered `genblk1`. With N = 1 the two read
   the same (all of the implementer's cells). With N >= 2 (an else-if
   chain in the module's second or third conditional) the law wrote
   `work@dut.genblk2.genblk2.arr[1].clk` where golden has
   `work@dut.genblk2.genblk1.arr[1].clk`. The pristine binary has
   `work@dut.arr[1].clk`, also wrong, but the patch adds a segment golden
   does not have (cell `n08_second_cond_elseif_loop`, 8 ref_objs).
   Pair: `held/n14_first_cond_elseif` (the else-if in the first
   conditional: golden `genblk1.genblk1.r1.clk`) /
   `tools/.../d17_elseif_second_cond` (the same two conditionals in the
   other order: golden `genblk2.genblk1.r1.clk`; the diff is the order of
   the two conditionals and nothing else).
2. **ELSEIFBODY** (`R11V603_ELSEIFBODY_OFF`, a coverage gap of the law's
   own clause "an else-if body counts twice"). The law doubled only an
   else-if body that the splice HOISTS (one whose child is a generate
   block). An unnamed else-if body that stays in the tree is the same
   splice in Surelog (the synthetic else block `genblk1` holding the
   nested conditional's `genblk1`), and golden names its connections
   `<parent>.genblk1.genblk1...`. Pristine and the implementer's law wrote
   `<parent>.genblk1...`:
   - `held/d13_elseif_inst_top`: `else if (Q == 2) begin dff r(...); end`
     at module scope. Golden `work@dut.genblk1.genblk1.r.clk`, ours
     `work@dut.genblk1.r.clk` (6 ref_objs).
   - `held/d11_elseif_in_loop_inst_nosplice` (inside a loop): golden
     `work@dut.arr[0].genblk1.genblk1.r.clk`.
   - `held/d10_elseif_in_loop_gate_nosplice` (a gate inside a loop: §171
     declines on a loop chain): golden `work@dut.arr[0].genblk1.genblk1.a`.
   - `held/d01`, `held/d02` (an else-if inside a HOISTED loop). The
     implementer's law moved `work@dut.arr[0].genblk1.a` to
     `work@dut.genblk1.arr[0].genblk1.a`, which is neither pristine's nor
     golden's. Golden is `work@dut.genblk1.arr[0].genblk1.genblk1.a`.
   The fix: in the naming half, an unnamed else-if body (the predicate
   `spliceConnElseIf603` the implementer wrote) that was not hoisted
   takes the pre-splice path `rewrite(<parent>.<name>).genblk1`. The
   rename walk then does the rest: it covers ports and gates, and it
   leaves alone the gates an older law named (§171 already names
   `held/d04_elseif_gate_noloop`).
   Pair: `held/d13_elseif_inst_top` (unnamed else-if body: golden
   `genblk1.genblk1.r.clk`) / `held/d16_elseif_named_inst` (the same with
   `begin : nb`: golden `nb.r.clk`, one level, no byte moves).

## 1. Reproduction

- Tree = the implementer's patch: `git apply -R --check` passes,
  `git status` shows only the patch's files plus tests/LAWS.md, the build
  has nothing to do, and the md5 of `build/slang-uhdm` equals the
  implementer's v2.bin (d8315e89...).
- Every implementer grid cell gives the same verdict on golden, pristine
  and patched, recomputed one object at a time over every `vpiFullName`
  (23 cells; table in the implementer README). The six `moved` counts
  (e10 5, e11 22, e2 10, e21 8, e23 6, e6 2) and the five residues match.
- Switch identity, implementer's binary: `R11U603_OFF=1` and
  `R11U603_SPLICECONN_OFF=1` each give the pristine bytes on all 23 cells
  (46 runs, 0 differ).

## 2. Held-out grid (66 cells, tests/probe/v11u603repro/cases/held and tools/probe/v11u603repro/cases)

Each cell is judged on every `vpiFullName` of every object (ref_obj, net,
port, module_inst, gen_scope, gen_scope_array, parameter, typespec), as a
multiset, golden against pristine against verified. The columns:
`moved` is the number of names the law changes; `break` is the number of
changed names golden does not have; `gap` is the number of ref_obj names
golden has and the verified binary does not.

| axis | cells | names moved, all golden's | break (implementer's / verified) | gap after (ref_obj) |
|---|---|---|---|---|
| connection form: positional, `.clk`, `.*`, `.a()`, constant, concat, `+:` select, genvar bit select, array element, struct member, hier name `arr[0].t`, inner wire, parameter override, inout, interface instance and modport, interface port passed through (c01-c13) | 13 | 13/13 (122 names) | 0 / 0 | 0 |
| gates: terminals with strength / delay / expression, gate array, UDP, no loop (g01-g04) | 4 | 3/3 (17 names), g04 unchanged | 0 / 0 | 0 |
| other references in the hoisted block: cont assign, always_comb, function call (r01) | 1 | only the port refs move (10) | 0 / 0 | 0 |
| what is hoisted: case item, case default, unnamed loop body, single instance, two loops, loop plus instance, false arm, three deep, a hoist in a named loop in a hoist (h01-h09) | 9 | 7 cells move (64 names) | 0 / 0 | 0 (h06: another rule, below) |
| instances and state: a parameter per instance, the same module twice, a module with the construct inside another's hoisted loop, three levels with a loop in the child, two `blk` tops and one in a loop (h10-h13, s01) | 5 | 5/5 (108 names) | 0 / 0 | 0 |
| numbering: a second conditional, a conditional after a loop, else-if chains of three (then / else), a named outer, an else-if gate, genblk inside genblk, the else-if in the 1st / 2nd / 3rd conditional, a bare else-if, a named then arm (n01-n14) | 14 | every name moved is golden's | **n08: 8 / 0** (ELSEIFNUM); n09, n10: 0 / 0 (4 each, moved only by ELSEIFBODY + ELSEIFNUM) | n11: 2 (§171's gate, below) |
| else-if body below or beside a splice: in a hoisted loop (gate, instance), else-begin-if in a hoisted loop, without the hoist, at the top, chain of three, bare, named, second conditional, interface instance, in a module instantiated twice with different arms (d01-d21) | 20 | every name moved is golden's | 0 / 0 (d01, d02: the implementer's law moved 4 / 8 names to a name that is neither, fixed by ELSEIFBODY) | d03: 4 (§543, below) |

Verdicts on the verified binary: 53 cells STRICT_EQUAL (all under
tests/probe/v11u603repro/cases/held). 13 cells are residues
(tools/probe/v11u603repro/cases), each not equal for a reason other than
the law. Of the cells where golden's connection names differ from
pristine's, the verified binary writes every one of them in all but two
cells (d03, n11, both older laws' gates). The implementer's binary (rerun on the
same goldens) left ref_obj gaps in 14 cells: d01 4, d02 8, d10 4, d11 8,
d13 6, d14 6, d17 4, d19 2, d21 6, n08 5, n09 4, n10 4, n13 6 and n14 4,
all of them else-if bodies. It also wrote names golden does not have in
d01 (4), d02 (8) and n08 (8). The verified binary closes all 14.

Master's questions answered on golden:
- Only the ref_obj that is the connection moves. Operands, selects,
  members, the hier name `arr[0].t` in c11, cont-assign / always /
  function-call references (r01), nets and gen scopes keep their names in
  golden, and the law leaves them alone.
- A wire declared inside the hoisted loop (c06): its net keeps
  `work@dut.g[0].w`, while the connection ref_obj (`.q(w)`) is
  `work@dut.genblk1.g[0].w` in golden and in ours.
- A loop body without a label (h03), a single instance in an if
  (h04, g04), a named outer block (n05, e8): no splice, no byte moves.
- Two instances of the module (h11, s01), a parameter per instance (h10),
  the construct inside another module's hoisted loop (h12), three levels
  with a loop in the child (h13): every descendant's ports take the
  pre-splice path of their own chain. The `&blk` keys of
  `spliceConnPre603` do not leak between instances (slang gives each
  instance its own body here).
- Pre-splice paths compose (h09 a hoist in a named loop in a hoist, d06
  only the inner hoist, h08 three deep).
- Do the older laws (§171, §176, §543) name PORT connections? No. They set
  only `termScope171` (gate terminals) in emitGates. No cell renames a
  port twice.

## 3. Clauses (tools/probe/r11u603repro/CLAUSES, with the verifier's lines added)

| clause | kind | evidence |
|---|---|---|
| hoisted by the splice of an unnamed block | B | r11u603 e2 / e8 (implementer; rerun: golden `genblk1.arr[0].clk` / `g.arr[0].clk`) |
| gate terminals too | B | r11u603 e6 / e22 (rerun) |
| an else-if body counts twice, hoisted | B | r11u603 e2 / e15 (rerun) |
| an else-if body counts twice when it stays in the tree too (ELSEIFBODY) | B | held/d13_elseif_inst_top / held/d16_elseif_named_inst |
| the doubled level is `genblk1`, not the body's number (ELSEIFNUM) | B | held/n14_first_cond_elseif / tools d17_elseif_second_cond |
| two spliced levels compose | B | r11u603 e17 / e16 (rerun) |
| only the ref_obj that is the connection | B | r11u603 e2 / e21 (rerun) |
| gates an older law named are left to it (`spliceConnDone603`) | B | held/d04_elseif_gate_noloop (§171 names `work@dut.genblk1.genblk1.a`; without the guard the rename would prefix it a second time, to `genblk1.genblk1.genblk1.a`) / held/d10_elseif_in_loop_gate_nosplice (the same gate in a loop: §171 declines, the law names `work@dut.arr[0].genblk1.genblk1.a` = golden). Golden writes the pre-splice path ONCE on both sides. The guard keeps the second writer out; it is not a boundary of golden. |
| abstains: a gate §543 named below an OUTER hoist (the guard keeps the outer prefix out) | A | tools d03_elsebeginif_in_hoisted_loop_gate (golden `work@dut.genblk1.arr[0].genblk1.genblk1.a`, ours `work@dut.arr[0].genblk1.genblk1.a`, unchanged from pristine) |
| abstains: the module_inst of a non-triggering hoisted child | A | r11u603 e19 (implementer) |

## 4. Residues (tools/probe/v11u603repro/cases)

Every name the law moves in these cells is golden's. The cells are not
equal for these reasons:
- d03_elsebeginif_in_hoisted_loop_gate: the gate terminal path §543 wrote
  lacks the outer splice's `genblk1` (see clause A). STRICT_NOTEQUAL
  fullname, 4 ref_objs, the same as pristine.
- n11_second_cond_elseif_gate: §171 doubles a gate's else-if body with
  its own number (`genblk2.genblk2.a`), where golden has `genblk2.genblk1.a`
  (the same numbering ELSEIFNUM fixes for this law). That is §171's,
  pristine-identical, and the cell is also NOT_EQUAL on its gen scopes.
- n08, n09, n10, d17 (an else-if in the 2nd / 3rd conditional): golden
  keeps the `genblkN.genblk1` gen scope (the names differ, so Surelog does
  not splice it), and ours flattens it. NOT_EQUAL on the gen scopes before
  and after the law. Every connection name is golden's on the verified
  binary.
- d15, d18 (a bare `else if (...) inst;`): ours emits a
  `genblk1.genblk1` gen scope that golden does not have. Connection names
  are already equal, and no byte moves.
- h06_loop_and_inst (an unnamed block holding a loop and an instance):
  golden splices it and ours does not (another gen scope rule). Connection
  names are equal, and no byte moves.
- h01, h02 (a case item or case default holding a loop): the strict
  `line` of the gen scope (the implementer's e7). Names are right.
- g01_gate_terms (an expression terminal `a & b` with strength): NOT_EQUAL
  on a logic_net before and after. Names are right.
- d19_elseif_iface_inst: NOT_EQUAL on the interface before and after. Names
  are right.

## 5. Switch identity

On all 89 cells (23 of the implementer's, 66 held-out), the verified
binary gives:
- `R11U603_OFF=1` and `R11U603_SPLICECONN_OFF=1`: the pristine bytes;
- `R11V603_OFF=1` and the pair `R11V603_ELSEIFBODY_OFF=1
  R11V603_ELSEIFNUM_OFF=1`: the implementer's binary's bytes.

That is 356 runs, 0 differ.

## 6. Scan (trace of the verified binary; the rename is the only writer of the law, and every rename is traced)

- Probe: 41292 unfenced cases. The law fires on 57: the 12 changing cases
  of r11u603 elseloop, the 43 changing cases of v11u603 held,
  v11u543repro/cases/VA/a15 (8 port refs move to golden's; module_inst
  `u2` is the abstention) and r11u171repro/cases/G/g07_module_inst_in_elseif
  (ELSEIFBODY: 6 names move to golden's, STRICT_NOTEQUAL -> STRICT_EQUAL).
  Every changed name is golden's (cell by cell, golden / pristine /
  verified).
- Suites (surelog + uhdm2rtlil, default arguments, 2603 rows): the law
  fires on ElseLoopGenerate and genif_else_bare_loop only.
- sv-tests: not scanned. The implementer's trace scan of the 2346 rows
  found no firing. ELSEIFBODY could reach an else-if body with an
  instance, and the gate reads that.

## 7. Prediction of the gate's movers (written before the gate ran)

- probe: CONVERSION r11u171repro/cases/G/g07_module_inst_in_elseif
  (STRICT_NOTEQUAL -> EQUAL); CHANGE v11u543repro/cases/VA/a15
  fullname(9) -> fullname(1); new rows: 18 r11u603repro/cases/elseloop
  and 53 v11u603repro/cases/held, all EQUAL; nothing else.
- surelog: CONVERSION ElseLoopGenerate default and testflags.
- uhdm2rtlil: CONVERSION genif_else_bare_loop default and testflags (the
  only uhdm2rtlil row whose bytes move).
- svtests: no mover.

## 8. Gate (verified binary, frozen; stages probe surelog uhdm2rtlil svtests; exit 0)

    probe:      regressions=0 conversions=1 changes=1 only-fresh=71 only-committed=0
                CONVERSION r11u171repro/cases/G/g07_module_inst_in_elseif STRICT_NOTEQUAL fullname(6) -> EQUAL
                CHANGE v11u543repro/cases/VA/a15 STRICT_NOTEQUAL fullname(9) -> fullname(1)
                (71 fresh rows = 18 r11u603 + 53 v11u603: all EQUAL)
    surelog:    regressions=0 conversions=2 changes=0
                CONVERSION ElseLoopGenerate default / testflags -> CMP_EQUAL
    uhdm2rtlil: regressions=0 conversions=2 changes=0
                CONVERSION genif_else_bare_loop default / testflags -> CMP_EQUAL
    svtests:    regressions=0 conversions=0 changes=0

The observed movers are the predicted ones, row for row. The only
uhdm2rtlil row whose bytes moved is genif_else_bare_loop (both modes, now
EQUAL); the landing gate reads its downstream verdict. The downstream
stage was not run.

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 598, 599 and 600 (in the state
header both passes' sections are kept; pass 600 stands in the same
source file on interface port views). Judge: the dump lines the
landing binary adds or removes against the base binary (the head),
each counted in golden v1.94 (ids and source directories removed); a
line added that golden lacks, or removed that golden has, is a break.

Pairs rerun:

| pair | the law's cell | its twin |
|---|---|---|
| e2_begin_else_loop / e8_named_if_loop (a block hoisted out of an unnamed block against a named one) | fullname to STRICT_EQUAL, 20 names, all golden's | the base's bytes, STRICT_EQUAL |
| e6_gate_in_loop / e22_gate_named_if_loop (gate terminals) | fullname to STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| e2 / e15_elseif_loop (an else-if body counts twice) | both to STRICT_EQUAL | |
| e17_then_begin_loop / e16_two_level_unnamed (two removed levels stack) | both to STRICT_EQUAL | |
| e2 / e21_operand_conn (only the connection's reference) | STRICT_EQUAL; 16 names against 20: the operands keep theirs | |
| v held/d13_elseif_inst_top / held/d16_elseif_named_inst (an else-if body that stays in the tree) | fullname to STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| v held/n14_first_cond_elseif / d17_elseif_second_cond (the repeated level is `genblk1`) | fullname to STRICT_EQUAL | not equal before and after (the residue); its 8 moved names golden's |
| v held/d04_elseif_gate_noloop / held/d10_elseif_in_loop_gate_nosplice (a gate an older law named) | the base's bytes, STRICT_EQUAL | fullname to STRICT_EQUAL |

Held-out cells (cases/landing, 24): constructs the grids of the pass
did not build: a case generate whose item holds the loop (with begin,
as the default, bare, beside another conditional, inside an else arm:
y01 to y06, a named block in a case item: y04); two-dimensional loops
(y07, y08); a named block in an unnamed if inside a loop (y09); an
instance array (y10); two instances that share a net of the module
(y11) and a net of the removed block (y12); a hierarchical actual into
a sibling loop (y13); a generate region with the genvar declared
outside (y14); an interface instance as the hoisted child, alone and
beside a module that reads it (y15, y16); the construct inside an
interface (y17); a child module that takes the then arm in one
instance and the else arm in another (y18); a hoisted child inside the
parent's hoisted loop (y19); loops in both arms (y20); an unnamed if
inside a named if (y21); a named then arm with an unnamed else (y22);
a gate and an instance in one loop (y23); a loop with step 2 and an
expression as the actual (y24).

| result | cells |
|---|---|
| base STRICT_NOTEQUAL (fullname), landing binary STRICT_EQUAL | 15 |
| the base's bytes, STRICT_EQUAL before and after (y12) | 1 |
| not equal before and after, every moved name golden's: the five case-generate cells stop at the gen_scope's span (the residue e7), y04 and y09 at a bare named block (the residue e5), y13 at the hierarchical path | 8 |
| a line added that golden lacks, or removed that golden has | 0 |

In all 24 cells and 14 pair cells: 0 lines beyond golden, 0 below.
Two first drafts were replaced: a module instance inside an interface
(slang rejects it) and a bare named block at module level (Surelog
gives no database).

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the
verifier's: probe r11u171repro G/g07_module_inst_in_elseif
(STRICT_NOTEQUAL, fullname) to EQUAL and v11u543repro VA/a15 from 9
differing full names to 1 (stays STRICT_NOTEQUAL: the residue e19);
ElseLoopGenerate and genif_else_bare_loop to CMP_EQUAL in both modes;
71 new probe cases, all EQUAL; no sv-tests row moves. The downstream
verdict of genif_else_bare_loop stays IDENTICAL.

Bytes against the control sweep: ElseLoopGenerate in the Surelog
suite, genif_else_bare_loop in uhdm2rtlil, and in the downstream stage
that row and ibex_top_tracing (the known alternation between two
serializations of one dump).
