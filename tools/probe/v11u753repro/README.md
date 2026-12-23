# v11u753repro: the verifier of pass 753

Adversarial verification of pass 753 (tools/probe/r11u753repro, both rounds),
on the local base of the head plus pass 750 as verified. Base binary: the
base's build; implementer's binary: round two as handed over. Every cell was
run in two modes (nobuiltin, elaborated), with the exit status of every tool
read; equality is judged with collection on.

## Verdict per law

| law | verdict |
|---|---|
| § stmtScopeArrTdListed753 | ACCEPT |
| § stmtScopeTdCastUnsupported753 | ACCEPT |
| § mixedDimLocalOneArrayVar753 | ACCEPT WITH FIX (§ mixedDimForeachSharesDeclTs753v) |
| § assocIndexTsLastDim753 | ACCEPT |
| § stmtScopeArrTdLocalRefVar753 | ACCEPT WITH FIX (§ stmtScopeArrTdLocalForeachUnres753v); one implementer case cut (Surelog error golden) |
| § tdArrFormalUseCopy753 | ACCEPT WITH FIX (§ tdArrFormalBoundedQueueAbstains753v) |
| § oobClsTdArrPropLoopVarShares753 | ACCEPT WITH FIX (§ oobPropLoopVarElabCopy753v) |

## Reproduction

- The implementer's 92 probe cases: STRICT_EQUAL in both modes on the
  implementer's binary and on the verified one, no crash. Two show an object
  the patched database holds more often than golden and base: f09 (the
  listing's INT:1 constant parent, the base's) and s08 (the base's unnamed
  array_typespec beside golden's listing). Both are base objects.
- Switch-off identity, 342 cells (the implementer's 126 and the 216 held-out
  ones) in two modes, 684 runs: every switch of the pass off
  (`R11U753_OFF=1 R11V753_OFF=1`) gives the base's bytes on all 684; the
  verifier's switches off (`R11V753_OFF=1`) gives the implementer's binary's
  bytes on all 684. Each verifier switch alone changes cells: FEBLKTDLOCAL
  14, MIXEDFE 28, FEPROPELAB 12, BQFORMAL 2 of 82 runs.

## The breaks and the fixes

1. § mixedDimForeachSharesDeclTs753v (`R11V753_MIXEDFE_OFF`,
   TaskFuncEmit.cpp makeQueueDynArrayVar). A foreach over a mixed-dimension
   subroutine local turned the base-golden array_var loop variables into
   int_vars and bound the reference to a new unlocated array_typespec: the
   local made by the law was not registered as the local's array_typespec
   the foreach shares (`arrayVarArrayTs`). Registered now; cells W/wm01-wm12,
   wm14, wm15 STRICT_EQUAL. Pair: wm09 (two queues) / wm15 (one queue).
2. § stmtScopeArrTdLocalForeachUnres753v (`R11V753_FEBLKTDLOCAL_OFF`,
   StmtEmit.cpp foreach). A foreach over a local declared with a
   statement-scope array typedef bound the reference to a new parentless,
   spanless array_typespec. Golden reads it unresolved: the reference binds
   an unsupported_typespec named for the array, the loop variable is a
   ref_var over an unsupported_typespec named for it (the shape of
   `foreachUnres9`). Cells W/wf01-wf05, wf07, wf08 and S/sa12 STRICT_EQUAL.
   Pair: wf01 / wf09 (the typedef at module scope, left to the base).
3. § oobPropLoopVarElabCopy753v (`R11V753_FEPROPELAB_OFF`, UhdmExporter.cpp
   oobPropLoopVarBind753). In the elaborated view, with the class
   instantiated (`c h; initial h = new;`), the copy of the out-of-body method
   under the module instance bound its loop variable to the typedef's listing
   instead of the property's copy. Every implementer cell had a bare
   `module top; endmodule`, an axis never varied. The copy now binds the
   object its class-rooted listing bound (one choice per entry; two that
   disagree bind nothing). V/va01-va18 STRICT_EQUAL in both modes. Pair:
   va01 / va19 (no handle).
4. § tdArrFormalBoundedQueueAbstains753v (`R11V753_BQFORMAL_OFF`,
   TaskFuncEmit.cpp tdArrFormalUseCopy753). A bounded-queue formal: golden
   copies too, but the copy repeated the listing's range span (4:21 where
   golden has 4:20, the base's difference). The law abstains there; residue
   F/fa08.

## The pre-save hook (§ oobClsTdArrPropLoopVarShares753)

It reads the entries the foreach emission records (`oobPropLoopVarLate753`)
and the ref_typespecs under the array_var loop variables of foreach
statements; it writes `Actual_typespec` only, no object, name, span or parent.
It is needed because the property's copy the loop variable binds exists only
after elaboration, and the out-of-body body is listed before the class
variables, so emission cannot bind it.

## Attack grid

Cells under tests/probe/v11u753repro/cases (180, every one STRICT_EQUAL in
both modes, a LAW file each) and tools/probe/v11u753repro/cases (38
residues and non-evidence). Axes:

- F (49 + fa08): key kinds (string, class, int), queue, dynamic, fixed, range,
  bounded queue, two dimensions; directions ref, output, inout, const ref,
  none; out-of-body prototype, task, constructor, static, virtual,
  parameterized class; elements vector, unsigned, signed, enum, class, type
  parameter, string; two formals, two methods, formal and property, formal
  and local; package typedefs in module, interface, generate and instance
  functions, imported by wildcard and by name; scoped names; a base class's
  typedef.
- V (19): own and other property, string and class keys, fixed and dynamic
  typedefs, task, parameterized class, inherited property, two loop
  variables, class in a module, module foreach, with and without a handle in
  the elaborated view.
- S, T, C, M, L, W: statement-scope typedef locals and casts (begin, named
  begin, fork, task, function, package, in-body and out-of-body class task,
  module scope), all dimension kinds and elements; mixed-dimension locals in
  every order and owner; foreach over both.
- P (72 minimal pairs, one property each): the clause table in CLAUSES.

Law silent where golden equals the base: md02, md05, md11, da03, sl02, ta02,
tp06 equal on both. Unchanged CMP_FAIL (the base's own difference): ca02,
cp02, md15, md16, mp07, sl09, ta08-ta11. Changed toward golden but not equal:
ca05 (enum cast), sl07 (two-dimensional typedef).

`--parent 1`: on every cell uhdm-cmp reads equal on the base, the verified
binary adds no parent difference. va10 and va11 count more (3 to 7, 1 to 2)
only because the base's walk diverged after a few objects; the verified
walk reaches the base's own import_typespec and INT:1 constant parents.

## Master's items

1. q01: the twelfth `constant '' 0:0 ^range` is the base's: the UINT:0 of
   the m_all property's copy of list_t (range 7:25 under array_typespec
   list_t 7:13 under array_var m_all), which golden does not write. The
   patched database writes all 11 of golden's (the base missed the left
   constants of the edges_t copies at 12:38 and 15:24, the cnt_t copy at
   14:28 and its STRING:associative). First difference of uhdm-cmp and of the
   strict comparator in both modes: `unsupported_typespec (seen) 41:14`.
