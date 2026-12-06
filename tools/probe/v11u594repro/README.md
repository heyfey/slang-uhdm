# Pass 594, verifier (v11u594repro)

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.
Base 3b461620f, the implementer's patch r11u594 applied.

## Verdict per law

| law | switch | verdict |
|---|---|---|
| § ctrlStmtParentedEarly594 | R11U594_CTRLEARLY_OFF | ACCEPT-WITH-FIX (two fixes below) |
| § loopCondIsWindow594 | R11U594_LOOPCOND_OFF | ACCEPT-WITH-FIX (the same fixes cover its condition cells) |
| § droppedArgBlockLocalBinds594 | R11U594_DROPBLK_OFF | ACCEPT (its depth clause measured here on its own pair) |
| § castOperandBareInCallArg594v (verifier fix) | R11V594_CASTARG_OFF | new |
| § ipsBoundOperandBare594v (verifier fix) | R11V594_IPSBASE_OFF | new |

## Reproduction

- The patched binary builds byte-identical to the implementer's frozen one
  (same md5).
- The implementer's 78 cases: all STRICT_EQUAL on the patched binary.  On
  pristine 35 fail and 43 are equal (the README says 41 / 37: the group
  counts RD 7 and X 16 are RD 6 and X 14; X's 16 includes the two
  out-of-body residues).  The 7 residues read as the README says.
- Switch-off identity (patched and verified binaries): `R11U594_OFF=1`, and
  all five switches together, give the pristine bytes on all 752 cells
  (implementer's 85, held-out grids, verifier cases; 3 cells slang rejects
  write no database).  `R11V594_OFF=1` and the two verifier switches
  together give the implementer's binary's bytes on all 752.  Per switch
  alone (moved cells): 125 cells only § ctrlStmtParentedEarly594 moves,
  22 only § loopCondIsWindow594, 7 only § droppedArgBlockLocalBinds594,
  18 only § castOperandBareInCallArg594v, 19 only § ipsBoundOperandBare594v,
  each restored to pristine by its switch alone; 9 cells take
  § ctrlStmtParentedEarly594 and § droppedArgBlockLocalBinds594 (its
  switch alone restores pristine: the second law only fires in the body the
  first opens), 4 take both of the first two laws.
- No older law edited or deleted in place (the diff touches only
  `CtrlBody28` sites, replaced by the switched `CtrlBodyEarly594`, and
  adds code).

## What broke

§ ctrlStmtParentedEarly594 removes the control-body silence at six
statements.  Everything ours over-binds at a subroutine body's top level
in an eager-only context therefore now shows inside those bodies too,
where pristine was right by accident.  Two such forms, pristine-right and
patched-wrong (an added `vpiActual -> io_decl` golden lacks):

1. An EXPLICIT CAST's operand in a call argument of an in-body class method
   (`if (gate) sink(int'(a));`, also `signed'(a)`, `32'(a)`,
   `int'($signed(a))`, `int'(a) + 1`, `o.m(int'(a))`, `en'(a)`, `un'(a)`):
   golden is bare at every depth (Surelog compiles a cast's operand with a
   null pexpr, CompileExpression.cpp `paCast`); ours bound it at the top
   level already (§ castOperandNeverBindsInWindow161v covered the
   condition / assert / case-item windows, not the call-argument window
   `classArgBindDepth12`).  24 cells of the held-out grid.
2. The BASE of an INDEXED PART-SELECT (`sink(v[a +: 2])`,
   `if (v[a +: 2] == 0)`, `a[a -: 2]`, `x2[x2 +: 2]`): Surelog compiles it
   under the not-yet-parented indexed_part_select
   (CompileExpression.cpp:5433-5443), so golden is bare in every eager-only
   window (class method call argument and condition, `$unit` condition,
   uninstantiated interface); ours bound it.  The bit-select index
   (`v[a]`) binds in golden (the pairs).

## The fixes (src/ExprEmit.cpp, state in src/law/LawState.h)

- § castOperandBareInCallArg594v (`R11V594_CASTARG_OFF`): the bind gate's
  cast silence (`castOperandNoBind161v`) also holds in an in-body class
  method's call-argument window (`classMethodNoBind && classArgBindDepth12 > 0`).
- § ipsBoundOperandBare594v (`R11V594_IPSBASE_OFF`): a counter
  (`ipsBoundDepth594v`, LawState.h) raised around the base and width of the
  general indexed part-select arm; read like the cast counter in the class
  windows (condition, call argument), the `$unit` condition window
  (§ unitSubCondWindowBinds542) and the uninstantiated-interface window
  (§ uninstIfaceBodyBindsInMethodWindow218).

Both fixes also convert the pristine-wrong TOP-LEVEL cells of the same
forms (`ca_cast_top`, `ip_ips_top`, `ip_cips_top`, `ip_unit_cips`): the
general rule, not the if-body shape.  Module and package functions are
unchanged (late binding binds there, golden bound: `ca_ctx_mod`,
`ip_ctx_mod`, `ca_mod_cast`, `ip_mod_ips`).

## Clauses (the pass's CLAUSES, extended)