2. Surelog bug: a variable declared with a typedef from the body of an
   in-body CLASS FUNCTION is rejected, `[ERR:CP0317] dut.sv:5:7: Undefined
   type "iq_t".` (cell K/k01, in both modes). Tasks, out-of-body
   definitions, package, module and interface functions, nested begins, an
   unused typedef and a cast are accepted. Cause:
   TestbenchElaboration::bindDataTypes_ binds a class function's data types
   against the class definition only. LRM 1800-2017 A.2.8 (a
   tf_item_declaration is a block_item_declaration, which includes a
   type_declaration) and 13.4. The implementer's S/s05_fixed stood on this
   error golden and was removed; sl04/sl05 replace its clause. The K cells
   are kept under tools/probe/v11u753repro/cases/K.
3. Formal copy: the F grid above.
4. The foreach-property law: the V grid; break 3 fixed.
5. Held-out neighbours: P/c2 pairs; r11u183dec c17 and v11u252 vl03 read on
   the verified binary (see the gate section).
6. Pre-gate rows on the verified binary: SimpleUVM (both), Scoreboard
   (default), SeqDriver (both), MiniAmiq (both) STRICT_EQUAL. BuildUVMPkg
   NOT_EQUAL in both modes at `unsupported_typespec (predecessors)
   38742:15`.
7. `--parent 1`: above.
9. V/v17 reproduces `unsupported_typespec (predecessors)`; not fixed here.

## Residues