The implementer's table stands, with one line re-worded: its pair for
"the block is open at the reading depth" (`DA/d_blk_if` / `d_named_if`)
varies the block's NAME, not the depth.  The depth clause is measured here:
`DP/dp_if` (golden binds `slot`, block at depth 0, read in an if body) /
`DP/dp_for` (bare, read in a for body) and `DP/dp_case` (bare, a case
item): a boundary of golden, not a shape of the target.  The residue
`DA/d_blk_for` (block opened inside a for body) is an abstention of
§ droppedCallArgTakesTheOrdinaryWindow165's depth gate, kept.

Fix clauses: `CA/ca_plain_top` / `ca_cast_top`, `ca_plain_if` /
`ca_cast_if`, `ca_sysfn_if` / `ca_cast_if`, `ca_ctx_mod` / `ca_ctx_cls`;
`IP/ip_bit_if` / `ip_ips_if`, `ip_cbit_top` / `ip_cips_top`,
`ip_unit_cbit` / `ip_unit_cips`, `ip_ifcu_bit` / `ip_ifcu_ips`,
`ip_ctx_mod` / `ip_ctx_cls`.

## Held-out grid (built from the axes, before reading the implementer's cases)

Every cell judged by what the patched binary adds or removes at the
reference against golden.  Counts on the verified binary; P = pristine.