fa08 (bounded queue formal, abstention), fa09, fc07, fd05, ff04 (nearer,
other differences remain), wm13 (procedural-block mixed local keeps the
base's int_var loop variable), wf06 and sl07 (two fixed dimensions), ca05
(enum cast), f09/fa06/fe06 (the base's listing INT:1 parent), ff09 (the
base's string_typespecs under the package listing), wf05 (one parentless
STRING:* constant, base 2, golden 1, ours 1 fewer than base).

## Predicted movers of the verifier's gate

- probe: the implementer's 91 cases (s05_fixed removed) and the verifier's
  180, all EQUAL and fresh; r11u183dec/cases/a/c17 converts; pass 750's
  29 conversions, 2 changes and 240 fresh rows as in the control sweep's csv.
- surelog: Earlgrey_0_1 two conversions (pass 750's).
- uhdm2rtlil, svtests: no conversion, no regression; the 156 UVM rows and
  BuildUVMPkg move content only.

## The gate (exit 0, every stage but the downstream one, frozen verified binary)

- probe: `regressions=0 conversions=30 changes=2 only-fresh=511
  only-committed=0`. Against the control sweep's csv the only status move is
  r11u183dec/cases/a/c17 (STRICT_NOTEQUAL to EQUAL); the 511 fresh rows are
  the 271 cases of this pass (91 implementer, 180 verifier, all EQUAL) and
  pass 750's 240, which the control holds.
- surelog: `regressions=0 conversions=2 changes=0` (Earlgrey_0_1, pass
  750's; no status differs from the control's csv).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

The movers are the predicted ones.

## Content scan against the control sweep

431 rows: 271 ONLY_SWEEP (this pass's cases), 156 UVM sv-tests rows and
BuildUVMPkg in both modes (NOT_EQUAL before and after), v11u252 vl03
(NOT_EQUAL, fewer differing objects than the base in both modes), c17 (the
conversion), and two RAW_STRICT_EQUAL rows (r11u123canon t07 and the tnoc
sv-tests row) that the base and the verified binary write byte for byte
alike: noise of the control's checkout path, not a mover. Sampled UVM row
(constraint-guards_1, of the uvm_resource group): the static local
`find_blocks_cache[string][$]` was a logic_var in the control and is
golden's array_var now. First divergence of the 156 rows: 120 at
`unsupported_typespec (predecessors) 1462:15` (the next cause, V/v17), 35
at `class_typespec (uvm_resource) 53:3`, 1 at `package uvm_pkg`.

No independent reduction of the uvm_resource group was attempted.

## Landing check (master, land-change 1a)

The verified patch was written on the head before the bounded walk
of `memReadCopyDrain274` and passes 748 and 752 and is landed on
the head after them. The three-way merge left nothing to resolve;
the line counts of the eight sources equal the patch's. On the
landing binary, against the control binary of the head, both
modes, every run exits 0:

- The 271 equal cases of this pass (implementer's 91, verifier's
  180): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Three held-out cells of the master (`landing/z01` to `z03`:
  locals with several unpacked dimensions; typedefs in statement
  scopes and casts to them; a class with three array typedefs used
  as formals, properties and foreach targets): `z01` and `z02`
  read STRICT_EQUAL in both modes where the control reads
  CMP_FAIL; `z03` stays not equal and stands nearer golden (207 to
  50 by the order-free dump distance in the default view, 293 to
  80 elaborated); its first divergence is the next cause of the
  chain (a foreach over an out-of-body local of a class typedef).
  No cell holds fewer of golden's objects than the control. One
  key stands above golden's and the control's count on each, all
  objects of the base that it wrote before and that stood hidden
  behind objects of golden's it lacked: the second constant of an
  import_typespec on `z01` and `z02` (golden 8, control 8, landing
  9; golden 2, control 2, landing 3), and on `z03` the range
  constant of the queue property's copy of its typedef (golden 11,
  control 8, landing 12: item 1 of the verification).
- A fourth cell of the master (array typedefs declared in the body
  of a class function) is not a cell: Surelog reports
  `[ERR:CP0317] Undefined type` for the typedef there, so the
  source has no golden. The verifier's grid `K` holds the boundary
  (a class task, an out-of-body definition, a package, module or
  interface function and a nested block are accepted).
- 22 held-out cells of passes 745 to 752 and seven pair cells of
  pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No suite row changes its verdict: BuildUVMPkg stays
CMP_NOTEQUAL in both modes and the 156 UVM rows of sv-tests stay
not equal, all with moved content. Probe: one older case converts
(r11u183dec cases/a/c17), 271 new cases read EQUAL. uhdm2rtlil
and downstream: no row moved. Content scan against the control
sweep: BuildUVMPkg in both modes, the 156 UVM rows, the converted
probe case, one open probe case nearer golden (v11u252 VL/vl03),
the new cases, and nothing else: as the verifier predicted.