| axis | cells | P wrong, verified right | both right | both wrong (pristine-identical) | P right, patched wrong |
|---|---|---|---|---|---|
| S statement kind (unique/priority if, else-if arms, case/casez/casex/inside, wait, wait fork, fork x3, begin named/unnamed, disable, @e, #d, assert/assume arms, randcase, foreach/for/if nests, 3 levels, do-for, forever+break, return in arm, loop conditions nested) | 46 | 16 | 27 | 3 | 0 |
| R what is read (5 directions, default, locals in sub / unnamed / named block, for var, property, this., static, nested call, select, index, sys/format args, concat, LHS, inc/dec, op-assign, ternary, binop, cast, method on formal, member, struct, enum, class param, package item, queue method, event; 14 for-twins) | 50 | 14 | 35 | 1 (struct, strict only) | 1 before the fix (r_cast), 0 after |
| X context x {if, for, while, case} (class in module / $unit / nested / package task, used class, virtual base and override, super.new, two specializations, program, instantiated program, generate, uninstantiated module func and task, interface task, bound interface, package never imported, package task, DPI export, checker, $unit task, out-of-body) | 92 | 23 | 54 | 15 (checker 4, generate 3, out-of-body 4, instantiated program 3 strict only, $unit task 1) | 0 |
| D dropped-call argument (depth 1-3, nested blocks named/unnamed, closed block, for var, while, case, block in if/while/for, else arm, shadowing; fork rejected by slang) | 16 | 8 | 5 | 2 (d_blk_in_for; d_closed strict only) | 0 |
| C/F/G/I/K operand form x position (cast forms, indexed part-select, 30 further forms x call argument / condition x top / if / while / repeat / for; 7 contexts) | 427 | 90 | 321 | 14 (+2 slang rejects; 3 cells without a golden counted here) | 56 before the fix, 0 after |

Coverage: of the held-out S/R/X/D cells where golden binds a reference
inside one of the six statements or a loop condition and pristine does not
(61 cells, plus `X/x_task_unit_if` and the out-of-body `x_oob_ext_if` /
`_while`), the verified laws reproduce 61 of 64; the three gaps are the
implementer's named residues (`$unit` call argument, out-of-body method).
In the operand-form grids the verified binary reproduces golden's bare /
bound split in every cell where the binding is the only difference.

`for`, `foreach`, `case` bodies and conditions keep the pristine bytes in
every cell (S, R `_FOR`, X `_for`/`_case`, FE).  Pass 588 is not on this
base: `FE/fe_if`, `fe_while`, `fe_if_i`, `fe_inner_if` (foreach in an if /
while, and the reverse) are equal on both binaries here; the master
re-reads them after the rebase.

## Residues (tools/probe/v11u594repro/cases), all pristine-identical

- `S/s_delay`, `S/s_waitbody`, `S/s_randcase`: ours binds `a` in the body
  of `#1`, `wait (c)` and a `randcase` item; golden bare.  Older, not this
  law (no depth is raised there on either binary).
- `X/x_gen_if`: a generate-block function binds the module's `gate` in an
  if body; golden bare.  Older.
- `X/x_task_unit_if`: the `$unit` call-argument residue (implementer's
  `U/u_unit_callarg`), task form.
- `X/x_oob_ext_if`: out-of-body method (implementer's `X/x_oob_*`).
- `D/d_blk_in_for`: the § 165 depth gate (implementer's `DA/d_blk_for`).
- `D/d_closed`: binding right; STRICT_NOTEQUAL on an enclosing `begin`'s
  span (the implementer's `DA/d_shadow` shape).

## UVM reductions

`X/x_uvm_obj` and `X/x_uvm_printer` read against golden: the one
golden-only `vpiActual -> io_decl (obj)` / `(printer)` is the whole
pristine difference, and both are STRICT_EQUAL on the verified binary.

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests; exit 0)

    probe       regressions=0 conversions=75 changes=0 only-fresh=213
    surelog     regressions=0 conversions=2 changes=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0
    sv-tests    regressions=0 conversions=0 changes=0

The movers are the implementer's, row for row: the same 75 probe cases,
SVSwitch (both modes), comb_task_loop_var_shadows_outer_loop and
func_local_nested_struct_field_write (both modes).  only-fresh 213 = the
implementer's 78 cases and this pass's 135.  The two verifier fixes move
no gated row.

Rows whose database bytes moved (each kept database re-made with the
pristine binary and compared byte for byte):
- sv-tests: 156 of the 218 not-identical rows, all UVM rows, all still
  DIFFERENT (they stop earlier, at pass 591's time literal).  153 of them
  are byte-identical to the implementer's binary's output (the master's
  expected 153); the other 3 (uvm-examples many_to_one,
  generation_seq_persistence, generation_seq_randomization) differ from
  it in bytes only: their uhdm-dump is identical to the implementer's.
  The verifier fixes change no sv-tests database's content.
- uhdm2rtlil: the two converted tests (both modes) only.  No row that
  stays not equal moved, so no downstream verdict can move.
  (lrm_nested_module default read as byte-moved once with an identical
  uhdm-dump; repeated runs of both binaries write identical bytes:
  serialization noise, equal on both.)

## Landing check (master, land-change 1a)

The patch was rebased on passes 588, 591 and 593 (every pass appends a
section at the end of src/law/LawState.h; all are kept). Pass 588 (the read
of a foreach loop variable) and pass 591 (time and real constants) were not
on the verifier's base.

Pairs rerun on golden v1.94 with the base binary (the head) and the landing
binary:

| pair | base | landing |
|---|---|---|
| CB/b_if, CB/b_forever / CB/b_for | not equal, not equal / STRICT_EQUAL | STRICT_EQUAL, all three; b_for keeps its bytes |
| LC/c_while / LC/c_for | not equal / STRICT_EQUAL | STRICT_EQUAL, both; c_for keeps its bytes |
| DA/d_blk / DA/d_named | not equal / STRICT_EQUAL | STRICT_EQUAL, both; d_named keeps its bytes |
| DP/dp_if / DP/dp_for | not equal / STRICT_EQUAL | STRICT_EQUAL, both; dp_for keeps its bytes |
| CA/ca_plain_if / CA/ca_cast_if | not equal / STRICT_EQUAL | STRICT_EQUAL, both; the cast cell keeps its bytes |
| CA/ca_ctx_mod / CA/ca_ctx_cls | STRICT_EQUAL, both | the same bytes |
| IP/ip_bit_if, IP/ip_cbit_if / IP/ip_asg_if, IP/ip_bit_top | not equal / STRICT_EQUAL | STRICT_EQUAL, all four |

Held-out cells (cases/landing, 24): one class with a function and a task
whose bodies vary, on what the two grids vary least, the statement AROUND
the reference and the reference's place in it: `unique if` and `priority
if`, an else-if chain, a named and a nested begin, while and do-while with
a compound condition, repeat and forever with a break, an `if` inside a for
and a foreach and the reverse, a case inside an if and the reverse,
built-in queue methods as the call, argument expressions (arithmetic, a
ternary), an index as the argument, assignments in an if, conditions only,
a return in an if, system-call arguments, property reads through `this`,
a block local inside an if, three levels, a cast and an indexed
part-select as the argument, a fork in an if, an assert with an action
block, the same reference at the top level and in an if, static and
virtual methods and a constructor, a package class beside a package and a
module function.

Every `ref_obj` / `ref_var` the landing binary writes differently from the
base was read against golden's reference at the same place (same header,
same parent): 63 references change in the 24 cells and all 63 are
golden's (the same `vpiActual` object).

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 16 |
| STRICT_EQUAL on both, bytes kept (if inside for / foreach and the reverse, assignments only, system-call arguments, a block local, the cast and the part-select) | 6 |
| not equal on both, closer (h21 assert with an action block: 4 references to golden's, the rest differs outside the law) | 1 |
| slang rejects the source (h20, a fork in a function) | 1 |

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe 75 conversions and 213 new cases, all EQUAL; Surelog suite SVSwitch
and uhdm2rtlil comb_task_loop_var_shadows_outer_loop and
func_local_nested_struct_field_write EQUAL in both modes; no sv-tests and
no downstream verdict moves.

Databases that moved bytes against the control with the verdict unchanged:
the UVM tests of the Surelog suite (BuildUVMPkg, MiniAmiq, Scoreboard,
SeqDriver, SimpleUVM) and the UVM rows of sv-tests (the verifier counted
156 on its base; an sv-tests database holds the path of its work
directory, so two sweeps cannot be compared byte by byte there). This gate
is the first run with passes 591 and 594 together: no UVM row converts, so
each stops at a further object than the `io_decl` reference this pass
binds. The UVM databases are too large to read line by line and were not;
the two reduced cases X/x_uvm_obj and X/x_uvm_printer are STRICT_EQUAL.
